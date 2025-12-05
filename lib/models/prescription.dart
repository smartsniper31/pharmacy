class Prescription {
  final String? id;
  final String patient;
  final String medication;
  final String dosage;

  Prescription({this.id, required this.patient, required this.medication, required this.dosage});

  factory Prescription.fromJson(Map<String, dynamic> json) {
    return Prescription(
      id: json['id'],
      patient: json['patient'],
      medication: json['medication'],
      dosage: json['dosage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patient': patient,
      'medication': medication,
      'dosage': dosage,
    };
  }
}
