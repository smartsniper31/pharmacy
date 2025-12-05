
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/prescription.dart';
import '../repositories/prescription_repository.dart';

class PrescriptionScreen extends StatefulWidget {
  const PrescriptionScreen({super.key});

  @override
  State<PrescriptionScreen> createState() => _PrescriptionScreenState();
}

class _PrescriptionScreenState extends State<PrescriptionScreen> {
  late Future<List<Prescription>> _prescriptionsFuture;

  @override
  void initState() {
    super.initState();
    _refreshPrescriptions();
  }

  void _refreshPrescriptions() {
    setState(() {
      _prescriptionsFuture =
          context.read<PrescriptionRepository>().getPrescriptions();
    });
  }

  Future<void> _showAddPrescriptionDialog() async {
    final formKey = GlobalKey<FormState>();
    final patientController = TextEditingController();
    final medicationController = TextEditingController();
    final dosageController = TextEditingController();

    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Prescription'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: patientController,
                  decoration: const InputDecoration(labelText: 'Patient Name'),
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter a patient name' : null,
                ),
                TextFormField(
                  controller: medicationController,
                  decoration: const InputDecoration(labelText: 'Medication'),
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter a medication' : null,
                ),
                TextFormField(
                  controller: dosageController,
                  decoration: const InputDecoration(labelText: 'Dosage'),
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter a dosage' : null,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  final newPrescription = Prescription(
                    patient: patientController.text,
                    medication: medicationController.text,
                    dosage: dosageController.text,
                  );
                  await context
                      .read<PrescriptionRepository>()
                      .addPrescription(newPrescription);
                  Navigator.of(context).pop();
                  _refreshPrescriptions();
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Prescription>>(
        future: _prescriptionsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No prescriptions found.'));
          } else {
            final prescriptions = snapshot.data!;
            return ListView.builder(
              itemCount: prescriptions.length,
              itemBuilder: (context, index) {
                final prescription = prescriptions[index];
                return Card(
                  elevation: 3,
                  margin:
                      const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                  child: ListTile(
                    title: Text(prescription.patient),
                    subtitle: Text(prescription.medication),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await context
                            .read<PrescriptionRepository>()
                            .deletePrescription(prescription.id!);
                        _refreshPrescriptions();
                      },
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddPrescriptionDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
