import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cupit/cubit/health_cubit.dart';


class Health extends StatefulWidget {
  const Health({super.key});

  
  @override
  State<Health> createState() => _HealthState();
}

class _HealthState extends State<Health> {
  void initState() {
HealthCubit.get(context).getdataHealth();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: Image.asset('assets/health.avif').image,fit: BoxFit.fill),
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
          'Health News',
          style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255),fontSize: 25, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 36, 16, 16),
      ),
      // ...existing code...
body: BlocBuilder<HealthCubit,HealthState>(
  builder: (context, state) {
    if (state is HealthLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: const Color.fromARGB(255, 85, 12, 12),
        ),
      );
    } else if (state is HealthError) {
      return Center(child: Text('Error loading news data'));
    } else if (state is HealthSuccess &&
       HealthCubit.get(context).dataforhealth != null &&
       HealthCubit.get(context).dataforhealth!.articles != null) {
      return ListView.builder(
        itemCount: HealthCubit.get(context).dataforhealth!.articles!.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(12),
            child: Container(
              alignment: Alignment.center,
              height: 450,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: const Color.fromARGB(255, 136, 126, 126),
                  width: 1,
                  style: BorderStyle.values[1],
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Image.network(
                             HealthCubit.get(
                                context,
                              ).dataforhealth!.articles![index].urlToImage!,
                              fit: BoxFit.fill,
                              height: 280,
                            ),
                            SizedBox(height: 10),
                            Text(
                             HealthCubit.get(
                                context,
                              ).dataforhealth!.articles![index].title!,
                            ),
                            Text(
                             HealthCubit.get(
                                context,
                              ).dataforhealth!.articles![index].description!,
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
