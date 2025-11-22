part of 'cupit_of_news_data_cubit.dart';

sealed class CupitOfNewsDataState {}

final class CupitOfNewsDataInitial extends CupitOfNewsDataState {}

final class CupitOfNewsDataSuccess extends CupitOfNewsDataState {}

final class CupitOfNewsDataError extends CupitOfNewsDataState {}

final class CupitOfNewsDataLoading extends CupitOfNewsDataState {}
