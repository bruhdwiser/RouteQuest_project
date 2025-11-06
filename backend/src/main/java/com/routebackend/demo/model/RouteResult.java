package com.routebackend.demo.model;

import java.util.List;

public class RouteResult {
    private List<Attraction> ordered;
    private double totalDistanceKm;
    private double totalTimeHours;
    private double totalCarbonKg;

    public List<Attraction> getOrdered() { return ordered; }
    public void setOrdered(List<Attraction> ordered) { this.ordered = ordered; }
    public double getTotalDistanceKm() { return totalDistanceKm; }
    public void setTotalDistanceKm(double totalDistanceKm) { this.totalDistanceKm = totalDistanceKm; }
    public double getTotalTimeHours() { return totalTimeHours; }
    public void setTotalTimeHours(double totalTimeHours) { this.totalTimeHours = totalTimeHours; }
    public double getTotalCarbonKg() { return totalCarbonKg; }
    public void setTotalCarbonKg(double totalCarbonKg) { this.totalCarbonKg = totalCarbonKg; }
}
