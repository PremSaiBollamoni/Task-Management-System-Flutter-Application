import 'package:hive/hive.dart';

part 'user.g.dart';

@HiveType(typeId: 2)
class User extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String phoneNumber;

  @HiveField(2)
  late String name;

  @HiveField(3)
  late DateTime createdAt;

  User({
    required this.id,
    required this.phoneNumber,
    required this.name,
    DateTime? createdAt,
  }) {
    this.createdAt = createdAt ?? DateTime.now();
  }
}