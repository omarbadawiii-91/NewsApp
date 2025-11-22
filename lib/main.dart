import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cupit/cubit/cubitTechnology/technology_cubit.dart';
import 'package:news_app/cupit/cubit/cubitsports/sports_cubit.dart';
import 'package:news_app/cupit/cubit/genral_cubit.dart';
import 'package:news_app/cupit/cubit/cupit_for_bussiness_cubit.dart';
import 'package:news_app/cupit/cubit/science_cubit.dart';
import 'package:news_app/screens/homescreen.dart';

import 'cupit/cubit/cupit_of_news_data_cubit.dart';
import 'cupit/cubit/health_cubit.dart';

void main() {
  runApp(const News());
}

class News extends StatelessWidget {
  const News({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CupitOfNewsDataCubit()),
        BlocProvider(create: (context) => CupitForBussinessCubit()),
        BlocProvider(create: (context) => GenralCubit()),
        BlocProvider(create: (context) => HealthCubit()),
        BlocProvider(create: (context)=> ScienceCubit()),
        BlocProvider(create: (context)=>SportsCubit()),
        BlocProvider(create: (context)=>TechnologyCubit()),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Homescreen()),
    );
  }
}
