// ============================================================================
//  test/features/products/product_repository_mock_test.dart
//
//  Pruebas unitarias — Lab 10
//  Valida: ProductModel (DTO), ProductRepositoryMock (contrato),
//          ProductEntity (reglas de negocio)
// ============================================================================

import 'package:flutter_test/flutter_test.dart';
import 'package:dartz/dartz.dart';

import 'package:artesanias_andinas/core/errors/failures.dart';
import 'package:artesanias_andinas/features/products/data/models/product_model.dart';
import 'package:artesanias_andinas/features/products/data/repositories/product_repository_mock.dart';
import 'package:artesanias_andinas/features/products/domain/entities/product_entity.dart';

void main() {
  // ══════════════════════════════════════════════════════════════════════════
  // ProductModel — DTO
  // ══════════════════════════════════════════════════════════════════════════
  group('ProductModel — DTO', () {
    // JSON de ejemplo simulando respuesta de FakeStore API
    final tJson = {
      'id': 1,
      'title': 'Manta Qero Tradicional',
      'description': 'Manta tejida a mano con lana de alpaca.',
      'price': 180.0,
      'category': 'textiles',
      'image': 'https://picsum.photos/seed/manta/400/400',
      'stock': 12,
      'artisan': 'María Quispe Mamani',
      'origin': 'Q\'ero, Paucartambo',
    };

    final tModel = ProductModel(
      id: 1,
      name: 'Manta Qero Tradicional',
      description: 'Manta tejida a mano con lana de alpaca.',
      price: 180.0,
      category: 'textiles',
      imageUrl: 'https://picsum.photos/seed/manta/400/400',
      stock: 12,
      artisan: 'María Quispe Mamani',
      origin: 'Q\'ero, Paucartambo',
    );

    test('fromJson() debe construir un ProductModel desde JSON de la API', () {
      final result = ProductModel.fromJson(tJson);
      expect(result.id, equals(1));
      expect(result.name, equals('Manta Qero Tradicional'));
      expect(result.price, equals(180.0));
      expect(result.category, equals('textiles'));
    });

    test('toJson() debe serializar correctamente el modelo', () {
      final result = tModel.toJson();
      expect(result['id'], equals(1));
      expect(result['name'], equals('Manta Qero Tradicional'));
      expect(result['price'], equals(180.0));
    });

    test('toEntity() debe convertir el modelo en una ProductEntity válida', () {
      final entity = tModel.toEntity();
      expect(entity, isA<ProductEntity>());
      expect(entity.id, equals(1));
      expect(entity.name, equals('Manta Qero Tradicional'));
      expect(entity.price, equals(180.0));
      expect(entity.category, equals(ProductCategory.textiles));
    });

    test('fromEntity() debe crear un modelo desde una entidad del dominio', () {
      final entity = tModel.toEntity();
      final model = ProductModel.fromEntity(entity);
      expect(model.id, equals(entity.id));
      expect(model.name, equals(entity.name));
      expect(model.price, equals(entity.price));
      expect(model.category, equals(entity.category.name));
    });

    test('fromMap() debe construir desde un mapa de SQLite', () {
      final map = {
        'id': 1,
        'name': 'Manta Qero Tradicional',
        'description': 'Manta tejida a mano.',
        'price': 180.0,
        'category': 'textiles',
        'imageUrl': 'https://picsum.photos/seed/manta/400/400',
        'stock': 12,
        'artisan': 'María Quispe Mamani',
        'origin': 'Q\'ero, Paucartambo',
      };
      final result = ProductModel.fromMap(map);
      expect(result.id, equals(1));
      expect(result.name, equals('Manta Qero Tradicional'));
      expect(result.price, equals(180.0));
    });

    test('Categorías de la API deben mapearse al enum del dominio', () {
      final mappings = {
        'textiles': ProductCategory.textiles,
        "men's clothing": ProductCategory.textiles,
        'ceramica': ProductCategory.ceramica,
        'electronics': ProductCategory.ceramica,
        'joyeria': ProductCategory.joyeria,
        'jewelery': ProductCategory.joyeria,
        'madera': ProductCategory.madera,
        'pintura': ProductCategory.pintura,
        "women's clothing": ProductCategory.pintura,
        'desconocido': ProductCategory.otro,
      };
      for (final entry in mappings.entries) {
        final model = ProductModel(
          id: 0, name: '', description: '', price: 0,
          category: entry.key, imageUrl: '', stock: 0,
          artisan: '', origin: '',
        );
        expect(model.toEntity().category, equals(entry.value),
            reason: 'Categoría "${entry.key}" debería mapear a ${entry.value}');
      }
    });
  });

  // ══════════════════════════════════════════════════════════════════════════
  // ProductRepositoryMock — Contrato
  // ══════════════════════════════════════════════════════════════════════════
  group('ProductRepositoryMock — Contrato', () {
    late ProductRepositoryMock repository;

    setUp(() {
      repository = ProductRepositoryMock();
    });

    test('getProducts() debe retornar Right con lista de productos', () async {
      final result = await repository.getProducts();
      expect(result.isRight(), isTrue);
    });

    test('los productos retornados deben ser ProductEntity', () async {
      final result = await repository.getProducts();
      final products = result.getOrElse(() => []);
      expect(products, isNotEmpty);
      expect(products.first, isA<ProductEntity>());
    });

    test('getProducts() debe retornar al menos 12 productos', () async {
      final result = await repository.getProducts();
      final products = result.getOrElse(() => []);
      expect(products.length, greaterThanOrEqualTo(12));
    });

    test('getProductById() con id existente retorna Right', () async {
      final result = await repository.getProductById(1);
      expect(result.isRight(), isTrue);
      final product = result.getOrElse(() => throw Exception());
      expect(product.id, equals(1));
    });

    test('getProductById() con id inexistente retorna Left(NotFoundFailure)',
        () async {
      final result = await repository.getProductById(9999);
      expect(result.isLeft(), isTrue);
      result.fold(
        (failure) => expect(failure, isA<NotFoundFailure>()),
        (_) => fail('Debería haber retornado Left'),
      );
    });

    test('searchProducts() retorna coincidencias', () async {
      final result = await repository.searchProducts('manta');
      final products = result.getOrElse(() => []);
      expect(products, isNotEmpty);
      expect(
        products.any((p) => p.name.toLowerCase().contains('manta')),
        isTrue,
      );
    });

    test('searchProducts() retorna vacío para query sin resultados', () async {
      final result = await repository.searchProducts('xyzabc123noexiste');
      final products = result.getOrElse(() => []);
      expect(products, isEmpty);
    });

    test('getProductsByCategory() filtra por categoría correctamente',
        () async {
      final result =
          await repository.getProductsByCategory(ProductCategory.textiles);
      final products = result.getOrElse(() => []);
      expect(products, isNotEmpty);
      expect(
        products.every((p) => p.category == ProductCategory.textiles),
        isTrue,
      );
    });

    test('cacheProducts() retorna Right (mock no persiste)', () async {
      final products = [
        const ProductEntity(
          id: 99, name: 'Test', description: '', price: 10,
          category: ProductCategory.otro, imageUrl: '', stock: 1,
          artisan: '', origin: '',
        ),
      ];
      final result = await repository.cacheProducts(products);
      expect(result.isRight(), isTrue);
    });
  });

  // ══════════════════════════════════════════════════════════════════════════
  // ProductEntity — Reglas de Negocio
  // ══════════════════════════════════════════════════════════════════════════
  group('ProductEntity — Reglas de Negocio', () {
    const tProduct = ProductEntity(
      id: 1,
      name: 'Manta Qero',
      description: 'Descripción',
      price: 180.0,
      category: ProductCategory.textiles,
      imageUrl: 'https://picsum.photos/seed/manta/400/400',
      stock: 12,
      artisan: 'María Quispe',
      origin: 'Cusco',
    );

    test('isAvailable es true si stock > 0', () {
      expect(tProduct.isAvailable, isTrue);
    });

    test('isAvailable es false si stock == 0', () {
      final sinStock = tProduct.copyWith(stock: 0);
      expect(sinStock.isAvailable, isFalse);
    });

    test('isPremium es true si precio > 200', () {
      final premium = tProduct.copyWith(price: 250.0);
      expect(premium.isPremium, isTrue);
    });

    test('isPremium es false si precio <= 200', () {
      expect(tProduct.isPremium, isFalse);
    });

    test('formattedPrice retorna formato S/. XX.XX', () {
      expect(tProduct.formattedPrice, equals('S/. 180.00'));
    });

    test('stockStatus retorna "Sin stock" cuando stock == 0', () {
      final sinStock = tProduct.copyWith(stock: 0);
      expect(sinStock.stockStatus, equals('Sin stock'));
    });

    test('stockStatus retorna "Últimas unidades" cuando stock <= 5', () {
      final pocas = tProduct.copyWith(stock: 3);
      expect(pocas.stockStatus, contains('Últimas unidades'));
    });

    test('stockStatus retorna "Disponible" cuando stock > 5', () {
      expect(tProduct.stockStatus, contains('Disponible'));
    });

    test('copyWith crea una nueva entidad con campos actualizados', () {
      final updated = tProduct.copyWith(price: 999.0, stock: 0);
      expect(updated.price, equals(999.0));
      expect(updated.stock, equals(0));
      expect(updated.name, equals(tProduct.name)); // sin cambios
    });

    test('dos entidades con mismos props son iguales (Equatable)', () {
      const other = ProductEntity(
        id: 1, name: 'Manta Qero', description: 'Descripción',
        price: 180.0, category: ProductCategory.textiles,
        imageUrl: 'https://picsum.photos/seed/manta/400/400',
        stock: 12, artisan: 'María Quispe', origin: 'Cusco',
      );
      expect(tProduct, equals(other));
    });
  });
}
