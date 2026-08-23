import 'package:flutter/material.dart';
import 'package:widgets_app/presentation/screens/home/home_view.dart';
import 'package:widgets_app/presentation/widgets/drawers/side_menu.dart';
class HomeScreen extends StatelessWidget {
  static String name = 'home_screen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //como estamos dentro de un statelessWidget podemos colocar valores aca por que no se va volver a reconstruir
    final scaffoldKey = GlobalKey<ScaffoldState>();
    //tiene la referencia al estado actual del scaffold si tiene drawer, body etc
    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(
        title: const Text('Widgets + flutter'),
        centerTitle: false,
      ),
      body: HomeView(),
      drawer: SideMenu(
        scaffoldKey: scaffoldKey,
      )
    );
  }
}