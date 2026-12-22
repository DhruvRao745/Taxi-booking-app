
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

import '../models/destination.dart';
import 'finding_driver_screen.dart';

class FareScreen extends StatelessWidget {
  const FareScreen({
    super.key,
    required this.currentPosition,
    required this.destination,
  });

  final LatLng currentPosition;
  final Destination destination;

  double _distanceInKm() {
    final meters = Geolocator.distanceBetween(
      currentPosition.latitude,
      currentPosition.longitude,
      destination.lat,
      destination.lng,
    );

    return meters / 1000;
  }

  double _calculateFare(double distanceKm, double perKmRate) {
    const baseFare = 40.0;
    return baseFare + (distanceKm * perKmRate);
  }

  @override
  Widget build(BuildContext context) {
    final distanceKm = _distanceInKm();

    final vehicles = [
      {
        'name': 'Mini',
        'icon': Icons.directions_car,
        'perKm': 10.0,
      },
      {
        'name': 'Sedan',
        'icon': Icons.local_taxi,
        'perKm': 14.0,
      },
      {
        'name': 'SUV',
        'icon': Icons.airport_shuttle,
        'perKm': 18.0,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fare estimate'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'To: ${destination.label}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              'Distance: ${distanceKm.toStringAsFixed(1)} km',
            ),

            const SizedBox(height: 24),

            const Text(
              'Choose a ride',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),

            Expanded(
              child: ListView.builder(
                itemCount: vehicles.length,
                itemBuilder: (context, index) {
                  final vehicle = vehicles[index];

                  final fare = _calculateFare(
                    distanceKm,
                    vehicle['perKm'] as double,
                  );

                  return Card(
                    child: ListTile(
                      leading: Icon(
                        vehicle['icon'] as IconData,
                        size: 32,
                      ),

                      title: Text(
                        vehicle['name'] as String,
                      ),

                      trailing: Text(
                        '₹${fare.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FindingDriverScreen(
                              destination: destination.label,
                              fare: fare,
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
