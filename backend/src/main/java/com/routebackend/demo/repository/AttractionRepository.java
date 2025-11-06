package com.routebackend.demo.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.repository.CrudRepository;

import com.routebackend.demo.model.Attraction;

public interface AttractionRepository extends CrudRepository<Attraction, Long> {
    Optional<Attraction> findByExternalId(String externalId);
    List<Attraction> findByDestinationName(String destinationName);
}
