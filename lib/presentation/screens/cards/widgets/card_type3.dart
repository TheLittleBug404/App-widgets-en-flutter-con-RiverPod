import 'package:flutter/material.dart';
class CardType3 extends StatelessWidget {
  final String label;
  final double elevation;
  const CardType3({
    super.key,
    required this.label,
    required this.elevation,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: colors.surfaceContainerHighest,
      elevation: elevation,
      child: Padding(
        padding: const EdgeInsetsGeometry.fromLTRB(10, 5, 10, 10),
        child:  Column(
          children: [
            Align(
              alignment: AlignmentGeometry.topRight,
              child: IconButton(
                onPressed: (){},
                icon: Icon(Icons.more_vert_outlined),
              ),
            ),
            Align(
              alignment: AlignmentGeometry.bottomLeft,
              child: Text('$label - fill'),
            )
          ],
        ),
      ),
    );
  }
}