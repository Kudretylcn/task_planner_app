import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/note.dart';
import '../cubit/note_cubit.dart';

class HomePage extends StatelessWidget {

  HomePage({super.key});

  final TextEditingController controller =
  TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(

        elevation: 0,
        backgroundColor: Colors.deepPurple,

        title: const Text(
          "Görev Planlayıcı",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(

        backgroundColor: Colors.deepPurple,

        onPressed: () {

          if(controller.text.isNotEmpty){

            context.read<NoteCubit>()
                .addNote(controller.text);

            controller.clear();
          }
        },

        child: const Icon(Icons.add),
      ),

      body: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            TextField(

              controller: controller,

              decoration: InputDecoration(

                hintText: "Yeni görev ekle",

                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(

              child: BlocBuilder<NoteCubit, List<Note>>(

                builder: (context, notes) {

                  if(notes.isEmpty){

                    return const Center(
                      child: Text(
                        "Henüz görev yok",
                      ),
                    );
                  }

                  return ListView.builder(

                    itemCount: notes.length,

                    itemBuilder: (context, index) {

                      final note = notes[index];

                      return Container(

                        margin: const EdgeInsets.only(bottom: 12),

                        decoration: BoxDecoration(

                          color: note.isDone
    ? Colors.green.shade100
    : Colors.white,

                          borderRadius:
                          BorderRadius.circular(18),

                          boxShadow: [

                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 5,
                              offset: Offset(0, 2),
                            )

                          ],
                        ),

                        child: ListTile(

                          leading: Checkbox(

                            value: note.isDone,

                            activeColor: Colors.deepPurple,

                            onChanged: (_) {

                              context
                                  .read<NoteCubit>()
                                  .toggleDone(index);
                            },
                          ),

                          title: Text(

                            note.title,

                            style: TextStyle(

                              decoration: note.isDone
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,

                              fontSize: 16,
                              color: note.isDone
    ? Colors.green
    : Colors.black,
                            ),
                          ),

                          trailing: IconButton(

                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),

                            onPressed: () {

                              context
                                  .read<NoteCubit>()
                                  .deleteNote(index);
                            },
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}