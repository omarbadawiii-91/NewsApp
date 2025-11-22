import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:news_app/apicall/apiforcategory.dart';
import 'package:news_app/apicall/news_data_app.dart';
import 'package:news_app/main.dart';

part 'technology_state.dart';

class TechnologyCubit extends Cubit<TechnologyState> {
  TechnologyCubit() : super(TechnologyInitial());
  static TechnologyCubit get(context) => BlocProvider.of(context);
  NewsAppData? datafortechnology;
  getTechnologyData()async{
    emit(TechnologyLoading());
  datafortechnology=await Newsrequestcategory().getdataofnews("technology");
  if(datafortechnology!=null){
    emit(TechnologySuccess());
  }
  else{
    emit(TechnologyError());
  }
  }

}
