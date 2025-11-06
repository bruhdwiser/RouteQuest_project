package com.routebackend.demo.service;

import com.routebackend.demo.model.Attraction;
import com.routebackend.demo.model.RouteResult;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class TspService {

    // Haversine distance in kilometers
    private double haversine(double lat1, double lon1, double lat2, double lon2) {
        double R = 6371.0; // km
        double dLat = Math.toRadians(lat2 - lat1);
        double dLon = Math.toRadians(lon2 - lon1);
        double a = Math.sin(dLat/2) * Math.sin(dLat/2) +
                Math.cos(Math.toRadians(lat1)) * Math.cos(Math.toRadians(lat2)) *
                Math.sin(dLon/2) * Math.sin(dLon/2);
        double c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1-a));
        return R * c;
    }

    // Simple nearest-neighbour TSP starting at source
    public RouteResult solve(double sourceLat, double sourceLng, List<Attraction> points, double avgSpeedKmh, double carbonFactor) {
        List<Attraction> remaining = new ArrayList<>(points);
        List<Attraction> order = new ArrayList<>();
        double curLat = sourceLat;
        double curLng = sourceLng;
        double totalKm = 0.0;

        while (!remaining.isEmpty()) {
            Attraction best = null;
            double bestDist = Double.POSITIVE_INFINITY;
            for (Attraction a : remaining) {
                double d = haversine(curLat, curLng, a.getLatitude(), a.getLongitude());
                if (d < bestDist) { bestDist = d; best = a; }
            }
            if (best == null) break;
            order.add(best);
            totalKm += bestDist;
            curLat = best.getLatitude();
            curLng = best.getLongitude();
            remaining.remove(best);
        }

        double totalHours = avgSpeedKmh > 0 ? (totalKm / avgSpeedKmh) : 0.0;
        double carbonKg = totalKm * carbonFactor;

        RouteResult r = new RouteResult();
        r.setOrdered(order);
        r.setTotalDistanceKm(totalKm);
        r.setTotalTimeHours(totalHours);
        r.setTotalCarbonKg(carbonKg);
        return r;
    }
}
