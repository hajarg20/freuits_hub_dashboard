import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freuits_hub_dashboard/core/repos/images_repo/images_repo.dart';
import 'package:freuits_hub_dashboard/core/repos/product_repo/products_repo.dart';
import '../../../domain/entities/product_entity.dart';

part 'add_product_state.dart';

class AddProductCubit extends Cubit<AddProductState> {
  AddProductCubit(this.imagesRepo, this.productsRepo)
    : super(AddProductInitial());

  final ImagesRepo imagesRepo;
  final ProductsRepo productsRepo;

  Future<void> addProduct(ProductEntity addProductInputEntity) async {
    emit(AddProductLoading());
    debugPrint("🟡 Starting image upload...");

    try {
      final result = await imagesRepo.uploadImage(addProductInputEntity.image);

      result.fold(
        (failure) {
          debugPrint("❌ Image upload failed: ${failure.message}");
          emit(AddProductFailure("Image upload failed: ${failure.message}"));
        },
        (url) async {
          debugPrint("✅ Image uploaded successfully: $url");

          addProductInputEntity.imageUrl = url;

          debugPrint("🟡 Adding product to Firestore...");
          final productResult = await productsRepo.addProduct(
            addProductInputEntity,
          );

          productResult.fold(
            (failure) {
              debugPrint("❌ Product upload failed: ${failure.message}");
              emit(
                AddProductFailure("Product upload failed: ${failure.message}"),
              );
            },
            (_) {
              debugPrint("✅ Product added successfully to Firestore!");
              emit(AddProductSucceess());
            },
          );
        },
      );
    } catch (e, s) {
      debugPrint("🔥 Unexpected error in AddProductCubit: $e");
      debugPrint(s.toString());
      emit(AddProductFailure("Unexpected error: $e"));
    }
  }
}
