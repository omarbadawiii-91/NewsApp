part of 'genral_cubit.dart';

@immutable
sealed class GenralState {}

final class GenralInitial extends GenralState {}
final class GenralLoading extends GenralState {}
final class GenralSuccess extends GenralState {}
final class GenralError extends GenralState {}
