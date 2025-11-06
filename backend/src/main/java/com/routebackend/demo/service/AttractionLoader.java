package com.routebackend.demo.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.routebackend.demo.model.Attraction;
import com.routebackend.demo.repository.AttractionRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.io.File;
import java.nio.file.Files;
import java.util.Iterator;

@Component
public class AttractionLoader implements CommandLineRunner {

    private final AttractionRepository attractionRepository;
    private final ObjectMapper mapper = new ObjectMapper();
    private final Logger log = LoggerFactory.getLogger(AttractionLoader.class);

    @Value("${routequest.data.path:../data}")
    private String dataPath;

    public AttractionLoader(AttractionRepository attractionRepository) {
        this.attractionRepository = attractionRepository;
    }

    @Override
    public void run(String... args) throws Exception {
        File dir = new File(dataPath);
        if (!dir.exists() || !dir.isDirectory()) {
            log.warn("Data path '{}' not found; skipping JSON load", dataPath);
            return;
        }

        File[] files = dir.listFiles((d, name) -> name.endsWith(".json"));
        if (files == null) return;
        for (File f : files) {
            try {
                byte[] bytes = Files.readAllBytes(f.toPath());
                JsonNode root = mapper.readTree(bytes);
                JsonNode spots = root.path("spots");
                String destinationName = f.getName().replace("-attractions.json", "");
                if (spots.isArray()) {
                    Iterator<JsonNode> it = spots.elements();
                    while (it.hasNext()) {
                        JsonNode s = it.next();
                        String extId = s.path("id").asText(null);
                        String name = s.path("name").asText(null);
                        double lat = s.path("lat").asDouble(0.0);
                        double lng = s.path("lng").asDouble(0.0);
                        if (name != null && extId != null) {
                            if (attractionRepository.findByExternalId(extId).isEmpty()) {
                                Attraction a = new Attraction(extId, name, lat, lng, destinationName);
                                attractionRepository.save(a);
                            }
                        }
                    }
                }
            } catch (Exception ex) {
                log.error("Failed to load {}", f.getName(), ex);
            }
        }
    long count = attractionRepository.count();
    log.info("Attraction load complete; total={} entries", count);
    }
}
