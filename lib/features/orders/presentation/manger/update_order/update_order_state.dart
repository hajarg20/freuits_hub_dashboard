// lib/features/orders/presentation/manger/update_order/update_order_state.dart
part of 'update_order_cubit.dart';

@immutable
abstract class UpdateOrderState {}

class UpdateOrderInitial extends UpdateOrderState {}

class UpdateOrderLoading extends UpdateOrderState {}

class UpdateOrderSuccess extends UpdateOrderState {}

class UpdateOrderFailure extends UpdateOrderState {
  final String message;
  UpdateOrderFailure(this.message);
}
