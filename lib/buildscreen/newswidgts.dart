import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cupit/cubit/cupit_of_news_data_cubit.dart';

class Newswidgts extends StatelessWidget {
  const Newswidgts({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CupitOfNewsDataCubit, CupitOfNewsDataState>(
      builder: (context, state) {
        return state is CupitOfNewsDataLoading
            ? Center(child: CircularProgressIndicator(color: Colors.amber))
            : state is CupitOfNewsDataError
            ? Center(child: Text('Error loading news data'))
            : ListView.builder(
              
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                 itemCount: 12,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      alignment: Alignment.center,
                      height: 450,
                      width: 100,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(0, 146, 79, 79),
                       borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color.fromARGB(255, 143, 129, 129),
                          width: 2,
                          style: BorderStyle.solid,
                          
                        ),
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Image.network(
                              CupitOfNewsDataCubit.get(
                                context,
                              ).datanews!.articles![index].urlToImage!,
                              fit: BoxFit.fill,
                              height: 200,
                            ),
                            SizedBox(height: 10),
                            Text(
                              CupitOfNewsDataCubit.get(
                                context,
                              ).datanews!.articles![index].title!,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              CupitOfNewsDataCubit.get(
                                context,
                              ).datanews!.articles![index].description!,
                              style: TextStyle(fontSize: 16),
                              maxLines: 5,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
      },
    );
  }
}

