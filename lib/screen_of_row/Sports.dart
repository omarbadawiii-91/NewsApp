import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cupit/cubit/cubitsports/sports_cubit.dart';


class Sports extends StatefulWidget {
  const Sports({super.key});

  
  @override
  State<Sports> createState() => _SportsState();
}

class _SportsState extends State<Sports> {
  void initState() {
SportsCubit.get(context).getSportsData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage('assets/sports.avif'),fit: BoxFit.fill),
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
          'Sports News',
          style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255), fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
      // ...existing code...
body: BlocBuilder<SportsCubit,SportsState>(
  builder: (context, state) {
    if (state is SportsLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: const Color.fromARGB(255, 52, 41, 153),
        ),
      );
    } else if (state is SportsError) {
      return Center(child: Text('Error loading news data'));
    } else if (state is SportsSuccess &&
       SportsCubit.get(context).dataforsports != null &&
       SportsCubit.get(context).dataforsports!.articles != null) {
      return ListView.builder(
        itemCount: SportsCubit.get(context).dataforsports!.articles!.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(15),
            child: Container(
              alignment: Alignment.center,
              height: 450,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.transparent,
                border: Border.all(
                  color: const Color.fromARGB(255, 136, 126, 126),
                  width: 1,
                  style: BorderStyle.solid,
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Image.network(
                             SportsCubit.get(
                                context,
                              ).dataforsports!.articles![index].urlToImage!,
                              fit: BoxFit.fill,
                              height: 280,
                            ),
                            SizedBox(height: 10),
                            Text(
                             SportsCubit.get(
                                context,
                              ).dataforsports!.articles![index].title!,
                            ),
                            Text(
                             SportsCubit.get(
                                context,
                              ).dataforsports!.articles![index].description!,
                              style: TextStyle(fontSize: 19,fontWeight: FontWeight.bold,)
                            ),
                           
                  ],
                ),
              ),
            ),
          );
        },
      );
    }
    return Center(child: Text('No data available'));
  },
),
    );
  }
}
