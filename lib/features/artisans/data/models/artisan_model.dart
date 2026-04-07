// ============================================================================
//  features/artisans/data/models/artisan_model.dart
//
//  DTO de artesanos — Capa Data
//  Sabe de JSON y SQLite. NO contiene reglas de negocio.
//  Convierte datos externos a ArtisanEntity mediante .toEntity().
// ============================================================================

import '../../domain/entities/artisan_entity.dart';

class ArtisanModel {
  final int id;
  final String name;
  final String community;
  final String specialty;
  final int yearsOfExperience;
  final String photoUrl;
  final String biography;

  const ArtisanModel({
    required this.id,
    required this.name,
    required this.community,
    required this.specialty,
    required this.yearsOfExperience,
    required this.photoUrl,
    required this.biography,
  });

  // ── JSON → Model (respuesta de la API) ───────────────────────────────────
  factory ArtisanModel.fromJson(Map<String, dynamic> json) {
    return ArtisanModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      community: (json['address'] as Map<String, dynamic>?)?['city'] as String? ?? 'Cusco',
      specialty: json['specialty'] as String? ?? 'textiles',
      yearsOfExperience: json['yearsOfExperience'] as int? ?? 5,
      photoUrl: json['photoUrl'] as String? ??
          'https://i.pravatar.cc/150?img=${json['id']}',
      biography: json['biography'] as String? ?? 'Artesano tradicional andino.',
    );
  }

  // ── Model → JSON ─────────────────────────────────────────────────────────
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'community': community,
        'specialty': specialty,
        'yearsOfExperience': yearsOfExperience,
        'photoUrl': photoUrl,
        'biography': biography,
      };

  // ── SQLite map → Model ───────────────────────────────────────────────────
  factory ArtisanModel.fromMap(Map<String, dynamic> map) {
    return ArtisanModel(
      id: map['id'] as int,
      name: map['name'] as String,
      community: map['community'] as String? ?? 'Cusco',
      specialty: map['specialty'] as String? ?? 'textiles',
      yearsOfExperience: map['yearsOfExperience'] as int? ?? 0,
      photoUrl: map['photoUrl'] as String? ?? '',
      biography: map['biography'] as String? ?? '',
    );
  }

  // ── Model → SQLite map ───────────────────────────────────────────────────
  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'community': community,
        'specialty': specialty,
        'yearsOfExperience': yearsOfExperience,
        'photoUrl': photoUrl,
        'biography': biography,
      };

  // ── Model → Entity (cruza la frontera Data → Domain) ────────────────────
  ArtisanEntity toEntity() {
    return ArtisanEntity(
      id: id,
      name: name,
      community: community,
      specialty: _parseSpecialty(specialty),
      yearsOfExperience: yearsOfExperience,
      photoUrl: photoUrl,
      biography: biography,
    );
  }

  // ── Entity → Model (para persistir) ─────────────────────────────────────
  factory ArtisanModel.fromEntity(ArtisanEntity entity) {
    return ArtisanModel(
      id: entity.id,
      name: entity.name,
      community: entity.community,
      specialty: entity.specialty.name,
      yearsOfExperience: entity.yearsOfExperience,
      photoUrl: entity.photoUrl,
      biography: entity.biography,
    );
  }

  // ── Mapeo de especialidad (String → enum del Domain) ────────────────────
  static Specialty _parseSpecialty(String raw) {
    switch (raw.toLowerCase()) {
      case 'textiles':
        return Specialty.textiles;
      case 'ceramica':
      case 'cerámica':
        return Specialty.ceramica;
      case 'joyeria':
      case 'joyería':
        return Specialty.joyeria;
      case 'madera':
        return Specialty.madera;
      case 'pintura':
        return Specialty.pintura;
      default:
        return Specialty.textiles;
    }
  }
}