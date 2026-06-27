import 'package:flutter/material.dart';
import 'package:widgets_app/presentation/screens/buttons/widgets/custom_button.dart';
class ButtonsView extends StatelessWidget {
  const ButtonsView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsetsGeometry.symmetric(horizontal: 20,vertical: 10),
        child: Wrap(
          spacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(onPressed: (){}, child: const Text('Elevated Button')),
            const ElevatedButton(onPressed: null, child: Text('Elevated Disabled')),
            ElevatedButton.icon(
              onPressed: (){}, 
              icon: Icon(Icons.access_alarm_rounded),
              label: const Text('Elevated Icon'),
            ),
            FilledButton(onPressed: (){}, child: const Text('Filled')),
            FilledButton.icon(
              onPressed: (){}, 
              icon: const Icon(Icons.star),
              label: const Text('Filled Icon')
            ),
            OutlinedButton(onPressed: (){}, child: const Text('OutLine')),
            OutlinedButton.icon(
              onPressed: (){}, 
              label: const Text('OutLine Icon'),
              icon: Icon(Icons.sports_soccer),
            ),
            TextButton(onPressed: (){}, child: const Text('Text Button')),
            TextButton.icon(
              onPressed: (){}, 
              icon: Icon(Icons.games_outlined),
              label: const Text('Text Button'),
            ),
            CustomButton(),
            IconButton(onPressed: (){}, icon: Icon(Icons.app_registration)),
            IconButton(
              onPressed: (){}, 
              icon: Icon(Icons.app_registration),
              style: ButtonStyle(
                backgroundColor: WidgetStateColor.fromMap(<WidgetStatesConstraint,Color>{
                  WidgetState.disabled : theme.error,
                  WidgetState.hovered: theme.primary,
                  WidgetState.any : theme.inversePrimary
                }),
                iconColor: WidgetStateColor.fromMap(<WidgetStatesConstraint,Color>{
                  WidgetState.any : theme.onPrimaryContainer
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
} //te quedaste en el video 11 de la seccion 9