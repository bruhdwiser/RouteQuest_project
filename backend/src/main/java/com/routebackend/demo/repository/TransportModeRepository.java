package com.routebackend.demo.repository;

import com.routebackend.demo.model.TransportMode;
import org.springframework.data.repository.CrudRepository;

import java.util.Optional;

public interface TransportModeRepository extends CrudRepository<TransportMode, Long> {
    Optional<TransportMode> findByName(String name);
}
