
import 'package:flutter/material.dart';
import 'package:calma/Calma/two_screen.dart';

class OneScreen extends StatelessWidget {
  const OneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF0F1E8),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 30,
            ),
            child: Column(
              children: [
                const SizedBox(height: 25),

                const Text(
                  'WELCOME TO OUR PLACE',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    letterSpacing: 3,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff414936),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Choose your mood',
                  style: TextStyle(
                    fontSize: 28,
                    fontFamily: 'Georgia',
                    color: Color(0xff414936),
                  ),
                ),

                const SizedBox(height: 40),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: MenuCard(
                        image: 'assets/calma/img_22.png',
                        title: 'CALMA Z',
                        subtitle: 'Good Mood',
                        cardColor: const Color(0xffE4E7DA),
                        innerColor: const Color(0xffF0F1E8),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const TwoScreen(),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: MenuCard(
                        image: 'assets/calma/chicken.png',
                        title: 'Dagag Z',
                        subtitle: 'Good Food',
                        cardColor: const Color(0xffD8C6B0),
                        innerColor: const Color(0xffEFE4D7),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const TwoScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                const Text(
                  'MADE TO BE ENJOYED',
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 3,
                    color: Color(0xff737B65),
                  ),
                ),

                const SizedBox(height: 12),

                const Icon(
                  Icons.favorite_border,
                  color: Color(0xff737B65),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color cardColor;
  final Color innerColor;

  const MenuCard({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.cardColor,
    required this.innerColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: const Color(0xffD0D5C4),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 130,
              width: double.infinity,
              decoration: BoxDecoration(
                color: innerColor,
                borderRadius: BorderRadius.circular(18),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  image,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 15),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 17,
                letterSpacing: 1,
                fontWeight: FontWeight.w600,
                color: Color(0xff414936),
              ),
            ),

            const SizedBox(height: 6),

            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                fontStyle: FontStyle.italic,
                color: Color(0xff737B65),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'VIEW MENU',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 1.5,
                fontWeight: FontWeight.w600,
                color: Color(0xff414936),
              ),
            ),

            const SizedBox(height: 5),

            const Icon(
              Icons.arrow_outward,
              size: 15,
              color: Color(0xff414936),
            ),
          ],
        ),
      ),
    );
  }
}
