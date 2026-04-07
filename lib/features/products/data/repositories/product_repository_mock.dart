// ============================================================================
//  features/products/data/repositories/product_repository_mock.dart
//
//  REPOSITORIO MOCKEADO — Capa Data
//  Implementa el contrato ProductRepository con datos estáticos en memoria.
//  Útil para desarrollo, demos y pruebas unitarias sin necesidad de red.
// ============================================================================

import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/product_repository.dart';
import '../models/product_model.dart';

class ProductRepositoryMock implements ProductRepository {
  // ── Datos estáticos de prueba (10 base + 2 propios) ──────────────────────
  static final List<ProductModel> _mockProducts = [
    const ProductModel(
      id: 1,
      name: 'Manta Qero Tradicional',
      description:
          'Manta tejida a mano con lana de alpaca pura, con diseños geométricos '
          'de la nación Q\'ero de Paucartambo. Cada pieza tarda 3 semanas en completarse.',
      price: 180.0,
      category: 'textiles',
      imageUrl: 'https://picsum.photos/seed/manta/400/400',
      stock: 12,
      artisan: 'María Quispe Mamani',
      origin: 'Q\'ero, Paucartambo',
    ),
    const ProductModel(
      id: 2,
      name: 'Chullo Chinchero',
      description:
          'Gorro tradicional tejido en telar de cintura con lana de alpaca '
          'teñida con tintes naturales de plantas andinas.',
      price: 65.0,
      category: 'textiles',
      imageUrl: 'https://picsum.photos/seed/chullo/400/400',
      stock: 20,
      artisan: 'Felicitas Huanca Ttito',
      origin: 'Chinchero, Urubamba',
    ),
    const ProductModel(
      id: 3,
      name: 'Vasija Ceremonial Inca',
      description:
          'Réplica de vasija inca (aríbalo) elaborada en arcilla de Pisac, '
          'pintada a mano con pigmentos minerales y cocida en horno de leña.',
      price: 220.0,
      category: 'ceramica',
      imageUrl: 'https://picsum.photos/seed/vasija/400/400',
      stock: 5,
      artisan: 'Domingo Ccoa Quispe',
      origin: 'Pisac, Calca',
    ),
    const ProductModel(
      id: 4,
      name: 'Retablo Ayacuchano',
      description:
          'Retablo de madera tallada y pintada a mano con escenas de la vida '
          'andina. Técnica heredada de generaciones en Ayacucho.',
      price: 350.0,
      category: 'madera',
      imageUrl: 'https://picsum.photos/seed/retablo/400/400',
      stock: 3,
      artisan: 'Edilberto Jiménez Quispe',
      origin: 'Huamanga, Ayacucho',
    ),
    const ProductModel(
      id: 5,
      name: 'Collar de Turquesa Andina',
      description:
          'Collar artesanal con piedras de turquesa extraídas de minas andinas, '
          'engarzadas en plata 950 trabajada a martillo.',
      price: 280.0,
      category: 'joyeria',
      imageUrl: 'https://picsum.photos/seed/collar/400/400',
      stock: 8,
      artisan: 'Rosa Condori Apaza',
      origin: 'San Jerónimo, Cusco',
    ),
    const ProductModel(
      id: 6,
      name: 'Poncho Macusani',
      description:
          'Poncho tejido con fibra de vicuña, la fibra natural más fina del mundo. '
          'Certificado de origen Macusani, Puno.',
      price: 850.0,
      category: 'textiles',
      imageUrl: 'https://picsum.photos/seed/poncho/400/400',
      stock: 2,
      artisan: 'Gregorio Mamani Flores',
      origin: 'Macusani, Puno',
    ),
    const ProductModel(
      id: 7,
      name: 'Cuadro Escuela Cusqueña',
      description:
          'Pintura al óleo sobre lienzo inspirada en la Escuela Cusqueña del '
          'siglo XVII. Representa la Virgen con elementos andinos sincréticos.',
      price: 420.0,
      category: 'pintura',
      imageUrl: 'https://picsum.photos/seed/cuadro/400/400',
      stock: 4,
      artisan: 'Timoteo Ccopa Huillca',
      origin: 'San Blas, Cusco',
    ),
    const ProductModel(
      id: 8,
      name: 'Toro de Pucará',
      description:
          'Toro cerámico de Pucará, símbolo de prosperidad y fertilidad en los '
          'Andes. Elaborado en arcilla local y pintado con esmaltes vitrificados.',
      price: 95.0,
      category: 'ceramica',
      imageUrl: 'https://picsum.photos/seed/toro/400/400',
      stock: 15,
      artisan: 'Valentina Quispe Callo',
      origin: 'Pucará, Puno',
    ),
    const ProductModel(
      id: 9,
      name: 'Aretes Chakana de Plata',
      description:
          'Aretes en forma de chakana (cruz andina) elaborados en plata 950 '
          'con técnica de filigrana. Símbolo de la cosmovisión andina.',
      price: 145.0,
      category: 'joyeria',
      imageUrl: 'https://picsum.photos/seed/aretes/400/400',
      stock: 18,
      artisan: 'Natividad Huanca Quispe',
      origin: 'Mercado San Pedro, Cusco',
    ),
    const ProductModel(
      id: 10,
      name: 'Máscara de Danza Qhapaq Negro',
      description:
          'Máscara tallada en madera de cedro para la danza Qhapaq Negro, '
          'declarada Patrimonio Cultural de la Nación. Pintada con lacas naturales.',
      price: 310.0,
      category: 'madera',
      imageUrl: 'https://picsum.photos/seed/mascara/400/400',
      stock: 6,
      artisan: 'Aurelio Ttito Quispe',
      origin: 'San Sebastián, Cusco',
    ),
    // ── 2 productos propios ──────────────────────────────────────────────────
    const ProductModel(
      id: 11,
      name: 'Tapiz Chinchero Ceremonial',
      description:
          'Tapiz tejido en telar de cintura con diseños de la comunidad de '
          'Chinchero. Representa el calendario agrícola andino con 48 símbolos '
          'distintos. Lana de alpaca teñida con cochinilla y añil.',
      price: 490.0,
      category: 'textiles',
      imageUrl: 'https://picsum.photos/seed/tapiz/400/400',
      stock: 3,
      artisan: 'Lucía Pumayalli Quispe',
      origin: 'Chinchero, Urubamba',
    ),
    const ProductModel(
      id: 12,
      name: 'Kero Ceremonial Tallado',
      description:
          'Vaso ceremonial (kero) tallado en madera de chachacomo, árbol sagrado '
          'andino. Decorado con incrustaciones de nácar y pintura de resina. '
          'Réplica fiel de los keros del período Inca tardío.',
      price: 275.0,
      category: 'madera',
      imageUrl: 'https://picsum.photos/seed/kero/400/400',
      stock: 7,
      artisan: 'Marcelino Huallpa Ccoa',
      origin: 'Oropesa, Quispicanchi',
    ),
  ];

  // ── Implementación del contrato ───────────────────────────────────────────

  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    final entities = _mockProducts.map((m) => m.toEntity()).toList();
    return Right(entities);
  }

  @override
  Future<Either<Failure, ProductEntity>> getProductById(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      final model = _mockProducts.firstWhere((m) => m.id == id);
      return Right(model.toEntity());
    } catch (_) {
      return Left(NotFoundFailure(message: 'Producto #$id no encontrado'));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> searchProducts(
      String query) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final q = query.toLowerCase();
    final results = _mockProducts
        .where((m) =>
            m.name.toLowerCase().contains(q) ||
            m.description.toLowerCase().contains(q) ||
            m.artisan.toLowerCase().contains(q))
        .map((m) => m.toEntity())
        .toList();
    return Right(results);
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getProductsByCategory(
      ProductCategory category) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final results = _mockProducts
        .where((m) => m.category == category.name)
        .map((m) => m.toEntity())
        .toList();
    return Right(results);
  }

  @override
  Future<Either<Failure, void>> cacheProducts(
      List<ProductEntity> products) async {
    // Mock: no persiste nada, simula éxito
    return const Right(null);
  }
}
