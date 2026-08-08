import 'package:flutter/material.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  double turns = 0;
  int counter = 0;

  double angle = 0;

  List<String> azkar = ['سبحان الله', 'الحمد لله', 'الله أكبر'];

  int currentZekr = 0;

  void onSebhaTap() {
    setState(() {
      angle += 10;
      turns += 10 / 360;

      counter++;

      if (counter == 33) {
        counter = 0;

        currentZekr++;

        if (currentZekr == azkar.length) {
          currentZekr = 0;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/sebha_background.png'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withAlpha(170),
            BlendMode.darken,
          ),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 16.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(
                    'assets/images/top_bar_logo.png',
                    width: 100,
                    height: 200,
                  ),
                  const SizedBox(),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),
                ],
              ),
            ),
            Center(
              child: Image.asset(
                'assets/images/sebha_header.png',
                width: 100,
                height: 50,
              ),
            ),
            //const SizedBox(height: 20),
            //Expanded(
            // child:
            Center(
              child: GestureDetector(
                onTap: onSebhaTap,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedRotation(
                      turns: turns,
                      duration: const Duration(milliseconds: 200),
                      child: Image.asset(
                        'assets/images/SebhaBody_1.png',
                        width: 280,
                      ),
                    ),

                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          azkar[currentZekr],
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),
                        Text(
                          '$counter',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // ),
          ],
        ),
      ),
    );
  }
}
