part of 'health_cubit.dart';

sealed class HealthState {}

final class HealthInitial extends HealthState {}
final class HealthLoading extends HealthState {}
final class HealthSuccess extends HealthState {}
final class HealthError extends HealthState {
}
