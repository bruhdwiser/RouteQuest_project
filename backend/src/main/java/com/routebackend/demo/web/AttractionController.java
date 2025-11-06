package com.routebackend.demo.web;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.routebackend.demo.model.Attraction;
import com.routebackend.demo.repository.AttractionRepository;

@RestController
@RequestMapping("/api/attractions")
public class AttractionController {

    @Autowired
    private AttractionRepository attractionRepository;

    @GetMapping
    public ResponseEntity<?> list() {
        List<Attraction> out = new ArrayList<>();
        attractionRepository.findAll().forEach(out::add);
        return ResponseEntity.ok(out);
    }
}
