import 'package:bloc_state_management/bloc/counter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(

       providers: [
         BlocProvider(create: (context)=>CounterBloc())
       ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(

          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const MyHomePage(title: 'Flutter Demo Home Page'),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // int _counter = 0;

  // void _incrementCounter() {
  //   setState(() {
  //     _counter++;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: BlocBuilder<CounterBloc,CounterState>(
          builder: (context,state) {
            final value=(state as CounterValue).value;
            bool? isUpperLoading=(state).isUpperLoading;
            bool? isDownLoading=(state).isDownLoading;
            return Column(
              spacing: 20,
              mainAxisAlignment: .center,
              children: [
                if(isUpperLoading==true)...[
                  CircularProgressIndicator()
                ],
                const Text('You have pushed the button this many times:'),
                Text(
                  '$value',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                if(isDownLoading==true)...[
                  CircularProgressIndicator()
                ],
              ],
            );
          }
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 20,
        children: [
          BlocBuilder<CounterBloc,CounterState>(
            builder: (context,state) {
              final isLoading =(state as CounterValue).isUpperLoading;
              return FloatingActionButton(
                onPressed:()=> context.read<CounterBloc>().add(UpperLoaderPressed()),
                tooltip: 'Loading',
                child: Icon(
                  isLoading==true?Icons.stop:  Icons.refresh),
              );
            }
          ),
          FloatingActionButton(
            onPressed:()=> context.read<CounterBloc>().add(IncrementPressed()),
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
          FloatingActionButton(
            onPressed:()=> context.read<CounterBloc>().add(DecrementPressed()),
            tooltip: 'Decrement',
            child: const Icon(Icons.remove),
          ),
          BlocBuilder<CounterBloc,CounterState>(
              builder: (context,state) {
                final isLoading =(state as CounterValue).isDownLoading;
                return FloatingActionButton(
                  onPressed:()=> context.read<CounterBloc>().add(ResetPress()),
                  tooltip: 'Loading',
                  child: Icon(
                      Icons.refresh),
                );
              }
          ),
        ],
      ),
    );
  }
}
