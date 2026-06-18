import 'package:flutter/material.dart';

class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Special Offers'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildOfferCard(
            context,
            'Free Consultation',
            'Get your first checkup free this month! Use code: MEDI-FIRST',
            Icons.medical_services,
          ),
          const SizedBox(height: 16),
          _buildOfferCard(
            context,
            '20% Off Lab Tests',
            'Valid on all blood tests and diagnostics. Partner labs only.',
            Icons.biotech,
          ),
          const SizedBox(height: 16),
          _buildOfferCard(
            context,
            'Family Pack',
            'Add up to 4 family members and get 15% off annual plans.',
            Icons.family_restroom,
          ),
        ],
      ),
    );
  }

  Widget _buildOfferCard(BuildContext context, String title, String desc, IconData icon) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(title),
              content: Text('Are you sure you want to redeem this offer?\n\n$desc'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('CANCEL'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Offer "$title" redeemed successfully!')),
                    );
                  },
                  child: const Text('REDEEM'),
                ),
              ],
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: Colors.indigo.shade50,
                child: Icon(icon, color: Colors.indigo, size: 30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(desc, style: TextStyle(color: Colors.grey.shade600)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
