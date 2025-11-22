import 'dart:convert';
import 'package:http/http.dart'as http;
import 'package:news_app/apicall/news_data_app.dart';

class Newsrequestcategory {
Map <String,String> headers={"accept":"application/json"};
Map<String,dynamic> decode={};
Future <NewsAppData?> getdataofnews(String api) async{
 var response =await http.get(Uri.parse("https://newsapi.org/v2/everything?q=$api&apiKey=3888eb92b3da41509e92516add6593fc&http://192.168.192.168.1.9:3000/api/newsdata"),
 headers: headers,
 );
if(response.statusCode==200){
decode=json.decode(response.body);
NewsAppData newsAppData=NewsAppData.fromJson(decode);
return newsAppData;
}else {
 return null;
}

}

}