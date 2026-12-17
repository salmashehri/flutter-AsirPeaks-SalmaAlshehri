import 'package:flutter/material.dart';
import '../colors.dart';
import '../data.dart';
import '../widgets/live.dart';
import '../widgets/place_card.dart';

// شاشة المفضلة
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Live(
      builder: (context) {
        final list =
            places.where((p) => favorites.value.contains(p.id)).toList();

        return Scaffold(
          appBar: AppBar(title: Text(t('مفضلتي', 'My Favorites'))),
          body: list.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.favorite_border,
                            size: 80, color: mist),
                        const SizedBox(height: 14),
                        Text(
                          t('لا توجد أماكن في المفضلة', 'No favorite places yet'),
                          style: const TextStyle(fontSize: 19),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          t('اضغط على القلب في أي مكان لإضافته',
                              'Tap the heart on any place to add it'),
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: mist),
                        ),
                        const SizedBox(height: 22),
                        OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(t('تصفح الأماكن', 'Browse places'),
                              style: const TextStyle(color: mint)),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    return PlaceCard(place: list[index]);
                  },
                ),
        );
      },
    );
  }
}
