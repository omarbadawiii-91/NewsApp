import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cupit/cubit/genral_cubit.dart';
import 'package:news_app/cupit/cubit/cupit_for_bussiness_cubit.dart';
import 'package:news_app/cupit/cubit/cupit_of_news_data_cubit.dart';

class Genral extends StatefulWidget {
  const Genral({super.key});

  @override
  State<Genral> createState() => _GenralState();
}

class _GenralState extends State<Genral> {
  void initState() {
    GenralCubit.get(context).getdataGenral();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage('assets/general.avif'),fit: BoxFit.fill),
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
          'Genral News',
          style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255),fontSize: 25, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 106, 221, 221),
      ),
      // ...existing code...
body: BlocBuilder<GenralCubit, GenralState>(
  builder: (context, state) {
    if (state is GenralLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: const Color.fromARGB(255, 112, 234, 255),
        ),
      );
    } else if (state is GenralError) {
      return Center(child: Text('Error loading news data'));
    } else if (state is GenralSuccess &&
        GenralCubit.get(context).dataforGenral != null &&
        GenralCubit.get(context).dataforGenral!.articles != null) {
      return ListView.builder(
        itemCount: 13,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(15),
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
                   style: BorderStyle.solid,
                 ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Image.network(
                              GenralCubit.get(
                                context,
                              ).dataforGenral!.articles![index].urlToImage!,
                              fit: BoxFit.fill,
                              height: 280,
                            ),
                            SizedBox(height: 10),
                            Text(
                              GenralCubit.get(
                                context,
                              ).dataforGenral!.articles![index].title!,
                            ),
                            Text(
                              GenralCubit.get(
                                context,
                              ).dataforGenral!.articles![index].description!,
                              style: TextStyle(fontSize: 19,fontWeight: FontWeight.bold,)
                            ),
                            
                  ],
                ),
              ),
            ),
          );
        },
      );
    } else {
      return Center(child: Text('No news data available'));
    }
  },
),
// ...existing code...
    );
  }
}
