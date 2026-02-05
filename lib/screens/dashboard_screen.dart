import 'package:flutter/material.dart';
import '../models/claim.dart';
import 'create_claim_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<Claim> claims = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Claims Dashboard')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final Claim? newClaim = await Navigator.push<Claim>(
            context,
            MaterialPageRoute(
              builder: (_) => const CreateClaimScreen(),
            ),
          );

          if (newClaim != null) {
            newClaim.updateStatus();
            setState(() {
              claims.add(newClaim);
            });
          }
        },
      ),
      body: claims.isEmpty
          ? const Center(child: Text('No Claims Added'))
          : ListView.builder(
        itemCount: claims.length,
        itemBuilder: (context, index) {
          final claim = claims[index];
          return Card(
            margin:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(
                claim.patientName,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Status: ${claim.status.name}'),
                  Text('Total Bill: ₹${claim.totalBill}'),
                  Text('Advance: ₹${claim.advancePaid}'),
                  Text('Settlement: ₹${claim.settlementAmount}'),
                ],
              ),
              trailing: Text(
                '₹${claim.pendingAmount}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: claim.pendingAmount == 0
                      ? Colors.green
                      : Colors.red,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
