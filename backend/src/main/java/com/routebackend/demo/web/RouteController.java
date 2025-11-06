package com.routebackend.demo.web;

import com.routebackend.demo.model.Attraction;
import com.routebackend.demo.model.RouteResult;
import com.routebackend.demo.repository.AttractionRepository;
import com.routebackend.demo.repository.TransportModeRepository;
import com.routebackend.demo.service.TspService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;

@RestController
@RequestMapping("/api/route")
public class RouteController {

    @Autowired
    private AttractionRepository attractionRepository;

    @Autowired
    private TransportModeRepository transportModeRepository;

    @Autowired
    private TspService tspService;

    @PostMapping("/solve")
    public ResponseEntity<?> solve(@RequestBody RouteRequest req) {
        double srcLat = req.getSource().getLat();
        double srcLng = req.getSource().getLng();
        List<Attraction> points = new ArrayList<>();
        if (req.getDestinations() != null) {
            for (RouteRequest.Destination d : req.getDestinations()) {
                Attraction a = new Attraction(d.getId(), d.getName(), d.getLat(), d.getLng(), d.getDestinationName());
                points.add(a);
            }
        }

        // defaults
        double avgSpeed = 60.0;
        double carbonFactor = 0.15;
        if (req.getTransportMode() != null) {
            var tmOpt = transportModeRepository.findByName(req.getTransportMode());
            if (tmOpt.isPresent()) {
                var tm = tmOpt.get();
                avgSpeed = tm.getAverageSpeedKmh();
                carbonFactor = tm.getCarbonFactor();
            }
        }

        RouteResult res = tspService.solve(srcLat, srcLng, points, avgSpeed, carbonFactor);
        return ResponseEntity.ok(res);
    }
}
