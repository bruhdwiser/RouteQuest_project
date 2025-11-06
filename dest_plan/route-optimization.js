// Route optimization functionality
const API_BASE = 'http://localhost:8081/api';
const selectedAttractions = new Set();

function initializeRouteOptimization(destinationName) {
    // Add route optimization UI elements
    const routeUIElements = `
        <div class="route-overlay" id="routeOverlay"></div>
        <div class="route-modal" id="routeModal">
            <h4>Optimized Route Plan for ${destinationName}</h4>
            <p class="text-muted">Visit attractions in this order for the most efficient route</p>
            <div id="optimizedRouteList"></div>
            <div class="d-flex justify-content-end mt-3">
                <button class="btn btn-secondary me-2" onclick="closeRouteModal()">Close</button>
                <button class="btn btn-primary" onclick="saveRoute()">Save Route</button>
            </div>
        </div>
    `;
    
    document.body.insertAdjacentHTML('beforeend', routeUIElements);

    // Add styles
    const styles = `
        .route-modal {
            display: none;
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            width: 80%;
            max-width: 800px;
            max-height: 80vh;
            overflow-y: auto;
            z-index: 1000;
        }
        .route-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0,0,0,0.5);
            z-index: 999;
        }
        .optimized-route-item {
            padding: 15px;
            border-left: 3px solid #ff7a00;
            margin-bottom: 10px;
            background: #fff8f2;
            border-radius: 0 8px 8px 0;
        }
        .route-distance {
            color: #666;
            font-size: 0.9em;
        }
        .selected-for-route {
            background: #fff8f2;
            border-left: 3px solid #ff7a00;
        }
    `;
    
    const styleSheet = document.createElement("style");
    styleSheet.textContent = styles;
    document.head.appendChild(styleSheet);

    // Add event listeners
    document.getElementById('addItinerary').addEventListener('click', () => optimizeRoute(destinationName));
    
    // Make attractions selectable
    document.querySelectorAll('.attraction-item').forEach(item => {
        item.style.cursor = 'pointer';
        item.addEventListener('click', () => {
            const id = item.getAttribute('data-id');
            if (id) toggleAttraction(id, item);
        });
    });
}

function toggleAttraction(id, element) {
    if (selectedAttractions.has(id)) {
        selectedAttractions.delete(id);
        element.classList.remove('selected-for-route');
    } else {
        selectedAttractions.add(id);
        element.classList.add('selected-for-route');
    }
}

async function optimizeRoute(destinationName) {
    if (selectedAttractions.size === 0) {
        // If no attractions are explicitly selected, include all attractions
        document.querySelectorAll('.attraction-item').forEach(item => {
            const id = item.getAttribute('data-id');
            if (id) selectedAttractions.add(id);
        });
    }
    
    if (selectedAttractions.size === 0) {
        alert('No attractions available to optimize!');
        return;
    }
    
    try {
        const response = await fetch(`${API_BASE}/routes/optimize/${destinationName.toLowerCase()}`);
        if (response.ok) {
            const optimizedAttractions = await response.json();
            displayOptimizedRoute(optimizedAttractions);
        } else {
            alert('Failed to optimize route. Please try again.');
        }
    } catch (err) {
        console.error('Error:', err);
        alert('An error occurred while optimizing the route.');
    }
}

function displayOptimizedRoute(attractions) {
    const container = document.getElementById('optimizedRouteList');
    container.innerHTML = '';
    
    let totalDistance = 0;
    
    attractions.forEach((attraction, index) => {
        const div = document.createElement('div');
        div.className = 'optimized-route-item';
        
        let distanceText = 'Final stop';
        if (index < attractions.length - 1) {
            const distance = calculateDistance(
                attraction.latitude, 
                attraction.longitude,
                attractions[index + 1].latitude,
                attractions[index + 1].longitude
            );
            totalDistance += distance;
            distanceText = `Distance to next: ${distance.toFixed(1)} km`;
        }
        
        div.innerHTML = `
            <div class="fw-bold">${index + 1}. ${attraction.name}</div>
            <div class="text-muted small">${attraction.destinationName}</div>
            <div class="route-distance">${distanceText}</div>
        `;
        container.appendChild(div);
    });
    
    // Add total distance at the top
    if (attractions.length > 1) {
        const totalDiv = document.createElement('div');
        totalDiv.className = 'alert alert-info';
        totalDiv.innerHTML = `Total route distance: ${totalDistance.toFixed(1)} km`;
        container.insertBefore(totalDiv, container.firstChild);
    }
    
    document.getElementById('routeModal').style.display = 'block';
    document.getElementById('routeOverlay').style.display = 'block';
}

function closeRouteModal() {
    document.getElementById('routeModal').style.display = 'none';
    document.getElementById('routeOverlay').style.display = 'none';
}

function saveRoute() {
    // TODO: Implement save functionality if needed
    alert('Route saved successfully!');
    closeRouteModal();
}

function calculateDistance(lat1, lon1, lat2, lon2) {
    const R = 6371; // Earth's radius in km
    const dLat = (lat2 - lat1) * Math.PI / 180;
    const dLon = (lon2 - lon1) * Math.PI / 180;
    const a = Math.sin(dLat/2) * Math.sin(dLat/2) +
              Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180) *
              Math.sin(dLon/2) * Math.sin(dLon/2);
    const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1-a));
    return R * c;
}