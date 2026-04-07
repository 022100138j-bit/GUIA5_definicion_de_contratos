// ============================================================================
//  main.dart
//  Punto de entrada de la aplicación "Artesanías Andinas"
//
//  SIS048 – Desarrollo de Software II | Unidad II
//  Universidad Andina del Cusco
//
//  CONCEPTO CLAVE: Inicializa el contenedor de IoC (get_it) ANTES
//  de lanzar la UI y precarga productos en SQLite para modo offline-first.
// ============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'dart:io';

import 'core/di/injection_container.dart' as di;
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'features/products/domain/repositories/product_repository.dart';
import 'features/products/data/repositories/product_repository_impl.dart';

Future<void> main() async {
  // 1. Asegurar que Flutter esté listo antes de inicializar plugins/BD
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Inicializar sqflite_common_ffi para Windows/Linux/macOS
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  // 3. Inicializar todas las dependencias en get_it
  await di.init();

  // 3. ──────────── Precargar productos en SQLite ────────────
  //    Si la API falla, se usarán productos fake
  try {
    final productRepository =
        di.sl<ProductRepository>() as ProductRepositoryImpl;
    await productRepository.preloadProducts();
  } catch (e) {
    // No hacemos nada, la UI tomará productos del caché o fakeProducts
    debugPrint('Error al precargar productos: $e');
  }

  // 4. Lanzar la app envuelta en ProviderScope (Riverpod)
  runApp(
    const ProviderScope(
      child: ArtesaniasApp(),
    ),
  );
}

class ArtesaniasApp extends StatelessWidget {
  const ArtesaniasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Artesanías Andinas',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: appRouter,
    );
  }
}