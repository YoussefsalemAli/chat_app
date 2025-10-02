import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class UserChatModel {
  String id;
  String name;
  String pfp;
  String email;
  UserChatModel({
    required this.id,
    required this.name,
    required this.pfp,
    required this.email,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'pfp': pfp,
      'email': email,
    };
  }

  factory UserChatModel.fromMap(Map<String, dynamic> map) {
    return UserChatModel(
      id: map['id'] as String,
      name: map['name'] as String,
      pfp: map['pfp'] as String,
      email: map['email'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserChatModel.fromJson(String source) =>
      UserChatModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
