import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/buildscreen/horizinatalwidgt.dart';
import 'package:news_app/cupit/cubit/cupit_of_news_data_cubit.dart';
import 'package:news_app/screen_of_row/Business.dart';
import 'package:news_app/screens/category/item_of_category.dart';
import 'package:news_app/buildscreen/newswidgts.dart';

class Homescreen extends StatefulWidget {
  Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  void initState() {
    CupitOfNewsDataCubit.get(context).getnewsdata();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text.rich(
          TextSpan(
            text: 'News',
            style: TextStyle(
              color: Colors.black,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            children: [
              TextSpan(
                text: 'Cloud',
                style: TextStyle(
                  color: const Color.fromARGB(255, 238, 218, 42),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<CupitOfNewsDataCubit, CupitOfNewsDataState>(
        builder: (context, state) {
          return state is CupitOfNewsDataLoading
              ? Center(child: CircularProgressIndicator(color: Colors.amber))
              : state is CupitOfNewsDataError
              ? Center(child: Text('Error loading news data'))
              : SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Column(
                    children: [Upscreen(), SizedBox(height: 20), Newswidgts()],
                  ),
                );
        },
      ),
    );
  }
}
