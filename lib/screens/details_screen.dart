import 'package:flutter/material.dart';
import '../colors.dart';
import '../data.dart';
import '../widgets/live.dart';

// شاشة تفاصيل المكان (تستقبل المكان المختار من الشاشة الرئيسية)
class DetailsScreen extends StatelessWidget {
  final Place place;

  const DetailsScreen({super.key, required this.place});

  Widget infoChip(IconData icon, String text) {
    return Chip(
      avatar: Icon(icon, size: 18, color: mint),
      label: Text(text),
      backgroundColor: panel,
      side: BorderSide.none,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Live(
      builder: (context) {
        bool fav = isFavorite(place.id);

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              // الجزء العلوي الذي ينكمش عند التمرير
              SliverAppBar(
                pinned: true,
                expandedHeight: 300,
                backgroundColor: place.c2,
                actions: [
                  IconButton(
                    onPressed: () => toggleFavorite(place.id),
                    icon: Icon(
                      fav ? Icons.favorite : Icons.favorite_border,
                      color: fav ? Colors.redAccent : Colors.white,
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    place.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  background: Hero(
                    tag: 'place-${place.id}',
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                          colors: [place.c1, place.c2],
                        ),
                      ),
                      child: Center(
                        child: Icon(place.icon,
                            size: 120, color: Colors.white38),
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          infoChip(Icons.place_outlined, place.area),
                          infoChip(Icons.category_outlined,
                              categoryName(place.category)),
                          infoChip(
                            Icons.wb_sunny_outlined,
                            '${t('أفضل وقت: ', 'Best time: ')}${place.best}',
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        t('عن المكان', 'About the place'),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        place.desc,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.7,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 20),
                      // نصيحة
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: panel,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: sand.withAlpha(90)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.lightbulb_outline, color: sand),
                            const SizedBox(width: 12),
                            Expanded(child: Text(place.tip)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: fav ? panel : mint,
                          foregroundColor: fav ? Colors.white : bg,
                          minimumSize: const Size.fromHeight(54),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () => toggleFavorite(place.id),
                        icon: Icon(
                            fav ? Icons.favorite : Icons.favorite_border),
                        label: Text(
                          fav
                              ? t('إزالة من المفضلة', 'Remove from favorites')
                              : t('أضف إلى المفضلة', 'Add to favorites'),
                          style: const TextStyle(fontSize: 17),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
