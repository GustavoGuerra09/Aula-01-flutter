import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      home: const MyHomePage(title: 'Ola app do gugu', idade:20 ),
    );
  }
}

class MyHomePage extends StatefulWidget {

  final String title; // atributo da classe MyHomePage
  final int idade;// atributo da classe MyHomePage

  const MyHomePage({super.key, required this.title,required this.idade }); //construtor da clsse MyHomePage

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 10;

  void _incrementCounter() {
    setState(() {

      _counter++;
    });
  }

  void _decrementCounter () {
    setState(() {
      _counter--;
    }

    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.idade.toString() + " " + widget.title), 
          
      ),

      body: Center( 
 
        child: Column(   

          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end, //deixa o botao no canto inferior direito
        children: [
        FloatingActionButton(
        onPressed: _incrementCounter, 
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
      FloatingActionButton(
        onPressed: _decrementCounter, 
        
        tooltip: 'Decrement',
        backgroundColor: Colors.red,
        child: const Icon(
          Icons.remove,
          ),
      ),
      ],)
    );
  }
}
