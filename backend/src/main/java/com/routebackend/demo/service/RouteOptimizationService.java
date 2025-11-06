package com.routebackend.demo.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;

import com.routebackend.demo.model.Attraction;

@Service
public class RouteOptimizationService {
    
    public List<Attraction> optimizeRoute(List<Attraction> attractions) {
        if (attractions == null || attractions.size() <= 2) {
            return attractions;
        }

        int n = attractions.size();
        List<Attraction> optimizedRoute = new ArrayList<>();
        boolean[] visited = new boolean[n];
        optimizedRoute.add(attractions.get(0)); // Start with first attraction
        visited[0] = true;

        for (int i = 1; i < n; i++) {
            int lastIndex = optimizedRoute.size() - 1;
            Attraction lastAttraction = optimizedRoute.get(lastIndex);
            double minDistance = Double.MAX_VALUE;
            int nextIndex = -1;

            for (int j = 0; j < n; j++) {
                if (!visited[j]) {
                    double distance = calculateDistance(
                        lastAttraction.getLatitude(), lastAttraction.getLongitude(),
                        attractions.get(j).getLatitude(), attractions.get(j).getLongitude()
                    );
                    if (distance < minDistance) {
                        minDistance = distance;
                        nextIndex = j;
                    }
                }
            }

            if (nextIndex != -1) {
                visited[nextIndex] = true;
                optimizedRoute.add(attractions.get(nextIndex));
            }
        }

        return optimizedRoute;
    }

    private double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
        // Haversine formula
        double R = 6371; // Earth's radius in kilometers
        double dLat = Math.toRadians(lat2 - lat1);
        double dLon = Math.toRadians(lon2 - lon1);
        double a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
                   Math.cos(Math.toRadians(lat1)) * Math.cos(Math.toRadians(lat2)) *
                   Math.sin(dLon / 2) * Math.sin(dLon / 2);
        double c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
        return R * c;
    }
}