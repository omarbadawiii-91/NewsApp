part of 'sports_cubit.dart';

@immutable
sealed class SportsState {}

final class SportsInitial extends SportsState {}
final class SportsLoading extends SportsState {}
final class SportsSuccess extends SportsState {}
final class SportsError extends SportsState {}
