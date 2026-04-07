import 'package:dio/dio.dart';
import '../models/artisan_model.dart';

abstract class ArtisanRemoteDataSource {
  Future<List<ArtisanModel>> getArtisans();
}

class ArtisanRemoteDataSourceImpl implements ArtisanRemoteDataSource {
  final Dio client;

  ArtisanRemoteDataSourceImpl({required this.client});

  @override
  Future<List<ArtisanModel>> getArtisans() async {
    final response = await client.get('/users');

    final List data = response.data;

    return data.map((e) => ArtisanModel.fromJson(e)).toList();
  }
}