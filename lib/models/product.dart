class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String imagePath;
  final String artist;
  final String size;
  final String year;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.imagePath,
    required this.artist,
    required this.size,
    required this.year,
  });
}

// قائمة جميع المنتجات - 18 لوحة
List<Product> products = [
  // لوحات فان جوخ (6 لوحات)
  Product(
    id: 'van_gogh1',
    name: 'ليلة النجوم',
    description: 'تحفة فنية تجسد جمال الليل مع نجوم متلألئة فوق قرية هادئة. من أشهر أعمال فان جوخ.',
    price: 12500.99,
    category: 'فان جوخ',
    imagePath: 'assets/images/van_gogh/van_gogh1.jpg',
    artist: 'فينسنت فان جوخ',
    size: '73 × 92 سم',
    year: '1889',
  ),
  Product(
    id: 'van_gogh2',
    name: 'زهور عباد الشمس',
    description: 'سلسلة زهور عباد الشمس الشهيرة التي تعبر عن الحيوية والطاقة الإيجابية.',
    price: 9800.50,
    category: 'فان جوخ',
    imagePath: 'assets/images/van_gogh/van_gogh2.jpg',
    artist: 'فينسنت فان جوخ',
    size: '92 × 73 سم',
    year: '1888',
  ),
  Product(
    id: 'van_gogh5',
    name: 'غرفة النوم',
    description: 'تصوير دقيق لغرفة نوم الفنان في آرل. تميزت بألوانها الدافئة وتفاصيلها الدقيقة.',
    price: 11200.00,
    category: 'فان جوخ',
    imagePath: 'assets/images/van_gogh/van_gogh5.jpg',
    artist: 'فينسنت فان جوخ',
    size: '72 × 90 سم',
    year: '1888',
  ),
  Product(
    id: 'van_gogh3',
    name: 'الحقل الأخضر',
    description: 'منظر طبيعي خلاب لحقول خضراء بألوان زاهية ترمز للربيع والحياة.',
    price: 8500.75,
    category: 'فان جوخ',
    imagePath: 'assets/images/van_gogh/van_gogh3.jpg',
    artist: 'فينسنت فان جوخ',
    size: '50 × 65 سم',
    year: '1890',
  ),
  Product(
    id: 'van_gogh6',
    name: 'مقهى الليل',
    description: 'مشهد ليلي لمقهى بأضواء صفراء دافئة وإحساس بالدفء والهدوء.',
    price: 13500.25,
    category: 'فان جوخ',
    imagePath: 'assets/images/van_gogh/van_gogh6.jpg',
    artist: 'فينسنت فان جوخ',
    size: '81 × 65.5 سم',
    year: '1888',
  ),
  Product(
    id: 'van_gogh4',
    name: 'بورتريه ذاتي',
    description: 'صورة ذاتية للفنان تعكس حالته النفسية وعمق نظرته وتفاصيل وجهه.',
    price: 15000.00,
    category: 'فان جوخ',
    imagePath: 'assets/images/van_gogh/van_gogh4.jpg',
    artist: 'فينسنت فان جوخ',
    size: '65 × 54 سم',
    year: '1889',
  ),

  // لوحات الفحم (6 لوحات)
  Product(
    id: 'charcoal1',
    name: 'وجوه بشرية',
    description: 'دراسة فنية عميقة للوجه البشري بتقنيات واقعية وتظليل دقيق بالفحم.',
    price: 4500.75,
    category: 'لوحات الفحم',
    imagePath: 'assets/images/charcoal/charcoal1.jpg',
    artist: 'أحمد الفنان',
    size: '50 × 70 سم',
    year: '2023',
  ),
  Product(
    id: 'charcoal2',
    name: 'الطبيعة الصامتة',
    description: 'تأمل في جمال الأشياء اليومية بسيطة. دقة في التفاصيل وتقنية تظليل متقنة.',
    price: 3200.00,
    category: 'لوحات الفحم',
    imagePath: 'assets/images/charcoal/charcoal2.jpg',
    artist: 'سارة الرسامة',
    size: '40 × 60 سم',
    year: '2022',
  ),
  Product(
    id: 'charcoal6',
    name: 'اليد البشرية',
    description: 'دراسة تشريحية دقيقة لليد تعبر عن القوة والضعف في آن واحد.',
    price: 2800.50,
    category: 'لوحات الفحم',
    imagePath: 'assets/images/charcoal/charcoal6.jpg',
    artist: 'محمد المعلم',
    size: '45 × 55 سم',
    year: '2023',
  ),
  Product(
    id: 'charcoal3',
    name: 'المدينة القديمة',
    description: 'منظر لشوارع مدينة قديمة بأسلوب واقعي وتفاصيل معمارية دقيقة.',
    price: 5200.80,
    category: 'لوحات الفحم',
    imagePath: 'assets/images/charcoal/charcoal3.jpg',
    artist: 'خالد المعماري',
    size: '60 × 80 سم',
    year: '2022',
  ),
  Product(
    id: 'charcoal5',
    name: 'الأشجار المتشابكة',
    description: 'عرض طبيعي لأشجار متشابكة تعبر عن قوة الطبيعة وتعقيدها.',
    price: 3800.25,
    category: 'لوحات الفحم',
    imagePath: 'assets/images/charcoal/charcoal5.jpg',
    artist: 'نور الطبيعة',
    size: '55 × 75 سم',
    year: '2023',
  ),
  Product(
    id: 'charcoal4',
    name: 'الخيل العربيه',
    description: 'خيل عربي تعبر عن مشاعر مختلفة بتقنية فحمية واقعية.',
    price: 4200.60,
    category: 'لوحات الفحم',
    imagePath: 'assets/images/charcoal/charcoal4.jpg',
    artist: 'ليلى ',
    size: '48 × 68 سم',
    year: '2023',
  ),

  // لوحات مخطوطة (6 لوحات)
  Product(
    id: 'calligraphy1',
    name: 'الخط العربي الكلاسيكي',
    description: 'سبحان الله مكتوبة بخط الثلث المتقن مع زخارف إسلامية تقليدية.',
    price: 6500.25,
    category: 'المخطوطات',
    imagePath: 'assets/images/calligraphy/calligraphy1.jpg',
    artist: 'محمد الخطاط',
    size: '60 × 90 سم',
    year: '2023',
  ),
  Product(
    id: 'calligraphy2',
    name: 'الحروف الذهبية',
    description: 'تكوين حروفي بألوان ذهبية على خلفية سوداء عميقة. مزيج بين الأصالة والحداثة.',
    price: 5300.80,
    category: 'المخطوطات',
    imagePath: 'assets/images/calligraphy/calligraphy2.jpg',
    artist: 'ليلى الفنانة',
    size: '70 × 100 سم',
    year: '2023',
  ),
  Product(
    id: 'calligraphy3',
    name: 'الحمدلله',
    description: 'الحمدلله مكتوبة بخط النسخ مع زخارف نباتية إسلامية متقنة.',
    price: 4800.40,
    category: 'المخطوطات',
    imagePath: 'assets/images/calligraphy/calligraphy3.jpg',
    artist: 'حسن الزخرفي',
    size: '50 × 70 سم',
    year: '2022',
  ),
  Product(
    id: 'calligraphy4',
    name: 'الحروف المتشابكة',
    description: 'تصميم حديث لحروف عربية متشابكة بأسلوب تجريدي مع ألوان مائية.',
    price: 6200.75,
    category: 'المخطوطات',
    imagePath: 'assets/images/calligraphy/calligraphy4.jpg',
    artist: 'سامي المعاصر',
    size: '65 × 85 سم',
    year: '2023',
  ),
  Product(
    id: 'calligraphy5',
    name: 'الآية الكريمة',
    description: 'آية من القرآن الكريم مكتوبة بخط الرقعة مع إطار زخرفي تقليدي.',
    price: 5500.30,
    category: 'المخطوطات',
    imagePath: 'assets/images/calligraphy/calligraphy5.jpg',
    artist: 'عمر التقليدي',
    size: '55 × 75 سم',
    year: '2023',
  ),
  Product(
    id: 'calligraphy6',
    name: 'التصميم الحروفي',
    description: 'تكوين فني يجمع بين الحروف العربية والأشكال الهندسية الإسلامية.',
    price: 5900.90,
    category: 'المخطوطات',
    imagePath: 'assets/images/calligraphy/calligraphy6.jpg',
    artist: 'ريم',
    size: '60 × 80 سم',
    year: '2023',
  ),
];

// دالة للحصول على المنتجات حسب الفئة
List<Product> getProductsByCategory(String category) {
  return products.where((product) => product.category == category).toList();
}

// دالة للحصول على عدد المنتجات في كل فئة
Map<String, int> getCategoryCounts() {
  return {
    'فان جوخ': products.where((p) => p.category == 'فان جوخ').length,
    'لوحات الفحم': products.where((p) => p.category == 'لوحات الفحم').length,
    'المخطوطات': products.where((p) => p.category == 'المخطوطات').length,
  };
}