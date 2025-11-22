import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:news_app/apicall/apiforcategory.dart';
import 'package:news_app/apicall/news_data_app.dart';

part 'cupit_for_bussiness_state.dart';

class CupitForBussinessCubit extends Cubit<CupitForBussinessState> {
  CupitForBussinessCubit() : super(CupitForBussinessInitial());
  static CupitForBussinessCubit get(context) => BlocProvider.of(context);
  NewsAppData? dataforbusiness;
  getdatabusiness() async {
    emit(CupitForBussinessLoading());
    dataforbusiness = await Newsrequestcategory().getdataofnews("business");
    if (dataforbusiness != null) {
      emit(CupitForBussinessSuccess());
    } else {
      emit(CupitForBussinessError());
    }
  }
}
