class PatientModel {
  final String id;
  final String name;
  final int age;
  final String gender;
  final String phone;
  final String bloodGroup;
  final List<String> allergies;
  final DateTime lastVisit;
  final String? profileImage;

  PatientModel({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.phone,
    required this.bloodGroup,
    required this.allergies,
    required this.lastVisit,
    this.profileImage,
  });

  // Factory constructor for JSON deserialization
  factory PatientModel.fromJson(Map<String, dynamic> json) {
    // Backend returns history as a nested Map
    final history = json['history'] is Map
        ? json['history']
        : <String, dynamic>{};

    return PatientModel(
      id: json['id'].toString(),
      name: json['name'],
      age: json['age'],
      gender: json['gender'],
      phone: json['phone'],
      bloodGroup: history['bloodGroup'] ?? 'Unknown',
      allergies: List<String>.from(history['allergies'] ?? []),
      lastVisit: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      profileImage: json['profileImage'],
    );
  }

  // Method for JSON serialization
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'age': age,
      'gender': gender,
      'phone': phone,
      // Wrap extras into history for backend
      'history': {
        'bloodGroup': bloodGroup,
        'allergies': allergies,
        'lastVisit': lastVisit.toIso8601String(),
      },
    };
  }

  // Mock data generator
  static List<PatientModel> get mockPatients => [
    PatientModel(
      id: '1',
      name: 'Rajesh Kumar',
      age: 45,
      gender: 'Male',
      phone: '+91 9876543210',
      bloodGroup: 'O+',
      allergies: ['Peanuts'],
      lastVisit: DateTime.now().subtract(const Duration(days: 2)),
    ),
    PatientModel(
      id: '2',
      name: 'Sarah Smith',
      age: 29,
      gender: 'Female',
      phone: '+91 9876543211',
      bloodGroup: 'A+',
      allergies: [],
      lastVisit: DateTime.now().subtract(const Duration(days: 10)),
    ),
  ];
}
