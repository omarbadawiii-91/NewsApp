import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cupit/cubit/science_cubit.dart' ;


class Science extends StatefulWidget {
  const Science({super.key});

  
  @override
  State<Science> createState() => _ScienceState();
}

class _ScienceState extends State<Science> {
  void initState() {
ScienceCubit.get(context).getScienceData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage('assets/science.avif'),fit: BoxFit.cover),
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
          'Science News',
          style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255),fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
      // ...existing code...
body: BlocBuilder<ScienceCubit,ScienceState>(
  builder: (context, state) {
    if (state is ScienceLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: const Color.fromARGB(255, 60, 24, 82),
        ),
      );
    } else if (state is ScienceError) {
      return Center(child: Text('Error loading news data'));
    } else if (state is ScienceSuccess &&
       ScienceCubit.get(context).dataforscience != null &&
       ScienceCubit.get(context).dataforscience!.articles != null) {
      return ListView.builder(
        itemCount: ScienceCubit.get(context).dataforscience!.articles!.length,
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
                             ScienceCubit.get(
                                context,
                              ).dataforscience!.articles![index].urlToImage!,
                              fit: BoxFit.fill,
                              height: 280,
                            ),
                            SizedBox(height: 10),
                            Text(
                             ScienceCubit.get(
                                context,
                              ).dataforscience!.articles![index].title!,
                            ),
                            Text(
                             ScienceCubit.get(
                                context,
                              ).dataforscience!.articles![index].description!,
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
