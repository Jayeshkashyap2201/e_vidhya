import 'package:e_vidhya/cubit/working.dart';
import 'package:e_vidhya/screens/authentication_screen.dart';
import 'package:e_vidhya/screens/base_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  await Supabase.initialize(
    url: 'https://cckeslxscixiqibingug.supabase.co',
    anonKey: 'sb_publishable_443qgJzSY5rJDbpF3oe1Lg_FeRzekya',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CubitWorking>(
          create: (context) => CubitWorking()
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Eduaction App",
        theme: ThemeData(
            primarySwatch: Colors.blue,
            fontFamily: "Poppins",
            textTheme: const TextTheme(
              titleLarge: TextStyle(
                fontSize: 30,
                color: Colors.blue,
                fontWeight: FontWeight.w500,
              ),
              bodyLarge: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
              titleMedium: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              displayMedium: TextStyle(
                fontSize: 18,
                color: Colors.black,
                fontWeight: FontWeight.w700,
              ),
            ),
        ),
        home: const AuthenticationScreen(),
      ),
    );
  }
}