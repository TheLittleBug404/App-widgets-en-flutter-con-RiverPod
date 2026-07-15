import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SnackBaarScreen extends StatelessWidget {
  static String name = 'snackbaar_screen';
  const SnackBaarScreen({super.key});
  void showCustomSnackbar(BuildContext context) {
    ScaffoldMessenger.of(context).clearSnackBars();
    final snackbar = SnackBar(
      content: const Text('Hola Mundo'),
      //action: SnackBarAction(label: 'Ok', onPressed: (){}),
      duration: const Duration(seconds: 2),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackbar);
  }

  void openDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return (AlertDialog(
          title: const Text('¿Estas seguro?'),
          content: const Text(
            'Pariatur incididunt labore voluptate voluptate excepteur consequat aliqua adipisicing velit aliquip irure fugiat ullamco. Sit elit commodo pariatur proident ut proident est anim elit id pariatur voluptate aliquip. Voluptate ex ullamco id veniam anim exercitation ad dolor excepteur do esse amet exercitation irure. Irure ipsum veniam anim ad velit proident. Dolore cupidatat sit sint enim velit ullamco aute adipisicing officia tempor anim ad voluptate sint. Ipsum fugiat commodo adipisicing deserunt duis aute excepteur. Exercitation amet nulla cupidatat amet dolor magna.',
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => context.pop(),
              child: const Text('Aceptar'),
            ),
          ],
        ));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Snackbars Dialogs')),
      floatingActionButton: FloatingActionButton.extended(
        label: const Text('Mostrar Snackbar'),
        icon: Icon(Icons.remove_red_eye_outlined),
        onPressed: () => showCustomSnackbar(context),
      ),
      body: Center(
        child: Column(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.tonal(
              onPressed: () {
                showAboutDialog(
                  context: context,
                  children: [
                    const Text(
                      'Laboris exercitation tempor ex dolor irure qui do occaecat consectetur. Esse quis est cupidatat ea commodo ut culpa. Ut cillum enim non proident. Cupidatat nulla sit sunt labore magna eu eiusmod do. Nulla in qui non labore qui amet aliqua sunt Lorem nisi laboris occaecat aliquip.',
                    ),
                  ],
                );
              },
              child: const Text('Licencias usadas'),
            ),
            FilledButton.tonal(
              onPressed: () => openDialog(context),
              child: const Text('Mostrar Dialog'),
            ),
          ],
        ),
      ),
    );
  }
}
