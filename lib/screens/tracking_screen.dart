import 'package:flutter/material.dart';
import 'trip_done_screen.dart';

class TrackingScreen extends StatefulWidget {
  final String pickup;
  final String destination;
  final double fare;

  const TrackingScreen({
    super.key,
    this.pickup = 'Bhopal Railway Station',
    this.destination = 'New Market, Bhopal',
    this.fare = 250,
  });

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  int rideStatus = 0;

  final List<String> statuses = [
    'Driver is arriving',
    'Driver has arrived',
    'Your trip has started',
    'Your trip is completed',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Track Your Ride'),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 5,
            child: Container(
              width: double.infinity,
              color: Colors.grey.shade200,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(
                    Icons.map,
                    size: 110,
                    color: Colors.grey,
                  ),
                  Positioned(
                    top: 50,
                    left: 40,
                    child: Icon(
                      Icons.location_on,
                      color: Colors.green.shade700,
                      size: 35,
                    ),
                  ),
                  const Icon(
                    Icons.local_taxi,
                    color: Colors.black,
                    size: 45,
                  ),
                  const Positioned(
                    bottom: 50,
                    right: 40,
                    child: Icon(
                      Icons.location_on,
                      color: Colors.red,
                      size: 35,
                    ),
                  ),
                  const Positioned(
                    bottom: 12,
                    child: Text(
                      'Live map preview',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            flex: 6,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    statuses[rideStatus],
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  _driverCard(),

                  const SizedBox(height: 18),

                  _locationDetails(),

                  const SizedBox(height: 18),

                  Text(
                    'Estimated Fare: ₹${widget.fare.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        if (rideStatus < 3) {
                          setState(() {
                            rideStatus++;
                          });
                        }

                        if (rideStatus == 3) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => TripDoneScreen(
                                pickup: widget.pickup,
                                destination: widget.destination,
                                fare: widget.fare,
                              ),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        foregroundColor: Colors.black,
                      ),
                      child: Text(
                        rideStatus == 2
                            ? 'Complete Trip'
                            : 'Update Ride Status',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _driverCard() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 30,
            backgroundColor: Colors.amber,
            child: Icon(Icons.person, size: 35, color: Colors.black),
          ),
          const SizedBox(width: 15),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Rahul Sharma',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('Maruti Swift • MP 04 AB 1234'),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.orange, size: 17),
                    Text(' 4.8 Rating'),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Connect phone calling to call driver.'),
                ),
              );
            },
            icon: const Icon(Icons.call, color: Colors.green),
          ),
        ],
      ),
    );
  }

  Widget _locationDetails() {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.my_location, color: Colors.green),
          title: const Text('Pickup Location'),
          subtitle: Text(widget.pickup),
        ),
        ListTile(
          leading: const Icon(Icons.location_on, color: Colors.red),
          title: const Text('Drop Location'),
          subtitle: Text(widget.destination),
        ),
      ],
    );
  }
}