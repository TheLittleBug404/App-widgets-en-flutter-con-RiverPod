import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:widgets_app/config/theme/menu/menu_item.dart';
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListView.builder(
      physics: BouncingScrollPhysics(),
      itemCount: appMenuItem.length,
      itemBuilder: (context, index) {
        final menuItem = appMenuItem[index];
        return ListTile(
          leading: Icon(menuItem.icon,color: colors.primary),
          trailing: Icon(Icons.arrow_forward_ios_outlined, color: colors.primary,),
          title: Text(menuItem.title),
          subtitle: Text(menuItem.subTitle),
          onTap: (){
            // Navigator.of(context).push(
            //   MaterialPageRoute(
            //     builder: (context) => ButtonsScreen()
            //   ),
            // );
            context.push(menuItem.link);
          },
        );
      },
    );
  }
} 