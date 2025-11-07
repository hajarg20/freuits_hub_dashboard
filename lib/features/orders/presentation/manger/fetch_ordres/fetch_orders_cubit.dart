import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freuits_hub_dashboard/features/orders/domain/entities/data/models/order_entity.dart';
import 'package:freuits_hub_dashboard/features/orders/domain/repos/orders_repo.dart';
import 'package:meta/meta.dart';

part 'fetch_orders_state.dart';

class FetchOrdersCubit extends Cubit<FetchOrdersState> {
  final OrdersRepo ordersRepo;

  FetchOrdersCubit(this.ordersRepo) : super(FetchOrdersInitial());

  StreamSubscription? _streamSubscription;

  void fetchOrders() {
    emit(FetchOrdersLoading());

    _streamSubscription = ordersRepo.fetchOrders().listen(
      (result) {
        result.fold(
          (failure) {
            print('❌ Fetch Orders Failure: ${failure.message}');
            emit(FetchOrdersFailure(failure.message));
          },
          (orders) {
            emit(FetchOrdersSuccess(orders: orders));
          },
        );
      },
      onError: (error, stackTrace) {
        print('❌ Stream Error: $error');
        emit(FetchOrdersFailure('Unexpected error occurred.'));
      },
    );
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
