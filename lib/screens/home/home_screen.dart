import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../wardrobe/wardrobe_screen.dart';
import '../outfits/saved_outfits_screen.dart';
import '../inspiration/style_inspiration_screen.dart';
import '../statistics/statistics_screen.dart';
import '../profile/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  void changeTab(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  void openStatistics(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const StatisticsScreen(),
      ),
    );
  }

  void openDrawerPage(int index) {
    Navigator.pop(context);
    changeTab(index);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      // القائمة الجانبية
      drawer: Drawer(
        width: 285,
        backgroundColor: theme.colorScheme.surface,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(22, 25, 22, 25),
                decoration: BoxDecoration(
                  color: dark ? const Color(0xFF493B4D) : AppColors.deepMauve,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'LÜBSA',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 4,
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(
                            Icons.close_rounded,
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'YOUR STYLE, ORGANIZED.',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 10,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Text(
                  'MENU',
                  style: TextStyle(
                    color: dark ? AppColors.dustyMauve : AppColors.deepMauve,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _drawerItem(
                icon: Icons.home_rounded,
                title: 'Home',
                index: 0,
              ),
              _drawerItem(
                icon: Icons.checkroom_rounded,
                title: 'My Wardrobe',
                index: 1,
              ),
              _drawerItem(
                icon: Icons.bookmark_rounded,
                title: 'Saved Outfits',
                index: 2,
              ),
              _drawerItem(
                icon: Icons.auto_awesome_rounded,
                title: 'Style Inspiration',
                index: 3,
              ),
              _drawerItem(
                icon: Icons.bar_chart_rounded,
                title: 'Statistics',
                index: 5,
              ),
              _drawerItem(
                icon: Icons.person_rounded,
                title: 'Profile & Settings',
                index: 4,
              ),
              const Spacer(),
              Divider(
                color: AppColors.dustyMauve.withOpacity(0.3),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Icon(
                      Icons.favorite_rounded,
                      color: AppColors.dustyMauve,
                      size: 18,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'LÜBSA – Your Style, Organized',
                      style: TextStyle(
                        fontSize: 11,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      body: IndexedStack(
        index: selectedIndex == 5 ? 0 : selectedIndex,
        children: [
          _homeContent(context),
          const WardrobeScreen(),
          const SavedOutfitsScreen(),
          const StyleInspirationScreen(),
          const ProfileScreen(),
          const StatisticsScreen(),
        ],
      ),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(
            top: BorderSide(
              color: AppColors.dustyMauve.withOpacity(0.35),
            ),
          ),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 58,
            child: Row(
              children: [
                _navItem(
                  Icons.home_outlined,
                  Icons.home_rounded,
                  'Home',
                  0,
                ),
                _navItem(
                  Icons.checkroom_outlined,
                  Icons.checkroom_rounded,
                  'Wardrobe',
                  1,
                ),
                _navItem(
                  Icons.bookmark_border_rounded,
                  Icons.bookmark_rounded,
                  'Outfits',
                  2,
                ),
                _navItem(
                  Icons.auto_awesome_outlined,
                  Icons.auto_awesome_rounded,
                  'Inspire',
                  3,
                ),
                _navItem(
                  Icons.person_outline_rounded,
                  Icons.person_rounded,
                  'Profile',
                  4,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String title,
    required int index,
  }) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 22,
      ),
      leading: Icon(
        icon,
        color: dark ? AppColors.dustyMauve : AppColors.deepMauve,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: theme.colorScheme.onSurface,
        ),
      ),
      onTap: () {
        Navigator.pop(context);

        if (index == 5) {
          openStatistics(context);
        } else {
          changeTab(index);
        }
      },
    );
  }

  Widget _navItem(
    IconData icon,
    IconData activeIcon,
    String label,
    int index,
  ) {
    final theme = Theme.of(context);
    final active = selectedIndex == index;

    final color = active
        ? (theme.brightness == Brightness.dark
            ? AppColors.champagneGold
            : AppColors.deepMauve)
        : theme.colorScheme.onSurface.withOpacity(0.55);

    return Expanded(
      child: InkWell(
        onTap: () => changeTab(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 3,
              ),
              decoration: BoxDecoration(
                color: active
                    ? AppColors.dustyMauve.withOpacity(0.23)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                active ? activeIcon : icon,
                color: color,
                size: 23,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              style: TextStyle(
                fontSize: 10,
                color: color,
                fontWeight: active ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _homeContent(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final text = theme.colorScheme.onSurface;
    final surface = theme.colorScheme.surface;
    final primary = theme.colorScheme.primary;
    final secondary = dark ? AppColors.dustyMauve : AppColors.deepMauve;
    final accent = dark ? const Color(0xFF493B4D) : AppColors.warmNude;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 22,
          vertical: 18,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Builder(
                  builder: (context) => IconButton(
                    onPressed: () => Scaffold.of(context).openDrawer(),
                    icon: Icon(
                      Icons.menu_rounded,
                      color: primary,
                      size: 27,
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'LÜBSA',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 4,
                          color: text,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'YOUR STYLE, ORGANIZED.',
                        style: TextStyle(
                          fontSize: 9,
                          letterSpacing: 1.5,
                          color: secondary,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => changeTab(4),
                  child: Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: accent,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      Icons.person_outline_rounded,
                      color: primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 35),
            Text(
              'Hello, Beautiful!',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: text,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Ready to create your perfect look today?',
              style: TextStyle(
                fontSize: 13,
                color: secondary,
              ),
            ),
            const SizedBox(height: 28),
            GestureDetector(
              onTap: () => changeTab(1),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: dark ? const Color(0xFF493B4D) : AppColors.deepMauve,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'YOUR WARDROBE',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 11,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Your closet,\nbeautifully organized.',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 23,
                        height: 1.4,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Row(
                      children: [
                        Icon(
                          Icons.checkroom_rounded,
                          color: AppColors.champagneGold,
                          size: 25,
                        ),
                        SizedBox(width: 9),
                        Expanded(
                          child: Text(
                            'Open your collection',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: AppColors.white,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            _homeCard(
              icon: Icons.bookmark_rounded,
              title: 'Saved Outfits',
              subtitle: 'Your favorite looks, all in one place.',
              onTap: () => changeTab(2),
            ),
            const SizedBox(height: 14),
            _homeCard(
              icon: Icons.bar_chart_rounded,
              title: 'Statistics',
              subtitle: 'Discover your wardrobe insights.',
              onTap: () => openStatistics(context),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Explore Categories',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: text,
                  ),
                ),
                TextButton(
                  onPressed: () => changeTab(1),
                  child: Text(
                    'See All',
                    style: TextStyle(color: primary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 105,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _categoryItem(Icons.checkroom, 'Dresses'),
                  _categoryItem(
                    Icons.shopping_bag_outlined,
                    'Bags',
                  ),
                  _categoryItem(
                    Icons.dry_cleaning_outlined,
                    'Tops',
                  ),
                  _categoryItem(Icons.snowshoeing, 'Shoes'),
                ],
              ),
            ),
            const SizedBox(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Today’s Inspiration',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: text,
                  ),
                ),
                TextButton(
                  onPressed: () => changeTab(3),
                  child: Text(
                    'Explore',
                    style: TextStyle(color: primary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            GestureDetector(
              onTap: () => changeTab(3),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 85,
                      height: 105,
                      decoration: BoxDecoration(
                        color: accent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.style_rounded,
                        size: 42,
                        color: primary,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'The Elegant Look',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: text,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'A little inspiration for your next beautiful outfit.',
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.5,
                              color: secondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'EXPLORE LOOKS →',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  Widget _homeCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(
                color: dark ? const Color(0xFF493B4D) : AppColors.warmNude,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                color: theme.colorScheme.primary,
                size: 28,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: theme.colorScheme.onSurface,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: dark ? AppColors.dustyMauve : AppColors.deepMauve,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: theme.colorScheme.primary,
              size: 17,
            ),
          ],
        ),
      ),
    );
  }

  Widget _categoryItem(IconData icon, String title) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () => changeTab(1),
      child: Container(
        width: 85,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: theme.colorScheme.primary,
              size: 27,
            ),
            const SizedBox(height: 9),
            Text(
              title,
              style: TextStyle(
                color: theme.colorScheme.onSurface,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
