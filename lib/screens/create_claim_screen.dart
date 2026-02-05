import 'package:flutter/material.dart';
import '../models/claim.dart';

class CreateClaimScreen extends StatefulWidget {
  const CreateClaimScreen({super.key});

  @override
  State<CreateClaimScreen> createState() => _CreateClaimScreenState();
}

class _CreateClaimScreenState extends State<CreateClaimScreen> {
  final patientController = TextEditingController();
  final billController = TextEditingController();
  final advanceController = TextEditingController();
  final settlementController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Claim')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: patientController,
              decoration: const InputDecoration(labelText: 'Patient Name'),
            ),
            TextField(
              controller: billController,
              decoration: const InputDecoration(labelText: 'Total Bill'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: advanceController,
              decoration: const InputDecoration(labelText: 'Advance Paid'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: settlementController,
              decoration: const InputDecoration(labelText: 'Settlement Amount'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final claim = Claim(
                  patientName: patientController.text,
                  totalBill: double.tryParse(billController.text) ?? 0,
                  advancePaid: double.tryParse(advanceController.text) ?? 0,
                  settlementAmount:
                  double.tryParse(settlementController.text) ?? 0,
                );

                // THIS RETURNS DATA TO DASHBOARD
                Navigator.pop(context, claim);
              },
              child: const Text('Save Claim'),
            ),
          ],
        ),
      ),
    );
  }
}
