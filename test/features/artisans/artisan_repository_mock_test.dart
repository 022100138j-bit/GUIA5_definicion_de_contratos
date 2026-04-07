// ============================================================================
//  test/features/artisans/artisan_repository_mock_test.dart
//
//  Pruebas unitarias — Lab 10 (Extensión: Feature Artisans)
//  Valida: ArtisanModel (DTO), ArtisanRepositoryMock (contrato),
//          ArtisanEntity (reglas de negocio)
// ============================================================================

import 'package:flutter_test/flutter_test.dart';

import 'package:artesanias_andinas/core/errors/failures.dart';
import 'package:artesanias_andinas/features/artisans/data/models/artisan_model.dart';
import 'package:artesanias_andinas/features/artisans/data/repositories/artisan_repository_mock.dart';
import 'package:artesanias_andinas/features/artisans/domain/entities/artisan_entity.dart';

void main() {
  // ══════════════════════════════════════════════════════════════════════════
  // ArtisanModel — DTO
  // ══════════════════════════════════════════════════════════════════════════
  group('ArtisanModel — DTO', () {
    const tModel = ArtisanModel(
      id: 1,
      name: 'María Quispe Mamani',
      community: 'Q\'ero, Paucartambo',
      specialty: 'textiles',
      yearsOfExperience: 22,
      photoUrl: 'https://i.pravatar.cc/150?img=1',
      biography: 'Tejedora de la nación Q\'ero.',
    );

    test('toEntity() debe retornar una ArtisanEntity válida', () {
      final entity = tModel.toEntity();
      expect(entity, isA<ArtisanEntity>());
      expect(entity.id, equals(1));
      expect(entity.name, equals('María Quispe Mamani'));
      expect(entity.specialty, equals(Specialty.textiles));
      expect(entity.yearsOfExperience, equals(22));
    });

    test('fromEntity() debe crear un modelo desde una entidad', () {
      final entity = tModel.toEntity();
      final model = ArtisanModel.fromEntity(entity);
      expect(model.id, equals(entity.id));
      expect(model.name, equals(entity.name));
      expect(model.specialty, equals(entity.specialty.name));
    });

    test('toJson() debe serializar todos los campos', () {
      final json = tModel.toJson();
      expect(json['id'], equals(1));
      expect(json['name'], equals('María Quispe Mamani'));
      expect(json['specialty'], equals('textiles'));
      expect(json['yearsOfExperience'], equals(22));
    });

    test('fromMap() debe construir desde un mapa de SQLite', () {
      final map = {
        'id': 1,
        'name': 'María Quispe Mamani',
        'community': 'Q\'ero, Paucartambo',
        'specialty': 'textiles',
        'yearsOfExperience': 22,
        'photoUrl': 'https://i.pravatar.cc/150?img=1',
        'biography': 'Tejedora de la nación Q\'ero.',
      };
      final result = ArtisanModel.fromMap(map);
      expect(result.id, equals(1));
      expect(result.specialty, equals('textiles'));
    });

    test('Especialidades deben mapearse correctamente al enum', () {
      final mappings = {
        'textiles': Specialty.textiles,
        'ceramica': Specialty.ceramica,
        'cerámica': Specialty.ceramica,
        'joyeria': Specialty.joyeria,
        'joyería': Specialty.joyeria,
        'madera': Specialty.madera,
        'pintura': Specialty.pintura,
      };
      for (final entry in mappings.entries) {
        final model = ArtisanModel(
          id: 0, name: '', community: '', specialty: entry.key,
          yearsOfExperience: 0, photoUrl: '', biography: '',
        );
        expect(model.toEntity().specialty, equals(entry.value),
            reason: '"${entry.key}" debería mapear a ${entry.value}');
      }
    });
  });

  // ══════════════════════════════════════════════════════════════════════════
  // ArtisanRepositoryMock — Contrato
  // ══════════════════════════════════════════════════════════════════════════
  group('ArtisanRepositoryMock — Contrato', () {
    late ArtisanRepositoryMock repository;

    setUp(() {
      repository = ArtisanRepositoryMock();
    });

    test('getArtisans() debe retornar Right con lista de artesanos', () async {
      final result = await repository.getArtisans();
      expect(result.isRight(), isTrue);
    });

    test('getArtisans() debe retornar al menos 5 artesanos', () async {
      final result = await repository.getArtisans();
      final artisans = result.getOrElse(() => []);
      expect(artisans.length, greaterThanOrEqualTo(5));
    });

    test('los artesanos retornados deben ser ArtisanEntity', () async {
      final result = await repository.getArtisans();
      final artisans = result.getOrElse(() => []);
      expect(artisans.first, isA<ArtisanEntity>());
    });

    test('getArtisanById() con id existente retorna Right', () async {
      final result = await repository.getArtisanById(1);
      expect(result.isRight(), isTrue);
      final artisan = result.getOrElse(() => throw Exception());
      expect(artisan.id, equals(1));
    });

    test('getArtisanById() con id inexistente retorna Left(NotFoundFailure)',
        () async {
      final result = await repository.getArtisanById(9999);
      expect(result.isLeft(), isTrue);
      result.fold(
        (failure) => expect(failure, isA<NotFoundFailure>()),
        (_) => fail('Debería haber retornado Left'),
      );
    });

    test('getArtisansBySpecialty() filtra por especialidad correctamente',
        () async {
      final result =
          await repository.getArtisansBySpecialty(Specialty.textiles);
      final artisans = result.getOrElse(() => []);
      expect(artisans, isNotEmpty);
      expect(
        artisans.every((a) => a.specialty == Specialty.textiles),
        isTrue,
      );
    });
  });

  // ══════════════════════════════════════════════════════════════════════════
  // ArtisanEntity — Reglas de Negocio
  // ══════════════════════════════════════════════════════════════════════════
  group('ArtisanEntity — Reglas de Negocio', () {
    const tArtisan = ArtisanEntity(
      id: 5,
      name: 'Aurelio Ttito Quispe',
      community: 'San Sebastián, Cusco',
      specialty: Specialty.madera,
      yearsOfExperience: 25,
      photoUrl: 'https://i.pravatar.cc/150?img=5',
      biography: 'Gran Maestro tallador.',
    );

    test('isMaster es true si yearsOfExperience >= 10', () {
      expect(tArtisan.isMaster, isTrue);
    });

    test('isMaster es false si yearsOfExperience < 10', () {
      const novato = ArtisanEntity(
        id: 99, name: 'Novato', community: 'Cusco',
        specialty: Specialty.textiles, yearsOfExperience: 5,
        photoUrl: '', biography: '',
      );
      expect(novato.isMaster, isFalse);
    });

    test('title es "Gran Maestro" con 20+ años', () {
      expect(tArtisan.title, equals('Gran Maestro'));
    });

    test('title es "Maestro Artesano" con 10-19 años', () {
      const maestro = ArtisanEntity(
        id: 2, name: 'Maestro', community: 'Cusco',
        specialty: Specialty.ceramica, yearsOfExperience: 15,
        photoUrl: '', biography: '',
      );
      expect(maestro.title, equals('Maestro Artesano'));
    });

    test('title es "Artesano" con menos de 10 años', () {
      const aprendiz = ArtisanEntity(
        id: 3, name: 'Aprendiz', community: 'Cusco',
        specialty: Specialty.joyeria, yearsOfExperience: 3,
        photoUrl: '', biography: '',
      );
      expect(aprendiz.title, equals('Artesano'));
    });
  });
}
