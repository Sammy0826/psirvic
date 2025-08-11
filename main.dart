import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedIndex = 0;

  // Function to handle item selection
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _customNavItem(Icons.home, 'HOME', Colors.red, 0),
          _customNavItem(Icons.info, 'ABOUT US', Colors.green, 1),
          _customNavItem(Icons.shopping_bag, 'PRODUCTS', Colors.blue, 2),
          _customNavItem(Icons.payment, 'PAYMENT', Colors.orange, 3),
          _customNavItem(Icons.photo_album, 'GALLERY', Colors.indigo, 4),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(
          children: [
            // Top logo row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: const [
                    Icon(Icons.public, color: Colors.purple, size: 28),
                    SizedBox(width: 8),
                    Text(
                      'DCT\nYour path to Success',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Poppins', // Use Poppins font for DCT
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.pink,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'Views: 1100',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Avatar: Updated to use the provided URL image
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                'https://64.media.tumblr.com/858bb702c57492b7c09cf36c53e819b1/e5e1f8c27bcbcaab-99/s1280x1920/e4e0c97690b73bb20efa2a50433d5e13aad2b16a.png',
              ),
            ),
            const SizedBox(height: 12),

            // Name and position with the custom font
            const Text(
              'Toji Fushiguro',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
                fontFamily: 'DancingScript', // Use DancingScript for name
              ),
            ),
            const Text(
              'Founder at DCT',
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 20),

            // Contact icons with added gap
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                IconBox(icon: Icons.phone, color: Colors.red),
                SizedBox(width: 16), // Added space between icons
                IconBox(icon: Icons.chat, color: Colors.green),
                SizedBox(width: 16), // Added space between icons
                IconBox(icon: Icons.location_on, color: Colors.blue),
                SizedBox(width: 16), // Added space between icons
                IconBox(icon: Icons.email, color: Colors.orange),
              ],
            ),
            const SizedBox(height: 12),

            // Social icons (LinkedIn, Twitter)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.link, size: 28, color: Colors.black),
                SizedBox(width: 16),
                Icon(Icons.alternate_email, size: 28, color: Colors.black),
              ],
            ),
            const SizedBox(height: 20),

            // Buttons (Add to Contact, Share) - Box-shaped buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // "Add to Contact" Button
                Expanded(
                  child: Container(
                    height: 50, // Make it the same height as the TextField
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.person_add, color: Colors.pink),
                      label: const Text(
                        'ADD TO CONTACT',
                        style: TextStyle(color: Colors.black),
                      ),
                      style: OutlinedButton.styleFrom(
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                        side: const BorderSide(color: Colors.grey),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                // "Share" Button
                Expanded(
                  child: Container(
                    height: 50, // Make it the same height as the TextField
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.share, color: Colors.pink),
                      label: const Text(
                        'SHARE',
                        style: TextStyle(color: Colors.black),
                      ),
                      style: OutlinedButton.styleFrom(
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                        side: const BorderSide(color: Colors.grey),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Mobile number input + share button - Box-shaped button
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Enter mobile number',
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.zero, // Box shape (no rounded corners)
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    shape: const RoundedRectangleBorder(
                      // Box shape (no rounded corners)
                      borderRadius: BorderRadius.zero,
                    ),
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.chat, color: Colors.white),
                  label: const Text(
                    'Share on Whatsapp',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Address and email
            Row(
              children: const [
                Icon(Icons.location_on, color: Colors.black87),
                SizedBox(width: 6),
                Text('Capas, Tarlac', style: TextStyle(color: Colors.black87)),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: const [
                Icon(Icons.email, color: Colors.black87),
                SizedBox(width: 6),
                Text('dct@gmail.com', style: TextStyle(color: Colors.black87)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Custom navigation item without space and rounded edges
  Widget _customNavItem(IconData icon, String label, Color color, int index) {
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Container(
        height: 60, // Make it taller if you need a consistent height
        width:
            MediaQuery.of(context).size.width / 5, // Equal width for each item
        decoration: BoxDecoration(
          color: _selectedIndex == index ? color.withOpacity(0.8) : color,
          borderRadius: BorderRadius.zero, // No rounded edges
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(color: Colors.white, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class IconBox extends StatelessWidget {
  final IconData icon;
  final Color color;
  const IconBox({super.key, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.zero, // No rounded corners
      ),
      child: Icon(icon, color: Colors.white, size: 28),
    );
  }
}
