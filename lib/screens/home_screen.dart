import 'package:flutter/material.dart';
import '../colors.dart';
import '../data.dart';
import '../widgets/live.dart';
import '../widgets/place_card.dart';
import 'details_screen.dart';
import 'favorites_screen.dart';
import 'profile_screen.dart';

// الشاشة الرئيسية: الأماكن السياحية مع تصفية حسب التصنيف
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String category = 'all';
  final pageController = PageController(viewportFraction: 0.86);

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void openDetails(Place place) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailsScreen(place: place)),
    );
  }

  // بطاقة المكان المميز
  Widget featuredCard(Place place) {
    return GestureDetector(
      onTap: () => openDetails(place),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [place.c1, place.c2],
          ),
          borderRadius: BorderRadius.circular(26),
        ),
        child: Stack(
          children: [
            PositionedDirectional(
              end: -14,
              bottom: -14,
              child: Icon(place.icon, size: 150, color: Colors.white24),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      categoryName(place.category),
                      style: const TextStyle(color: mint, fontSize: 12),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    place.name,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    place.area,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Live(
      builder: (context) {
        final list = category == 'all'
            ? places
            : places.where((p) => p.category == category).toList();
        final initial =
            currentUser.isEmpty ? '?' : currentUser[0].toUpperCase();

        return Scaffold(
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                // العنوان والأزرار
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                t('أهلًا $currentUser', 'Hello $currentUser'),
                                style: const TextStyle(
                                    color: mist, fontSize: 15),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                t('اكتشف عسير', 'Discover Asir'),
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const FavoritesScreen()),
                            );
                          },
                          icon: Badge(
                            label: Text('${favorites.value.length}'),
                            isLabelVisible: favorites.value.isNotEmpty,
                            child: const Icon(Icons.favorite_border, size: 28),
                          ),
                        ),
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const ProfileScreen()),
                            );
                          },
                          child: CircleAvatar(
                            radius: 21,
                            backgroundColor: mint,
                            child: Text(
                              initial,
                              style: const TextStyle(
                                color: bg,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // التصنيفات
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 52,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      children: categoryKeys.map((key) {
                        bool selected = category == key;
                        return Padding(
                          padding:
                              const EdgeInsetsDirectional.only(end: 8),
                          child: ChoiceChip(
                            label: Text(categoryName(key)),
                            selected: selected,
                            selectedColor: mint,
                            backgroundColor: panel,
                            side: BorderSide.none,
                            labelStyle: TextStyle(
                              color: selected ? bg : Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                            onSelected: (value) {
                              setState(() {
                                category = key;
                              });
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                // الأماكن المميزة
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
                    child: Text(
                      t('أماكن مميزة', 'Featured places'),
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 190,
                    child: PageView(
                      controller: pageController,
                      children: places.take(3).map(featuredCard).toList(),
                    ),
                  ),
                ),
                // قائمة الأماكن
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
                    child: Text(
                      t('كل الأماكن (${list.length})',
                          'All places (${list.length})'),
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        return PlaceCard(
                          place: list[index],
                          heroPrefix: 'place',
                        );
                      },
                      childCount: list.length,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
