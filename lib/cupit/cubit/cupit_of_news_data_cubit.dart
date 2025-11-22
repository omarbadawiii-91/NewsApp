import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/apicall/apiforcategory.dart';
import 'package:news_app/apicall/news_data_app.dart';
part 'cupit_of_news_data_state.dart';

class CupitOfNewsDataCubit extends Cubit<CupitOfNewsDataState> {
  CupitOfNewsDataCubit() : super(CupitOfNewsDataInitial());
  static CupitOfNewsDataCubit get(context) => BlocProvider.of(context);
  NewsAppData? datanews = NewsAppData();
  getnewsdata() async {
    emit(CupitOfNewsDataLoading());
    datanews = await Newsrequestcategory().getdataofnews("general");
    if (datanews != null) {
      emit(CupitOfNewsDataSuccess());
    } else {
      emit(CupitOfNewsDataError());
    }
  }
}
