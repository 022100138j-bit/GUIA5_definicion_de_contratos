import 'package:equatable/equatable.dart';

enum Specialty {
  textiles,
  ceramica,
  joyeria,
  madera,
  pintura,
}

class ArtisanEntity extends Equatable {
  final int id;
  final String name;
  final String community;
  final Specialty specialty;
  final int yearsOfExperience;
  final String photoUrl;
  final String biography;

  const ArtisanEntity({
    required this.id,
    required this.name,
    required this.community,
    required this.specialty,
    required this.yearsOfExperience,
    required this.photoUrl,
    required this.biography,
  });

  //  Regla de negocio 1
  bool get isMaster => yearsOfExperience >= 10;

  //  Regla de negocio 2
  String get title {
    if (yearsOfExperience >= 20) return "Gran Maestro";
    if (yearsOfExperience >= 10) return "Maestro Artesano";
    return "Artesano";
  }

  @override
  List<Object?> get props => [
        id,
        name,
        specialty,
        yearsOfExperience,
      ];
}