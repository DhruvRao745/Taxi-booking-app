import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import '../models/destination.dart';
import 'fare_screen.dart';

class DestinationScreen extends StatelessWidget {
  const DestinationScreen({super.key, required this.currentPosition});
  final LatLng currentPosition;

  void _goToFare(BuildContext context, Destination destination) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FareScreen(
          currentPosition: currentPosition,
          destination: destination,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose destination')),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search for a destination',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              itemCount: sampleDestinations.length,
              itemBuilder: (context, index) {
                final destination = sampleDestinations[index];
                return ListTile(
                  leading: Icon(destination.icon),
                  title: Text(destination.label),
                  onTap: () => _goToFare(context, destination),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
