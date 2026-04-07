// ============================================================================
//  features/artisans/data/repositories/artisan_repository_mock.dart
//
//  REPOSITORIO MOCKEADO de artesanos — Capa Data
//  Implementa ArtisanRepository con 5 artesanos de comunidades cusqueñas reales.
// ============================================================================

import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/artisan_entity.dart';
import '../../domain/repositories/artisan_repository.dart';
import '../models/artisan_model.dart';

class ArtisanRepositoryMock implements ArtisanRepository {
  static final List<ArtisanModel> _mockArtisans = [
    const ArtisanModel(
      id: 1,
      name: 'María Quispe Mamani',
      community: 'Q\'ero, Paucartambo',
      specialty: 'textiles',
      yearsOfExperience: 22,
      photoUrl: 'https://i.pravatar.cc/150?img=1',
      biography:
          'Tejedora de la nación Q\'ero, heredera de técnicas preincaicas. '
          'Sus mantas son reconocidas por el MINCETUR como Patrimonio Artesanal.',
    ),
    const ArtisanModel(
      id: 2,
      name: 'Domingo Ccoa Quispe',
      community: 'Pisac, Calca',
      specialty: 'ceramica',
      yearsOfExperience: 15,
      photoUrl: 'https://i.pravatar.cc/150?img=2',
      biography:
          'Ceramista de Pisac especializado en réplicas de vasijas incas. '
          'Aprendió el oficio de su padre y abuelo en el Valle Sagrado.',
    ),
    const ArtisanModel(
      id: 3,
      name: 'Timoteo Ccopa Huillca',
      community: 'San Blas, Cusco',
      specialty: 'pintura',
      yearsOfExperience: 18,
      photoUrl: 'https://i.pravatar.cc/150?img=3',
      biography:
          'Pintor del barrio de San Blas, continuador de la Escuela Cusqueña. '
          'Sus obras combinan iconografía inca con técnica colonial europea.',
    ),
    const ArtisanModel(
      id: 4,
      name: 'Natividad Huanca Quispe',
      community: 'Mercado San Pedro, Cusco',
      specialty: 'joyeria',
      yearsOfExperience: 11,
      photoUrl: 'https://i.pravatar.cc/150?img=4',
      biography:
          'Joyera especializada en filigrana de plata con motivos andinos. '
          'Trabaja la chakana, el sol y la luna en piezas únicas.',
    ),
    const ArtisanModel(
      id: 5,
      name: 'Aurelio Ttito Quispe',
      community: 'San Sebastián, Cusco',
      specialty: 'madera',
      yearsOfExperience: 25,
      photoUrl: 'https://i.pravatar.cc/150?img=5',
      biography:
          'Gran Maestro tallador de San Sebastián. Crea máscaras para danzas '
          'declaradas Patrimonio Cultural. Ha formado a más de 30 aprendices.',
    ),
  ];

  @override
  Future<Either<Failure, List<ArtisanEntity>>> getArtisans() async {
    await Future.delayed(const Duration(milliseconds: 400));
    final entities = _mockArtisans.map((m) => m.toEntity()).toList();
    return Right(entities);
  }

  @override
  Future<Either<Failure, ArtisanEntity>> getArtisanById(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      final model = _mockArtisans.firstWhere((m) => m.id == id);
      return Right(model.toEntity());
    } catch (_) {
      return Left(NotFoundFailure(message: 'Artesano #$id no encontrado'));
    }
  }

  @override
  Future<Either<Failure, List<ArtisanEntity>>> getArtisansBySpecialty(
      Specialty specialty) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final results = _mockArtisans
        .where((m) => m.specialty == specialty.name)
        .map((m) => m.toEntity())
        .toList();
    return Right(results);
  }
}
