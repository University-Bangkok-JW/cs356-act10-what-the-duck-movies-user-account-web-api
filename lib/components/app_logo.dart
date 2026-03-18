import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO 1 : Remove the below line to render the app logo.

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          Icons.movie_creation,
          color: Colors.orange,
          size: 90,
            shadows: [
              Shadow(color: Colors.black, offset: Offset(1, 1), blurRadius: 0)
            ]
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 9,),
            Text(
              "What the duck",
              style: TextTheme.of(context).titleSmall?.copyWith(
                height: 0.5,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                  shadows: [
                    Shadow(color: Colors.black, offset: Offset(1, 1), blurRadius: 0)
                  ]
              ),
            ),
            Text(
              "Movies?",
              style: TextTheme.of(context).headlineLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.orange,
                fontSize: 40,
                shadows: [
                  Shadow(color: Colors.black, offset: Offset(1, 1), blurRadius: 0)
                ]
              ),
            ),
          ],
        ),
      ],
    );
  }
}
