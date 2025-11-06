package com.routebackend.demo.model;

import org.springframework.data.annotation.Id;
import org.springframework.data.relational.core.mapping.Table;

@Table("transport_modes")
public class TransportMode {
    @Id
    private Long id;
    private String name;
    private String description;
    private double averageSpeedKmh;
    private double carbonFactor;

    public TransportMode() {}

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public double getAverageSpeedKmh() { return averageSpeedKmh; }
    public void setAverageSpeedKmh(double averageSpeedKmh) { this.averageSpeedKmh = averageSpeedKmh; }
    public double getCarbonFactor() { return carbonFactor; }
    public void setCarbonFactor(double carbonFactor) { this.carbonFactor = carbonFactor; }
}
