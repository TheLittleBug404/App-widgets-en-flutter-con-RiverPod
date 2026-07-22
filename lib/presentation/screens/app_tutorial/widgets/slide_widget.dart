import 'package:flutter/material.dart';

class SlideWidget extends StatelessWidget {
  final String title;
  final String caption;
  final String image;
  const SlideWidget({
    super.key,
    required this.title,
    required this.caption,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsGeometry.all(12),
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 20,
            children: [
              Expanded(
                flex: 2,
                child: Text(
                  title,
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight(20)),
                ),
              ),
              Expanded(flex: 5, child: Image.asset(image, fit: BoxFit.contain)),
              Expanded(flex: 3, child: Text(caption)),
            ],
          ),
        ),
      ),
    );
  }
}
