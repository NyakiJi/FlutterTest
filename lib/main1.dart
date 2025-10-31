import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}
class MyApp extends StatelessWidget{
    const MyApp({super.key});
     @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:"MiaoJi",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 78, 63, 104))
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }

}
class MyHomePage extends StatefulWidget{
  const MyHomePage({super.key, required this.title});
  final String title;
  
  @override
  State<StatefulWidget> createState() =>  _MyHomePageState();
  
}

class PaddedText extends StatelessWidget{
  const PaddedText({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0.8),
      child: const Text("hello,喵吉！"),
    );
  }
  
}

class _MyHomePageState extends  State<MyHomePage>{
  int count = 0;
  void countAdd(){
    setState((){
        count++;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        ),
      body: Center(
        child:Column(
           mainAxisAlignment: MainAxisAlignment.center,
           children:<Widget>[
              const PaddedText(),
               const Text('You have pushed the button this many times:'),
               Text(
                '$count',
                 style: Theme.of(context).textTheme.headlineMedium,
                )
           ],
        ),
      ),
      floatingActionButton:FloatingActionButton(
        onPressed:countAdd,
        child: const Icon(Icons.add),
      )
    );
  }
  
  
}