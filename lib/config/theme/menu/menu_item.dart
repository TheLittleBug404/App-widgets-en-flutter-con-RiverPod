//aca añadiremos las opciones del menu que nosostros crearemos
import 'package:flutter/material.dart';

class MenuItem {
  final String title;
  final String subTitle;
  final String link;
  final IconData icon;

  const MenuItem({
    required this.title,
    required this.subTitle,
    required this.link,
    required this.icon,
  });
}

const appMenuItem = <MenuItem>[
  MenuItem(
    title: 'Botones',
    subTitle: 'Varios botones en flutter',
    link: '/buttons',
    icon: Icons.smart_button_outlined,
  ),
  MenuItem(
    title: 'Tarjetas',
    subTitle: 'Un conector estilizado',
    link: '/cards',
    icon: Icons.credit_card,
  ),
  MenuItem(
    title: 'ProgressIndicators',
    subTitle: 'Generales y controlados',
    link: '/progress',
    icon: Icons.refresh_sharp,
  ),
  MenuItem(
    title: 'Snackbars y Dialog',
    subTitle: 'Indicadores en pantalla',
    link: '/snackbars',
    icon: Icons.info_outline,
  ),
  MenuItem(
    title: 'Animated Container',
    subTitle: 'StateFull Widget animado',
    link: '/animated',
    icon: Icons.check_box_outline_blank,
  ),
  MenuItem(
    title: 'UI Controls',
    subTitle: 'Una serie de controllers de flutter',
    link: '/ui-controls',
    icon: Icons.gamepad,
  ),
  MenuItem(
    title: 'Tutorial de la aplicación ',
    subTitle: 'Te mostramos paso a paso como funciona esta aplicación',
    link: '/tutorial',
    icon: Icons.library_books_outlined,
  ),
];
