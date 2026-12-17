import 'package:flutter/material.dart';
import '../colors.dart';
import '../data.dart';
import '../screens/details_screen.dart';

// بطاقة المكان (تستخدم في الشاشة الرئيسية وشاشة المفضلة)
class PlaceCard extends StatelessWidget {
  final Place place;

  // لو أعطيناها قيمة تتحرك الصورة بحركة Hero إلى شاشة التفاصيل
  final String? heroPrefix;

  const PlaceCard({super.key, required this.place, this.heroPrefix});

  @override
  Widget build(BuildContext context) {
    Widget thumb = Container(
      width: 92,
      height: 92,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [place.c1, place.c2],
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Icon(place.icon, color: Colors.white70, size: 44),
    );

    if (heroPrefix != null) {
      thumb = Hero(tag: '$heroPrefix-${place.id}', child: thumb);
    }

    bool fav = isFavorite(place.id);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        // ننقل المكان المختار إلى شاشة التفاصيل
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsScreen(place: place),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            thumb,
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.place_outlined, size: 16, color: mist),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          place.area,
                          style: const TextStyle(color: mist),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    categoryName(place.category),
                    style: const TextStyle(
                      color: mint,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => toggleFavorite(place.id),
              icon: Icon(
                fav ? Icons.favorite : Icons.favorite_border,
                color: fav ? Colors.redAccent : mist,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
