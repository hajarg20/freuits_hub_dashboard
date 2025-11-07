import 'package:freuits_hub_dashboard/core/repos/images_repo/images_repo.dart';
import 'package:freuits_hub_dashboard/core/repos/images_repo/images_repo_impl.dart';
import 'package:freuits_hub_dashboard/core/repos/product_repo/products_repo.dart';
import 'package:freuits_hub_dashboard/core/repos/product_repo/products_repo_impl.dart';
import 'package:freuits_hub_dashboard/core/services/data_service.dart';
import 'package:freuits_hub_dashboard/core/services/firestore_service.dart';
import 'package:freuits_hub_dashboard/core/services/stoarage_service.dart';
import 'package:freuits_hub_dashboard/core/services/supabase_stoarge.dart';
import 'package:freuits_hub_dashboard/features/orders/data/repos/orders_repo_impl.dart';
import 'package:freuits_hub_dashboard/features/orders/domain/repos/orders_repo.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupGetit() {
  // خدمات التخزين والبيانات
  getIt.registerSingleton<StoarageService>(SupabaseStoargeService());
  getIt.registerSingleton<DatabaseService>(FireStoreService());

  // الريبو الخاصة بالصور
  getIt.registerSingleton<ImagesRepo>(
    ImagesRepoImpl(getIt.get<StoarageService>()),
  );

  // الريبو الخاصة بالمنتجات
  getIt.registerSingleton<ProductsRepo>(
    ProductsRepoImpl(getIt.get<DatabaseService>()),
  );

  // الريبو الخاصة بالطلبات
  getIt.registerSingleton<OrdersRepo>(
    OrdersRepoImpl(getIt.get<DatabaseService>()),
  );
}
