import 'package:flutter/material.dart';

// كل البيانات في الذاكرة فقط (بدون قاعدة بيانات)

// اللغة الحالية: 'ar' أو 'en' (الميزة الإضافية: تعدد اللغات)
final ValueNotifier<String> lang = ValueNotifier<String>('ar');

// ترجمة بسيطة: نكتب النصين ونرجع الأنسب حسب اللغة
String t(String ar, String en) {
  return lang.value == 'ar' ? ar : en;
}

void toggleLanguage() {
  lang.value = lang.value == 'ar' ? 'en' : 'ar';
}

// المستخدمين المسجلين: كل مستخدم Map فيه username و password
List<Map<String, String>> users = [];

// المستخدم الحالي
String currentUser = '';

// المفضلة: نحفظ رقم كل مكان
final ValueNotifier<Set<String>> favorites = ValueNotifier<Set<String>>({});

bool isFavorite(String id) {
  return favorites.value.contains(id);
}

void toggleFavorite(String id) {
  // ننشئ نسخة جديدة عشان تتحدث الشاشات
  final copy = Set<String>.from(favorites.value);
  if (copy.contains(id)) {
    copy.remove(id);
  } else {
    copy.add(id);
  }
  favorites.value = copy;
}

// رسالة خطأ في نافذة صغيرة
Future<void> showMessage(BuildContext context, String message) {
  return showDialog(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        icon: const Icon(Icons.error_outline, color: Colors.redAccent, size: 40),
        title: Text(t('تنبيه', 'Notice')),
        content: Text(message, textAlign: TextAlign.center),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(t('حسنًا', 'OK')),
          ),
        ],
      );
    },
  );
}

// التصنيفات
const List<String> categoryKeys = ['all', 'nature', 'heritage', 'fun'];

String categoryName(String key) {
  switch (key) {
    case 'nature':
      return t('طبيعة', 'Nature');
    case 'heritage':
      return t('تراث', 'Heritage');
    case 'fun':
      return t('ترفيه', 'Fun');
    default:
      return t('الكل', 'All');
  }
}

// المكان السياحي
class Place {
  final String id;
  final String category;
  final String nameAr;
  final String nameEn;
  final String areaAr;
  final String areaEn;
  final String descAr;
  final String descEn;
  final String bestAr;
  final String bestEn;
  final String tipAr;
  final String tipEn;
  final IconData icon;
  final Color c1;
  final Color c2;

  const Place({
    required this.id,
    required this.category,
    required this.nameAr,
    required this.nameEn,
    required this.areaAr,
    required this.areaEn,
    required this.descAr,
    required this.descEn,
    required this.bestAr,
    required this.bestEn,
    required this.tipAr,
    required this.tipEn,
    required this.icon,
    required this.c1,
    required this.c2,
  });

  // النص حسب اللغة الحالية
  String get name => lang.value == 'ar' ? nameAr : nameEn;
  String get area => lang.value == 'ar' ? areaAr : areaEn;
  String get desc => lang.value == 'ar' ? descAr : descEn;
  String get best => lang.value == 'ar' ? bestAr : bestEn;
  String get tip => lang.value == 'ar' ? tipAr : tipEn;
}

// الأماكن
const List<Place> places = [
  Place(
    id: 'souda',
    category: 'nature',
    nameAr: 'السودة',
    nameEn: 'Al-Souda',
    areaAr: 'أبها',
    areaEn: 'Abha',
    descAr:
        'من أعلى القمم في المملكة، يقارب ارتفاعها 3000 متر فوق سطح البحر. أجواء باردة وضباب كثيف ومناظر خلابة للجبال.',
    descEn:
        'One of the highest peaks in Saudi Arabia, at about 3,000 meters above sea level. Cool weather, thick fog and stunning mountain views.',
    bestAr: 'الصيف والربيع',
    bestEn: 'Summer and spring',
    tipAr: 'أحضر ملابس دافئة حتى في الصيف.',
    tipEn: 'Bring warm clothes even in summer.',
    icon: Icons.terrain,
    c1: Color(0xFF1B6B5A),
    c2: Color(0xFF0E3B3F),
  ),
  Place(
    id: 'rijal',
    category: 'heritage',
    nameAr: 'رجال ألمع',
    nameEn: 'Rijal Almaa',
    areaAr: 'محافظة رجال ألمع',
    areaEn: 'Rijal Almaa Governorate',
    descAr:
        'قرية تراثية مشهورة بمبانيها الحجرية الملوّنة ونوافذها المزخرفة، وتحكي طريقة العمارة القديمة في عسير.',
    descEn:
        'A famous heritage village known for its colorful stone buildings and decorated windows, showing the old architecture of Asir.',
    bestAr: 'طوال العام',
    bestEn: 'All year round',
    tipAr: 'تجوّل بين الأزقة في الصباح للتصوير.',
    tipEn: 'Walk through the alleys in the morning for photos.',
    icon: Icons.holiday_village,
    c1: Color(0xFFA8571F),
    c2: Color(0xFF5C2E14),
  ),
  Place(
    id: 'habala',
    category: 'heritage',
    nameAr: 'الحبلة',
    nameEn: 'Habala',
    areaAr: 'منطقة عسير',
    areaEn: 'Asir Region',
    descAr:
        'قرية قديمة مبنية على جرف جبلي عميق، اشتهرت بالحبال التي كان يستخدمها أهلها للنزول والصعود، وتطل على مناظر مهيبة للوادي.',
    descEn:
        'An old village built on a deep mountain cliff, known for the ropes its people used to go up and down, with majestic views of the valley.',
    bestAr: 'الربيع والخريف',
    bestEn: 'Spring and autumn',
    tipAr: 'ارتدِ حذاءً مريحًا للمشي.',
    tipEn: 'Wear comfortable walking shoes.',
    icon: Icons.landscape,
    c1: Color(0xFF6D4C41),
    c2: Color(0xFF2E1F1A),
  ),
  Place(
    id: 'muftaha',
    category: 'fun',
    nameAr: 'قرية المفتاحة',
    nameEn: 'Al-Muftaha Village',
    areaAr: 'أبها',
    areaEn: 'Abha',
    descAr:
        'قرية فنية في قلب أبها تضم معارض ومراسم وفعاليات ثقافية ومقاهي، وتجمع الفنون مع الطابع العسيري.',
    descEn:
        'An arts village in the heart of Abha with galleries, studios, cultural events and cafes, mixing art with the Asiri style.',
    bestAr: 'المساء',
    bestEn: 'Evenings',
    tipAr: 'اقضِ وقتًا في معارض الفنانين.',
    tipEn: "Spend time in the artists' galleries.",
    icon: Icons.palette,
    c1: Color(0xFF7B3FA0),
    c2: Color(0xFF34195C),
  ),
  Place(
    id: 'green',
    category: 'nature',
    nameAr: 'الجبل الأخضر',
    nameEn: 'Green Mountain',
    areaAr: 'أبها',
    areaEn: 'Abha',
    descAr:
        'جبل يطل على مدينة أبها بمناظر خضراء ويضم أبراجًا حجرية قديمة، ومكان رائع لمشاهدة المدينة من الأعلى.',
    descEn:
        'A mountain overlooking Abha with green views and old stone towers, a great place to see the city from above.',
    bestAr: 'الصباح الباكر والغروب',
    bestEn: 'Early morning and sunset',
    tipAr: 'اذهب وقت الغروب لإطلالة أجمل على المدينة.',
    tipEn: 'Go at sunset for a better view of the city.',
    icon: Icons.park,
    c1: Color(0xFF2E7D32),
    c2: Color(0xFF123D1A),
  ),
  Place(
    id: 'dam',
    category: 'fun',
    nameAr: 'بحيرة سد أبها',
    nameEn: 'Abha Dam Lake',
    areaAr: 'أبها',
    areaEn: 'Abha',
    descAr:
        'بحيرة هادئة وسط الجبال، مكان جميل للتنزه والجلوس والتصوير مع إطلالات رائعة.',
    descEn:
        'A calm lake among the mountains, a nice place for walks, relaxing and photos with great views.',
    bestAr: 'الربيع',
    bestEn: 'Spring',
    tipAr: 'مناسبة لنزهة العائلة.',
    tipEn: 'Suitable for a family picnic.',
    icon: Icons.water,
    c1: Color(0xFF1565C0),
    c2: Color(0xFF0D2F5C),
  ),
  Place(
    id: 'park',
    category: 'nature',
    nameAr: 'منتزه عسير الوطني',
    nameEn: 'Asir National Park',
    areaAr: 'منطقة عسير',
    areaEn: 'Asir Region',
    descAr:
        'من أكبر المحميات الطبيعية في المنطقة، فيه غابات جبلية وأشجار العرعر وحياة فطرية متنوعة ومسارات للمشي.',
    descEn:
        'One of the biggest nature reserves in the region, with mountain forests, juniper trees, varied wildlife and hiking trails.',
    bestAr: 'الربيع والصيف',
    bestEn: 'Spring and summer',
    tipAr: 'التزم بالمسارات المحددة وحافظ على البيئة.',
    tipEn: 'Stay on the marked trails and protect the environment.',
    icon: Icons.forest,
    c1: Color(0xFF00796B),
    c2: Color(0xFF004D40),
  ),
  Place(
    id: 'shamsan',
    category: 'heritage',
    nameAr: 'قلعة شمسان',
    nameEn: 'Shamsan Castle',
    areaAr: 'أبها',
    areaEn: 'Abha',
    descAr:
        'قلعة تاريخية قديمة تقع على تل في أبها، كانت تستخدم للحراسة والمراقبة، وتحكي جزءًا من تاريخ المنطقة.',
    descEn:
        'An old historic castle on a hill in Abha, used for guarding and watching, telling part of the history of the region.',
    bestAr: 'طوال العام',
    bestEn: 'All year round',
    tipAr: 'مناسبة للتصوير مع غروب الشمس.',
    tipEn: 'Great for photos at sunset.',
    icon: Icons.castle,
    c1: Color(0xFF8D6E63),
    c2: Color(0xFF4E342E),
  ),
];
