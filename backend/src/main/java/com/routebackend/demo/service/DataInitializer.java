package com.routebackend.demo.service;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.CommandLineRunner;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;

import com.routebackend.demo.model.TransportMode;
import com.routebackend.demo.repository.TransportModeRepository;

@Component
@Order(10)
public class DataInitializer implements CommandLineRunner {

    private final TransportModeRepository transportModeRepository;
    private final Logger log = LoggerFactory.getLogger(DataInitializer.class);

    public DataInitializer(TransportModeRepository transportModeRepository) {
        this.transportModeRepository = transportModeRepository;
    }

    @Override
    public void run(String... args) throws Exception {
        long count = transportModeRepository.count();
        if (count > 0) {
            log.info("Transport modes already present (count={}); skipping initializer", count);
            return;
        }

        TransportMode car = new TransportMode();
        car.setName("Car");
        car.setDescription("Private car travel");
        car.setAverageSpeedKmh(60.0);
        car.setCarbonFactor(0.15);

        TransportMode bus = new TransportMode();
        bus.setName("Bus");
        bus.setDescription("Public bus service");
        bus.setAverageSpeedKmh(40.0);
        bus.setCarbonFactor(0.08);

        TransportMode train = new TransportMode();
        train.setName("Train");
        train.setDescription("Railway transport");
        train.setAverageSpeedKmh(80.0);
        train.setCarbonFactor(0.05);

        TransportMode flight = new TransportMode();
        flight.setName("Flight");
        flight.setDescription("Air travel");
        flight.setAverageSpeedKmh(500.0);
        flight.setCarbonFactor(0.25);

        transportModeRepository.save(car);
        transportModeRepository.save(bus);
        transportModeRepository.save(train);
        transportModeRepository.save(flight);

        log.info("Inserted default transport modes into DB (4 entries)");
    }
}
