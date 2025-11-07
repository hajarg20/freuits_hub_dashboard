import 'package:dartz/dartz.dart';
import 'package:freuits_hub_dashboard/core/enums/order_enum.dart';
import 'package:freuits_hub_dashboard/core/errors/failures.dart';
import 'package:freuits_hub_dashboard/core/services/data_service.dart';
import 'package:freuits_hub_dashboard/core/utils/backend_endpoint.dart';
import 'package:freuits_hub_dashboard/features/orders/domain/entities/data/models/order_entity.dart';
import '../../domain/repos/orders_repo.dart';
import '../models/order_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class OrdersRepoImpl implements OrdersRepo {
  final DatabaseService _dataService;

  OrdersRepoImpl(this._dataService);

  @override
  Stream<Either<Failure, List<OrderEntity>>> fetchOrders() async* {
    try {
      final firestore = FirebaseFirestore.instance;
      final stream = firestore
          .collection(BackendEndpoint.getOrders)
          .snapshots();

      await for (var snapshot in stream) {
        final orders = snapshot.docs
            .map((doc) => OrderModel.fromSnapshot(doc).toEntity())
            .toList();

        yield Right(orders);
      }
    } catch (e, st) {
      print('❌ Error fetching orders: $e\n$st');
      yield Left(ServerFailure('Failed to fetch orders: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> updateOrder({
    required OrderStatusEnum status,
    required String orderID,
  }) async {
    try {
      print('🟠 Updating order: ID=$orderID, Status=${status.name}');

      if (orderID.isEmpty) {
        return Left(ServerFailure('Order ID must not be empty'));
      }

      await _dataService.updateData(
        data: {'status': status.name},
        path: BackendEndpoint.updateOrder,
        documentId: orderID,
      );

      print('✅ Order updated successfully');
      return right(null);
    } catch (e, st) {
      print('❌ Failed to update order: $e\n$st');
      return Left(ServerFailure('Failed to update order: $e'));
    }
  }
}
