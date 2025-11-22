part of 'technology_cubit.dart';

@immutable
sealed class TechnologyState {}

final class TechnologyInitial extends TechnologyState {}
final class TechnologyLoading extends TechnologyState {}
final class TechnologySuccess extends TechnologyState {}
final class TechnologyError extends TechnologyState {}
