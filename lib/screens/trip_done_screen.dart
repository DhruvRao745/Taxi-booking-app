import 'package:flutter/material.dart';
import 'history_screen.dart';

class TripDoneScreen extends StatefulWidget {
  final String pickup;
  final String destination;
  final double fare;

  const TripDoneScreen({
    super.key,
    this.pickup = 'Bhopal Railway Station',
    this.destination = 'New Market, Bhopal',
    this.fare = 250,
  });

  @override
  State<TripDoneScreen> createState() => _TripDoneScreenState();
}

class _TripDoneScreenState extends State<TripDoneScreen> {
  int rating = 0;
  final TextEditingController reviewController = TextEditingController();

  @override
  void dispose() {
    reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Trip Completed'),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            const SizedBox(height: 20),

            const CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xFFE5F8E9),
              child: Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 75,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Ride Completed!',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Thank you for travelling with us.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  const Text(
                    'Total Fare',
                    style: TextStyle(color: Colors.grey),
                  ),
                  Text(
                    '₹${widget.fare.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(height: 30),
                  _detailRow('Pickup', widget.pickup),
                  _detailRow('Destination', widget.destination),
                  _detailRow('Driver', 'Rahul Sharma'),
                  _detailRow('Vehicle', 'MP 04 AB 1234'),
                  _detailRow('Status', 'Completed'),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Rate Your Driver',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  onPressed: () {
                    setState(() {
                      rating = index + 1;
                    });
                  },
                  icon: Icon(
                    Icons.star,
                    size: 38,
                    color: index < rating
                        ? Colors.orange
                        : Colors.grey.shade300,
                  ),
                );
              }),
            ),

            Text(
              rating == 0 ? 'Select your rating' : '$rating out of 5 stars',
            ),

            const SizedBox(height: 20),

            TextField(
              controller: reviewController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Write your experience...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  if (rating == 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please select a rating first.'),
                      ),
                    );
                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Thank you for your feedback!'),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                ),
                child: const Text('Submit Rating'),
              ),
            ),

            const SizedBox(height: 12),

            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HistoryScreen(),
                  ),
                );
              },
              child: const Text('View Ride History'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}