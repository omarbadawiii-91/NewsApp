import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:news_app/apicall/apiforcategory.dart';
import 'package:news_app/apicall/news_data_app.dart';

part 'sports_state.dart';

class SportsCubit extends Cubit<SportsState> {
  SportsCubit() : super(SportsInitial());
  static SportsCubit get(context) => BlocProvider.of(context);
  NewsAppData? dataforsports;
  getSportsData()async{
    emit(SportsLoading());
    dataforsports=await Newsrequestcategory().getdataofnews('Sports');
    if(dataforsports!=null){
      emit(SportsSuccess());
    }else{
      emit(SportsError());
    }
  }
}
