part of 'cupit_for_bussiness_cubit.dart';

@immutable
sealed class CupitForBussinessState {}

final class CupitForBussinessInitial extends CupitForBussinessState {}

final class CupitForBussinessSuccess extends CupitForBussinessState {}

final class CupitForBussinessError extends CupitForBussinessState {}

final class CupitForBussinessLoading extends CupitForBussinessState {}
