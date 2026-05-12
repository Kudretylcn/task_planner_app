import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/notes/data/repositories/note_repository_impl.dart';
import 'features/notes/presentation/cubit/note_cubit.dart';
import 'features/notes/presentation/pages/home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  MyApp({super.key});

  final repository = NoteRepositoryImpl();

  @override
  Widget build(BuildContext context) {

    return BlocProvider(

      create: (_) => NoteCubit(repository),

      child: MaterialApp(

        debugShowCheckedModeBanner: false,

        home: HomePage(),
      ),
    );
  }
}