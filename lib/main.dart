import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // ✅ IMPORT FOR RIVERPOD

import 'app/view/app.dart'; // Your main App widget

void main() async {
  // Ensure Flutter is ready before using plugins
  WidgetsFlutterBinding.ensureInitialized();

  print('🚀 INICIANDO MAIN.DART - Inicialización de la app');

  print('🎯 MAIN.DART COMPLETADO - Lanzando ProviderScope');

  // ✅ WRAP YOUR APP with ProviderScope for Riverpod to work
  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}
