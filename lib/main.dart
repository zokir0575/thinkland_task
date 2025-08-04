import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/card_customization/presentation/bloc/card_customization_bloc.dart';
import 'features/card_customization/presentation/pages/card_customization_page.dart';
import 'injection_container.dart';

void main() {
  // Initialize dependency injection
  final injectionContainer = InjectionContainer();
  injectionContainer.init();
  
  runApp(MyApp(injectionContainer: injectionContainer));
}

class MyApp extends StatelessWidget {
  final InjectionContainer injectionContainer;
  
  const MyApp({super.key, required this.injectionContainer});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Card Customization App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (context) => injectionContainer.createCardCustomizationBloc(),
        child: const CardCustomizationPage(),
      ),
    );
  }
}
