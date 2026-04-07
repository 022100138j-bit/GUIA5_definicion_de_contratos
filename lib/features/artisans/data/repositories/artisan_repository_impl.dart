import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/artisan_entity.dart';
import '../../domain/repositories/artisan_repository.dart';
import '../datasources/artisan_remote_datasource.dart';

class ArtisanRepositoryImpl implements ArtisanRepository {
  final ArtisanRemoteDataSource remoteDataSource;

  ArtisanRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ArtisanEntity>>> getArtisans() async {
    try {
      final result = await remoteDataSource.getArtisans();

      return Right(result.map((e) => e.toEntity()).toList());
    } catch (e) {
      return Left(
        ServerFailure(message: 'Error al obtener artesanos'),
      );
    }
  }

  @override
  Future<Either<Failure, ArtisanEntity>> getArtisanById(int id) {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<ArtisanEntity>>> getArtisansBySpecialty(
    Specialty specialty,
  ) {
    throw UnimplementedError();
  }
}