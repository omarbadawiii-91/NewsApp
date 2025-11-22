import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cupit/cubit/cubitTechnology/technology_cubit.dart';



class Technology extends StatefulWidget {
  const Technology({super.key});

  
  @override
  State<Technology> createState() => _TechnologyState();
}

class _TechnologyState extends State<Technology> {
  void initState() {
TechnologyCubit.get(context).getTechnologyData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage('assets/technology.jpeg'),fit: BoxFit.fill),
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
          'Technology News',
          style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255), fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
      // ...existing code...
body: BlocBuilder<TechnologyCubit,TechnologyState>(
  builder: (context, state) {
    if (state is TechnologyLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: const Color.fromARGB(255, 3, 31, 107),
        ),
      );
    } else if (state is TechnologyError) {
      return Center(child: Text('Error loading news data'));
    } else if (state is TechnologySuccess &&
       TechnologyCubit.get(context).datafortechnology != null &&
       TechnologyCubit.get(context).datafortechnology!.articles != null) {
      return ListView.builder(
        itemCount: TechnologyCubit.get(context).datafortechnology!.articles!.length,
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
                             TechnologyCubit.get(
                                context,
                              ).datafortechnology!.articles![index].urlToImage!,
                              fit: BoxFit.fill,
                              height: 280,
                            ),
                            SizedBox(height: 10),
                            Text(
                             TechnologyCubit.get(
                                context,
                              ).datafortechnology!.articles![index].title!,
                            ),
                            Text(
                             TechnologyCubit.get(
                                context,
                              ).datafortechnology!.articles![index].description!
                              ,
                              style: TextStyle(fontSize: 19,fontWeight: FontWeight.bold,),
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
