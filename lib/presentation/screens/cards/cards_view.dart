import 'package:flutter/material.dart';
import 'package:widgets_app/presentation/screens/cards/widgets/card_type1.dart';
import 'package:widgets_app/presentation/screens/cards/widgets/card_type2.dart';
import 'package:widgets_app/presentation/screens/cards/widgets/card_type3.dart';
import 'package:widgets_app/presentation/screens/cards/widgets/card_type4.dart';

class CardsView extends StatelessWidget {
  final List<Map<String, dynamic>> cards;
  const CardsView({super.key, required this.cards});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ...cards.map(
            (card) =>
                CardType1(label: card['label'], elevation: card['elevation']),
          ),
          ...cards.map(
            (card) =>
                CardType2(label: card['label'], elevation: card['elevation']),
          ),
          ...cards.map(
            (card) =>
                CardType3(label: card['label'], elevation: card['elevation']),
          ),
          ...cards.map(
            (card) =>
                CardType4(label: card['label'], elevation: card['elevation']),
          ),
          SizedBox(height: 50,)
        ],
      ),
    );
  }
}
