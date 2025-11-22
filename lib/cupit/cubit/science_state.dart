part of 'science_cubit.dart';

@immutable
sealed class ScienceState {}

final class ScienceInitial extends ScienceState {}
final class ScienceLoading extends ScienceState {}
final class ScienceSuccess extends ScienceState {}
final class ScienceError extends ScienceState {}
