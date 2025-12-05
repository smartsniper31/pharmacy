import 'dart:convert';
import '../models/prescription.dart';
import '../repositories/prescription_repository.dart';
import '../services/api_service.dart';

class ApiPrescriptionRepository implements PrescriptionRepository {
  final ApiService _apiService = ApiService();

  @override
  Future<List<Prescription>> getPrescriptions() async {
    final response = await _apiService.get('/prescriptions');

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Prescription.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load prescriptions');
    }
  }

  @override
  Future<void> addPrescription(Prescription prescription) async {
    final response = await _apiService.post('/prescriptions', jsonEncode(prescription.toJson()));

    if (response.statusCode != 201) {
      throw Exception('Failed to add prescription');
    }
  }

  @override
  Future<void> deletePrescription(String id) async {
    final response = await _apiService.delete('/prescriptions/$id');

    if (response.statusCode != 200) {
      throw Exception('Failed to delete prescription');
    }
  }
}
