import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Api_Dio',
      debugShowCheckedModeBanner: false,
      home: UserPage(),
    );
  }
}

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  List Posts = [];

  @override
  void initState() {
    super.initState();
    ApiService().fetchUser();
  }

  class ApiService{
    final Dio _dio = Dio();
    final String baseUrl = "https://fakestoreapi.com/products";

    Future<List<dynamic>> fetchPosts() async{
      try{
        final response = await _dio().get(baseUrl);
        if (response.statusCode == 200){
          List data = response.data;
          return data.map((json) => Posts.fromJson(json)).toList();
        }else{
              throw Exception("Failed to load Posts");
        }
      }catch (e){
        rethrow;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade700,
        title: Title(color: Colors.white, child: Text('Products')),
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10,childAspectRatio: 1),
        itemCount: Posts.length,
         itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: Image.network(Posts["image"],fit: BoxFit.cover,))
              ],
            ),
          );
      },),
    );
  }
}
