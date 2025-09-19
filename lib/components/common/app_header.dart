import 'package:flutter/material.dart';

// AppBar के लिए एक reusable विजेट
// इसे PreferredSizeWidget के रूप में implement किया गया है ताकि इसे Scaffold के appBar में इस्तेमाल किया जा सके
class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF00B4A6), // Teal theme
      elevation: 0,
      automaticallyImplyLeading: false, // Back button हटाता है
      title: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Circular logo
          Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(17.5),
              child: Image.asset(
                'assets/images/AYUR-SUTRA-LOGO.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  // अगर इमेज नहीं मिलती है तो यह Icon दिखाएगा
                  return const Icon(
                    Icons.spa,
                    color: Color(0xFF00B4A6),
                    size: 20,
                  );
                },
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'AYUR-SUTRA',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
      centerTitle: false,
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none, color: Colors.white),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.person_outline, color: Colors.white),
          onPressed: () {
            Navigator.pushNamed(context, '/doctor-profile');
          },
        ),
      ],
    );
  }

  // AppBar की डिफ़ॉल्ट ऊंचाई सेट करने के लिए यह ज़रूरी है
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}