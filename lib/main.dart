import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freuits_hub_dashboard/core/helper_functions/on_generate_routes.dart';
import 'package:freuits_hub_dashboard/core/services/custom_bloc_observer.dart';
import 'package:freuits_hub_dashboard/core/services/get_it_service.dart';
import 'package:freuits_hub_dashboard/core/services/supabase_stoarge.dart';
import 'package:freuits_hub_dashboard/features/dashboard/views/dashboard_view.dart';
import 'package:freuits_hub_dashboard/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ تهيئة Firebase بشكل آمن
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      print('✅ Firebase initialized successfully');
    } else {
      Firebase.app();
      print('✅ Firebase already initialized');
    }
  } catch (e, s) {
    print('❌ Error initializing Firebase: $e');
    print(s);
  }

  // ✅ تهيئة Supabase وإنشاء الباكت
  try {
    await SupabaseStoargeService.initSupabase();
    await SupabaseStoargeService.createBuckets('fruits_images');
    print('✅ Supabase initialized successfully');
  } catch (e, s) {
    print('❌ Error initializing Supabase: $e');
    print(s);
  }

  // ✅ إعداد Bloc Observer و GetIt
  Bloc.observer = CustomBlocObserver();
  setupGetit();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: DashboardView.routeName,
      onGenerateRoute: onGenerateRoute,
    );
  }
}
