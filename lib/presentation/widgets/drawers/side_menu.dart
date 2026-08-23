import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:widgets_app/config/theme/menu/menu_item.dart';
import 'package:widgets_app/presentation/providers/side_menu_provider.dart';

class SideMenu extends ConsumerWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  const SideMenu({
    super.key,
    required this.scaffoldKey,
  });
  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final int navDrawerIndex = ref.watch(selectedSideMenuProvider);
    final hasNotch = MediaQuery.of(
      context,
    ).viewPadding; //view padding nos indica cuanto es el padding que se tiene en el top
    return NavigationDrawer(
      selectedIndex: navDrawerIndex,
      //aca se hace la navegacion a otras pantallas
      onDestinationSelected: (value) {
        ref.read(selectedSideMenuProvider.notifier).update((state) => value);
        final menuItem = appMenuItem[value];
        context.push(menuItem.link);
        scaffoldKey.currentState?.closeDrawer();
      },
      children: [
        Padding(
          padding: EdgeInsetsGeometry.fromLTRB(28, hasNotch.top, 16, 10),
          child: Text('Menu'),
        ),
        ...appMenuItem
            .sublist(0, 3)
            .map(
              (item) => NavigationDrawerDestination(
                icon: Icon(item.icon),
                label: Column(
                  spacing: 5,
                  //mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: TextStyle(fontSize: 15)),
                    SizedBox(
                      width: 150,
                      child: Text(
                        item.subTitle,
                        style: TextStyle(fontSize: 10),
                        maxLines: 3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        const Padding(
          padding: EdgeInsetsGeometry.fromLTRB(28, 16, 28, 10),
          child: Divider(),
        ),
        ...appMenuItem
            .sublist(3)
            .map(
              (item) => NavigationDrawerDestination(
                icon: Icon(item.icon),
                label: Column(
                  spacing: 5,
                  //mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: TextStyle(fontSize: 15)),
                    SizedBox(
                      width: 150,
                      child: Text(
                        item.subTitle,
                        style: TextStyle(fontSize: 10),
                        maxLines: 3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}