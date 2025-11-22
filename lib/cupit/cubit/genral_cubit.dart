import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:news_app/apicall/apiforcategory.dart';
import 'package:news_app/apicall/news_data_app.dart';

part 'genral_state.dart';

class GenralCubit extends Cubit<GenralState> {
  GenralCubit() : super(GenralInitial());
  static GenralCubit get(context) => BlocProvider.of(context);
  NewsAppData? dataforGenral;
  getdataGenral() async {
    emit(GenralLoading());
    dataforGenral = await Newsrequestcategory().getdataofnews("all");
    if (dataforGenral != null) {
      emit(GenralSuccess());
    } else {
      emit(GenralError());
    }
  }
}
