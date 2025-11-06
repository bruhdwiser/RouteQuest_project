import java.util.ArrayList;
import java.util.List;

class Attraction {
    private String name;
    private double latitude;
    private double longitude;

    public Attraction(String name, double latitude, double longitude) {
        this.name = name;
        this.latitude = latitude;
        this.longitude = longitude;
    }

    public String getName() { return name; }
    public double getLatitude() { return latitude; }
    public double getLongitude() { return longitude; }

    @Override
    public String toString() {
        return name;
    }
}

public class TestTsp {
    public static void main(String[] args) {
        // Mumbai attractions from JSON
        List<Attraction> attractions = new ArrayList<>();
        attractions.add(new Attraction("Chhatrapati Shivaji Terminus (CST)", 18.9402, 72.8355));
        attractions.add(new Attraction("Gateway of India", 18.9220, 72.8347));
        attractions.add(new Attraction("Marine Drive (Netaji Subhash Chandra Bose Rd)", 18.9433, 72.8230));
        attractions.add(new Attraction("Elephanta Caves", 18.9636, 72.9318));
        attractions.add(new Attraction("Sanjay Gandhi National Park", 19.2167, 72.8565));
        attractions.add(new Attraction("Hanging Gardens (Malabar Hill)", 18.9543, 72.8058));
        attractions.add(new Attraction("Juhu Beach", 19.1040, 72.8269));
        attractions.add(new Attraction("Siddhivinayak Temple", 19.0179, 72.8305));
        attractions.add(new Attraction("Haji Ali Dargah", 18.9822, 72.8089));
        attractions.add(new Attraction("Chhatrapati Shivaji Maharaj Vastu Sangrahalaya (CSMVS)", 18.9250, 72.8311));
        attractions.add(new Attraction("Bandra-Worli Sea Link", 19.0144, 72.8170));
        attractions.add(new Attraction("Colaba Causeway", 18.9126, 72.8143));
        attractions.add(new Attraction("Dharavi", 19.0320, 72.8580));

        TspService tsp = new TspService();
        List<Attraction> optimizedRoute = tsp.optimizeRoute(attractions);

        System.out.println("Optimized Route:");
        for (Attraction a : optimizedRoute) {
            System.out.println(a.getName());
        }

        // Calculate total distance
        double totalDistance = 0;
        for (int i = 0; i < optimizedRoute.size() - 1; i++) {
            totalDistance += tsp.distance(optimizedRoute.get(i), optimizedRoute.get(i + 1));
        }
        System.out.println("Total Distance: " + totalDistance + " km");
    }
}

// Copy of TspService for testing (without Spring annotations)
class TspService {
    public List<Attraction> optimizeRoute(List<Attraction> attractions) {
        if (attractions == null || attractions.isEmpty()) return new ArrayList<>();
        if (attractions.size() <= 2) return attractions;

        // start with nearest neighbor
        List<Attraction> route = nearestNeighbor(attractions);

        // improve with 2-opt
        route = twoOpt(route);

        return route;
    }

    private List<Attraction> nearestNeighbor(List<Attraction> attractions) {
        List<Attraction> remaining = new ArrayList<>(attractions);
        List<Attraction> route = new ArrayList<>();
        Attraction current = remaining.remove(0); // start at first
        route.add(current);

        while (!remaining.isEmpty()) {
            Attraction nearest = null;
            double best = Double.MAX_VALUE;
            for (Attraction a : remaining) {
                double d = haversine(current.getLatitude(), current.getLongitude(), a.getLatitude(), a.getLongitude());
                if (d < best) {
                    best = d;
                    nearest = a;
                }
            }
            route.add(nearest);
            remaining.remove(nearest);
            current = nearest;
        }

        return route;
    }

    private List<Attraction> twoOpt(List<Attraction> route) {
        boolean improved = true;
        int size = route.size();
        while (improved) {
            improved = false;
            for (int i = 1; i < size - 1; i++) {
                for (int k = i + 1; k < size; k++) {
                    // Calculate the change in total distance for swapping edges (i-1,i) and (k,k+1)
                    // For path TSP, only consider existing edges; no wrap-around to start
                    double delta = -distance(route.get(i-1), route.get(i));
                    if (k + 1 < size) {
                        delta -= distance(route.get(k), route.get(k+1));
                    }
                    delta += distance(route.get(i-1), route.get(k));
                    if (k + 1 < size) {
                        delta += distance(route.get(i), route.get(k+1));
                    }
                    if (delta < -1e-6) {
                        reverse(route, i, k);
                        improved = true;
                    }
                }
            }
        }
        return route;
    }

    private void reverse(List<Attraction> route, int i, int k) {
        while (i < k) {
            java.util.Collections.swap(route, i, k);
            i++; k--;
        }
    }

    public double distance(Attraction a, Attraction b) {
        return haversine(a.getLatitude(), a.getLongitude(), b.getLatitude(), b.getLongitude());
    }

    // Haversine formula to calculate great-circle distance between two points on Earth
    // Returns distance in kilometers
    private double haversine(double lat1, double lon1, double lat2, double lon2) {
        final int R = 6371; // Earth's radius in km
        double dLat = Math.toRadians(lat2 - lat1); // Difference in latitude
        double dLon = Math.toRadians(lon2 - lon1); // Difference in longitude
        double la1 = Math.toRadians(lat1); // Latitude 1 in radians
        double la2 = Math.toRadians(lat2); // Latitude 2 in radians

        // Haversine formula components
        double a = Math.sin(dLat/2) * Math.sin(dLat/2) +
                Math.cos(la1) * Math.cos(la2) * Math.sin(dLon/2) * Math.sin(dLon/2);
        double c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1-a));
        return R * c; // Distance in km
    }
}
