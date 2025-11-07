import 'dart:io';
import 'package:freuits_hub_dashboard/core/utils/constants.dart';
import 'package:freuits_hub_dashboard/core/services/stoarage_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path/path.dart' as b;

class SupabaseStoargeService implements StoarageService {
  static late Supabase _supabase;

  // تهيئة Supabase
  static Future<void> initSupabase() async {
    _supabase = await Supabase.initialize(
      url: kSupabaseUrl,
      anonKey: kSupabaseKey,
    );
  }

  // إنشاء bucket
  static Future<void> createBuckets(String bucketName) async {
    final buckets = await _supabase.client.storage.listBuckets();
    bool isBucketExists = buckets.any((b) => b.id == bucketName);

    if (!isBucketExists) {
      await _supabase.client.storage.createBucket(bucketName);
    }
  }

  @override
  Future<String> uploadFile(File file, String path) async {
    String fileName = b.basename(file.path);
    var resutl = await _supabase.client.storage
        .from('fruits_images')
        .upload('$path/$fileName', file);
    return resutl;
  }
}
