class UserModel {
  String id;
  String firstName;
  String lastName;
  int age;
  String gender;
  String email;
  String password;
  String addictionType;
  String? profileImage;
  double? weight;

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.gender,
    required this.email,
    required this.password,
    required this.addictionType,
    this.profileImage,
    this.weight,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      age: (json['age'] ?? 0) is int ? json['age'] : int.parse('${json['age'] ?? 0}'),
      gender: json['gender'] ?? '',
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      addictionType: json['addictionType'] ?? '',
      profileImage: json['profileImage'],
      weight: json['weight'] != null ? (json['weight'] as num).toDouble() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'age': age,
      'gender': gender,
      'email': email,
      'password': password,
      'addictionType': addictionType,
      'profileImage': profileImage,
      'weight': weight,
    };
  }

  String get fullName => '$firstName $lastName';
}
