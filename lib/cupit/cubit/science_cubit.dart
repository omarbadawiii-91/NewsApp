import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:news_app/apicall/apiforcategory.dart';
import 'package:news_app/apicall/news_data_app.dart';

part 'science_state.dart';

class ScienceCubit extends Cubit<ScienceState> {
  ScienceCubit() : super(ScienceInitial());
  static ScienceCubit get(context) => BlocProvider.of(context);
  NewsAppData? dataforscience;

  getScienceData()async{
    emit(ScienceLoading());
    dataforscience=await Newsrequestcategory().getdataofnews('Science');
    if(dataforscience!=null){
      emit(ScienceSuccess());
    }else{
      emit(ScienceError());
    }
  }
}
