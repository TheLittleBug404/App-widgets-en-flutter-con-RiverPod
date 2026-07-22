import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:widgets_app/data/data/slide.dart';
import 'package:widgets_app/presentation/screens/app_tutorial/widgets/slide_widget.dart';

class AppTutorialScreen extends StatefulWidget {
  static String name = 'tutorial_screen';
  const AppTutorialScreen({super.key});

  @override
  State<AppTutorialScreen> createState() => _AppTutorialScreenState();
}

class _AppTutorialScreenState extends State<AppTutorialScreen> {
  late final PageController pageViewController = PageController();
  bool endReached = false;
  @override
  void initState() {
    super.initState();
    pageViewController.addListener(() {
      final page = pageViewController.page ?? 0;
      if (!endReached && page >= slides.length - 1.5) {
        log("El page view controller ${pageViewController.page}");
        setState(() {
          if (page == 2) {
            endReached = false;
          } else {
            endReached = true;
          }
        });
      }
    });
  }

  //cada vez que usemos un controlador o un listener entonces es una buena practica colocar el dispose
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: pageViewController,
            onPageChanged: (value) {
              log("Value $value");
              setState(() {
                if (value != 2) {
                  endReached = false;
                } else {
                  endReached = true;
                }
              });
            },
            physics: const BouncingScrollPhysics(),
            children: slides
                .map(
                  (slideData) => SlideWidget(
                    title: slideData.title,
                    caption: slideData.caption,
                    image: slideData.imageUrl,
                  ),
                )
                .toList(),
          ),
          Positioned(
            top: 30,
            right: 20,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, animation) {
                final offsetAnimation = Tween<Offset>(
                  begin: const Offset(0.3, 0),
                  end: Offset.zero,
                ).animate(animation);

                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: offsetAnimation,
                    child: child,
                  ),
                );
              },
              child: endReached
                  ? FilledButton(
                      key: const ValueKey('button'),
                      onPressed: () => context.pop(),
                      child: const Text('Comenzar'),
                    )
                  : const SizedBox(key: ValueKey('empty')),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.small(
        onPressed: () {
          context.pop();
        },
        child: Icon(Icons.exit_to_app),
      ),
    );
  }
}
