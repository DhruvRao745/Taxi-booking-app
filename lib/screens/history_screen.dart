import 'package:flutter/material.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  int selectedTab = 0;

  final List<Map<String, dynamic>> rides = [
    {
      'pickup': 'Bhopal Railway Station',
      'destination': 'New Market, Bhopal',
      'date': '20 Dec 2026',
      'time': '10:30 AM',
      'fare': 250,
      'status': 'Completed',
      'driver': 'Rahul Sharma',
    },
    {
      'pickup': 'Nehru Nagar',
      'destination': 'MP Nagar',
      'date': '18 Dec 2026',
      'time': '02:15 PM',
      'fare': 180,
      'status': 'Completed',
      'driver': 'Amit Verma',
    },
    {
      'pickup': 'Habibganj',
      'destination': 'Arera Colony',
      'date': '15 Dec 2026',
      'time': '05:45 PM',
      'fare': 150,
      'status': 'Cancelled',
      'driver': 'Not Assigned',
    },
  ];

  List<Map<String, dynamic>> get filteredRides {
    if (selectedTab == 1) {
      return rides.where((ride) => ride['status'] == 'Completed').toList();
    }

    if (selectedTab == 2) {
      return rides.where((ride) => ride['status'] == 'Cancelled').toList();
    }

    return rides;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        title: const Text(
          'My Ride History',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          const SizedBox(height: 15),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [
                _tabButton('All Rides', 0),
                const SizedBox(width: 8),
                _tabButton('Completed', 1),
                const SizedBox(width: 8),
                _tabButton('Cancelled', 2),
              ],
            ),
          ),

          const SizedBox(height: 15),

          Expanded(
            child: filteredRides.isEmpty
                ? _emptyScreen()
                : ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: filteredRides.length,
              itemBuilder: (context, index) {
                return _rideCard(filteredRides[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabButton(String title, int index) {
    bool isSelected = selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.amber : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.amber),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  Widget _rideCard(Map<String, dynamic> ride) {
    bool completed = ride['status'] == 'Completed';

    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Taxi Ride',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: completed
                        ? Colors.green.shade100
                        : Colors.red.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    ride['status'],
                    style: TextStyle(
                      color: completed ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Text(
              '${ride['date']} • ${ride['time']}',
              style: const TextStyle(color: Colors.grey),
            ),

            const Divider(height: 25),

            _locationRow(
              Icons.my_location,
              Colors.green,
              'Pickup',
              ride['pickup'],
            ),

            const SizedBox(height: 12),

            _locationRow(
              Icons.location_on,
              Colors.red,
              'Destination',
              ride['destination'],
            ),

            const Divider(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Driver: ${ride['driver']}',
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                Text(
                  '₹${ride['fare']}',
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _locationRow(
      IconData icon,
      Color color,
      String title,
      String location,
      ) {
    return Row(
      children: [
        Icon(icon, color: color),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(color: Colors.grey),
              ),
              Text(
                location,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _emptyScreen() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.history,
            size: 75,
            color: Colors.grey,
          ),
          SizedBox(height: 15),
          Text(
            'No rides found',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Your ride history will appear here.',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}