import 'package:dartz/dartz.dart';
import 'package:freuits_hub_dashboard/core/errors/failures.dart';
import 'package:freuits_hub_dashboard/core/repos/product_repo/products_repo.dart';
import 'package:freuits_hub_dashboard/core/services/data_service.dart';
import 'package:freuits_hub_dashboard/features/add_product/data/models/product_model.dart';
import 'package:freuits_hub_dashboard/features/add_product/domain/entities/product_entity.dart';
import '../../utils/backend_endpoint.dart';

class ProductsRepoImpl implements ProductsRepo {
  final DatabaseService databaseService;

  ProductsRepoImpl(this.databaseService);
  @override
  Future<Either<Failure, void>> addProduct(
    ProductEntity addProductInputEntity,
  ) async {
    try {
      await databaseService.addData(
        path: BackendEndpoint.productsCollection,
        data: ProductModel.fromEntity(addProductInputEntity).toJson(),
      );

      print('✅ Product added successfully to Firestore!');
      return const Right(null);
    } catch (e, stacktrace) {
      print('❌ Error while adding product: $e');
      print(stacktrace);
      return Left(ServerFailure(e.toString()));
    }
  }
}
