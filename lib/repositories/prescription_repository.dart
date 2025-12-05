import '../models/prescription.dart';

abstract class PrescriptionRepository {
  Future<List<Prescription>> getPrescriptions();
  Future<void> addPrescription(Prescription prescription);
  Future<void> deletePrescription(String id);
}
