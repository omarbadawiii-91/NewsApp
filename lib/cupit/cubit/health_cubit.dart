import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/apicall/apiforcategory.dart';
import 'package:news_app/apicall/news_data_app.dart';
part 'health_state.dart';
class HealthCubit extends Cubit<HealthState> {
  HealthCubit() : super(HealthInitial());
  static HealthCubit get(context)=>BlocProvider.of(context);
  NewsAppData? dataforhealth;
  getdataHealth()async{
    emit(HealthLoading());
    dataforhealth=await Newsrequestcategory().getdataofnews('Health');
    if(dataforhealth!=null){
      emit(HealthSuccess());
    }else{
      emit(HealthError());
    }
  }
}
