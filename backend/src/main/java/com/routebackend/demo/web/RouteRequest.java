package com.routebackend.demo.web;

import java.util.List;

public class RouteRequest {
    private Source source;
    private List<Destination> destinations;
    private String transportMode;

    public static class Source { private double lat; private double lng; public double getLat(){return lat;} public void setLat(double lat){this.lat=lat;} public double getLng(){return lng;} public void setLng(double lng){this.lng=lng;} }
    public static class Destination { private String id; private String name; private double lat; private double lng; private String destinationName; public String getId(){return id;} public void setId(String id){this.id=id;} public String getName(){return name;} public void setName(String name){this.name=name;} public double getLat(){return lat;} public void setLat(double lat){this.lat=lat;} public double getLng(){return lng;} public void setLng(double lng){this.lng=lng;} public String getDestinationName(){return destinationName;} public void setDestinationName(String destinationName){this.destinationName=destinationName;} }

    public Source getSource() { return source; }
    public void setSource(Source source) { this.source = source; }
    public List<Destination> getDestinations() { return destinations; }
    public void setDestinations(List<Destination> destinations) { this.destinations = destinations; }
    public String getTransportMode() { return transportMode; }
    public void setTransportMode(String transportMode) { this.transportMode = transportMode; }
}
