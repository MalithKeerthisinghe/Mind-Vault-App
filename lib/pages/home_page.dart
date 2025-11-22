import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';

import '../components/item_card.dart';
import '../models/item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  List<Item> items = [
    Item(
      id: '1',
      name: 'House Key',
      imagePath: 'path/to/image1.jpg', // Replace with real file path
      note: 'Front door key',
      category: 'Key',
      dateAdded: DateTime.now(),
    ),
    Item(
      id: '2',
      name: 'Wallet',
      imagePath: 'path/to/image2.jpg',
      note: 'Leather wallet',
      category: 'Wallets',
      dateAdded: DateTime.now(),
    ),
    // Add more sample items as needed
  ];

  String selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Color(0xFF2E3034),

      endDrawer: SizedBox(
        width: MediaQuery.of(context).size.width * 0.75,
        child: Drawer(
          backgroundColor: const Color(0xFF35363A),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔹 Drawer Header with App Logo
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 30),

                  child: Column(
                    children: [
                      // 👇 Replace with your app logo asset
                      CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.white,
                        child: ClipOval(
                          child: Image.asset(
                            'lib/images/logo2.png',
                            fit: BoxFit.cover,
                            width: 100,
                            height: 200,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'MIND VAULT',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 🔹 Options
                _buildDrawerOption(
                  icon: Icons.lock_outline,
                  label: 'Change Password',
                  onTap: () {
                    Navigator.pushNamed(context, '/passwordChange');
                  },
                ),

                _buildDrawerOption(
                  icon: Icons.category_outlined,
                  label: 'Change Category Name',
                  onTap: () {
                    Navigator.pushNamed(context, '/changeCategoryName');
                  },
                ),

                const Spacer(),

                // 🔹 Version info
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Center(
                    child: Text(
                      'App Version 1.0.0',
                      style: TextStyle(color: Colors.grey.shade400),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: AppBar(
          backgroundColor: const Color(0xFF2E3034),
          centerTitle: false,
          elevation: 0,
          title: Padding(
            padding: const EdgeInsets.only(left: 0.0, top: 5.0),
            child: RichText(
              text: const TextSpan(
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
                children: [
                  TextSpan(
                    text: 'MIND ',
                    style: TextStyle(color: Color(0xFF0BA2F4)),
                  ),
                  TextSpan(
                    text: 'VAULT',
                    style: TextStyle(color: Color.fromARGB(255, 188, 120, 24)),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0, top: 5.0),
              child: IconButton(
                icon: const Icon(
                  Icons.settings,
                  color: Color(0xFF0BA2F4), // same blue as "MIND"
                  size: 30,
                ),
                onPressed: () {
                  _scaffoldKey.currentState?.openEndDrawer();
                },
              ),
            ),
          ],
        ),
      ),

      body: GestureDetector(
        behavior:
            HitTestBehavior.translucent, // lets taps go through empty space
        onTap: () {
          FocusScope.of(context).unfocus(); // removes focus from TextField
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Search Bar
              SizedBox(
                height: 52,
                child: TextField(
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    hintText: 'Find Your Stuff...',
                    hintStyle: const TextStyle(color: Colors.white),
                    filled: true,
                    fillColor: const Color(0xFF35363A),
                    prefixIcon: const Icon(Icons.search, color: Colors.white),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF0BA2F4),
                        width: 1.5,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 0,
                      horizontal: 10,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // horizontal scrollable category buttons
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildCategoryButton('All'),
                    _buildCategoryButton('Key'),
                    _buildCategoryButton('Documents'),
                    _buildCategoryButton('Tools'),
                    _buildCategoryButton('Electronics'),
                    _buildCategoryButton('Wallets'),
                    _buildCategoryButton('Cards'),
                  ],
                ),
              ),

              // item list
              const SizedBox(height: 20),

              // 🔹 Item List
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return ItemCard(
                      item: item,
                      onTap: () {
                        // Handle item tap, e.g., navigate to detail page
                        print('Tapped on ${item.name}');
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      // FAB with adding item and adding category
      floatingActionButton: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E467D), Color(0xFF3A7BD5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          shape: BoxShape.circle,
        ),
        child: SpeedDial(
          icon: Icons.add,
          activeIcon: Icons.close,
          backgroundColor:
              Colors.transparent, // Make transparent to show gradient
          foregroundColor: Colors.white,
          overlayColor: Colors.black,
          overlayOpacity: 0.4,
          elevation: 8,

          curve: Curves.easeInOutCubic,
          animationDuration: const Duration(milliseconds: 300),
          switchLabelPosition: false,
          renderOverlay: true,
          spacing: 10,
          spaceBetweenChildren: 12,

          children: [
            SpeedDialChild(
              child: Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1E467D), Color(0xFF3A7BD5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add_box_rounded, color: Colors.white),
              ),
              backgroundColor: Colors.transparent,
              label: 'Item',
              labelStyle: const TextStyle(fontSize: 14, color: Colors.black),
              onTap: () async {
                final newItem = await Navigator.pushNamed(context, '/addItem');
                if (newItem != null) {
                  print("New item added: $newItem");
                }
              },
            ),
            SpeedDialChild(
              child: Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1E467D), Color(0xFF3A7BD5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.category_rounded, color: Colors.white),
              ),
              backgroundColor: Colors.transparent,
              label: 'Category',
              labelStyle: const TextStyle(fontSize: 14, color: Colors.black),
              onTap: () {
                Navigator.pushNamed(context, '/category');
              },
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  // drawer option widget
  Widget _buildDrawerOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20.0),
      leading: Icon(icon, color: const Color(0xFF0BA2F4)),
      title: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
      onTap: onTap,
    );
  }

  // horizontal button widget
  Widget _buildCategoryButton(String label) {
    final bool isSelected = label == selectedCategory;

    return Padding(
      padding: const EdgeInsets.only(right: 10.0),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedCategory = label;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            // 👇 Apply gradient only when selected
            gradient: isSelected
                ? const LinearGradient(
                    colors: [Color(0xFF1E467D), Color(0xFF3A7BD5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null, // no gradient when unselected
            // 👇 fallback solid color when not selected
            color: isSelected ? null : const Color(0xFF2E3034),

            borderRadius: BorderRadius.circular(30),

            border: Border.all(
              color: isSelected
                  ? const Color(0xFF1E467D)
                  : Colors.grey.shade400,
              width: 1.5,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
