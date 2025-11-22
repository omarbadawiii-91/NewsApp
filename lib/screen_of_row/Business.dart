import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cupit/cubit/cupit_for_bussiness_cubit.dart';
import 'package:news_app/cupit/cubit/cupit_of_news_data_cubit.dart';

class Business extends StatefulWidget {
  const Business({super.key});

  @override
  State<Business> createState() => _BusinessState();
}

class _BusinessState extends State<Business> {
  void initState() {
    CupitForBussinessCubit.get(context).getdatabusiness();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: Image.asset('assets/business.avif').image,fit: BoxFit.fill),
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          iconSize: 30,
          icon: Icon(Icons.arrow_back),
          color: const Color.fromARGB(255, 255, 255, 255),
        ),
        centerTitle: true,
        title: Text(
          'Business News',
          style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255),fontSize: 25, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 51, 22, 20),
      ),
      body: BlocBuilder<CupitForBussinessCubit, CupitForBussinessState>(
        builder: (context, state) {
          return state is CupitForBussinessLoading
              ? Center(
                  child: CircularProgressIndicator(
                    color: const Color.fromARGB(255, 51, 22, 20),
                  ),
                )
              : state is CupitForBussinessError
              ? Center(child: Text('Error loading news data'))
              : Padding(
                padding: const EdgeInsets.all(10),
                child: ListView.builder(
                    itemCount: CupitForBussinessCubit.get(
                      context,
                    ).dataforbusiness?.articles?.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(5),
                        child: Container(
                          alignment: Alignment.center,
                          height: 450,
                          width: 100,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: const Color.fromARGB(255, 143, 129, 129),
                              width: 2,
                              style: BorderStyle.values[1],
                            ),
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Image.network(
                                  CupitForBussinessCubit.get(
                                    context,
                                  ).dataforbusiness!.articles![index].urlToImage!,
                                  fit: BoxFit.fill,
                                  height: 280,
                                ),
                                SizedBox(height: 10),
                                Text(
                                  CupitForBussinessCubit.get(
                                    context,
                                  ).dataforbusiness!.articles![index].title!,
                                ),
                                Text(
                                  CupitForBussinessCubit.get(
                                    context,
                                  ).dataforbusiness!.articles![index].description!,
                                  style: TextStyle(fontSize: 19,fontWeight: FontWeight.bold,)
                                ),
                               
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
              );
        },
      ),
    );
  }
}
