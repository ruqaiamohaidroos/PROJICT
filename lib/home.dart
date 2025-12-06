import 'package:flutter/material.dart';
import 'category.dart';
import 'product.dart';
import '../models/product.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentSlide = 0;
  PageController _sliderController = PageController();
  List<Product> _cartItems = [];
  List<Product> _favorites = [];

  // أزرار التنقل السريع
  final List<Map<String, dynamic>> _quickActions = [
    {'icon': Icons.search, 'label': 'بحث'},
    {'icon': Icons.filter_list, 'label': 'تصفية'},
    {'icon': Icons.sort, 'label': 'ترتيب'},
    {'icon': Icons.tune, 'label': 'إعدادات'},
  ];

  @override
  void initState() {
    super.initState();
    // تشغيل السلايدر تلقائياً
    _startAutoSlider();
  }

  void _startAutoSlider() {
    Future.delayed(Duration(seconds: 5), () {
      if (_sliderController.hasClients) {
        if (_currentSlide < 2) {
          _sliderController.nextPage(
            duration: Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        } else {
          _sliderController.animateToPage(
            0,
            duration: Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        }
        _startAutoSlider();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AR ART',
          style: TextStyle(color: Color(0xFFFAF6F0)),
        ),
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: _showSideMenu,
        ),
        actions: [
          IconButton(
            icon: Stack(
              children: [
                Icon(Icons.shopping_cart),
                if (_cartItems.isNotEmpty)
                  Positioned(
                    right: 0,
                    child: CircleAvatar(
                      radius: 8,
                      backgroundColor: Colors.red,
                      child: Text(
                        _cartItems.length.toString(),
                        style: TextStyle(fontSize: 10, color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
            onPressed: _showCart,
          ),
          IconButton(
            icon: Icon(Icons.person),
            onPressed: () {},
          ),
        ],
      ),

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFAF6F0),
              Color(0xFFF5E9D9),
            ],
          ),
        ),
        child: Scrollbar(
          thumbVisibility: true,
          thickness: 6,
          radius: Radius.circular(10),
          child: ListView( // ← تغيير هنا
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.only(bottom: 20),
            children: [
              _buildSearchBar(),
              SizedBox(height: 10), // ← إضافة
              _buildSlider(),
              SizedBox(height: 10), // ← إضافة
              _buildQuickActions(),
              SizedBox(height: 15), // ← إضافة
              _buildCategories(),
              SizedBox(height: 20), // ← إضافة
              _buildFeaturedProducts(),
              SizedBox(height: 20), // ← إضافة
              _buildArtists(),
            ],
          ),
        ),
      ),

      // شريط التنقل السفلي
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.all(15),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'ابحث عن لوحة أو فنان...',
            hintStyle: TextStyle(color: Colors.grey[500]),
            prefixIcon: Icon(Icons.search, color: Color(0xFF5D4037)),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          ),
          onChanged: (value) {
            // بحث
          },
        ),
      ),
    );
  }

  Widget _buildSlider() {
    List<String> sliderImages = [
      'assets/images/slider/slide1.jpg',
      'assets/images/slider/slide2.jpg',
      'assets/images/slider/slide3.jpg',
    ];

    return Container(
      height: 220,
      margin: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Stack(
        children: [
          PageView.builder(
            controller: _sliderController,
            itemCount: sliderImages.length,
            onPageChanged: (index) {
              setState(() => _currentSlide = index);
            },
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: AssetImage(sliderImages[index]),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              );
            },
          ),

          // مؤشرات
          Positioned(
            bottom: 15,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                sliderImages.length,
                    (index) => AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  width: _currentSlide == index ? 25 : 8,
                  height: 8,
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: _currentSlide == index ? BoxShape.rectangle : BoxShape.circle,
                    borderRadius: _currentSlide == index ? BorderRadius.circular(10) : null,
                    color: _currentSlide == index ? Color(0xFF5D4037) : Colors.white,
                  ),
                ),
              ),
            ),
          ),

          // أزرار التنقل
          Positioned(
            left: 10,
            top: 0,
            bottom: 0,
            child: IconButton(
              icon: Icon(Icons.chevron_left, color: Colors.white, size: 30),
              onPressed: () => _sliderController.previousPage(
                duration: Duration(milliseconds: 500),
                curve: Curves.easeInOut,
              ),
            ),
          ),

          Positioned(
            right: 10,
            top: 0,
            bottom: 0,
            child: IconButton(
              icon: Icon(Icons.chevron_right, color: Colors.white, size: 30),
              onPressed: () => _sliderController.nextPage(
                duration: Duration(milliseconds: 500),
                curve: Curves.easeInOut,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5), // ← تقليل المسافة
      padding: EdgeInsets.symmetric(horizontal: 15),
      height: 75, // ← تقليل الارتفاع
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _quickActions.length,
        itemBuilder: (context, index) {
          final action = _quickActions[index];
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 6), // ← تقليل المسافة
            child: Column(
              children: [
                Container(
                  width: 55, // ← تصغير
                  height: 55, // ← تصغير
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: Icon(action['icon'], color: Color(0xFF5D4037), size: 22), // ← تصغير الأيقونة
                    onPressed: () {},
                  ),
                ),
                SizedBox(height: 4), // ← تقليل المسافة
                Text(
                  action['label'],
                  style: TextStyle(fontSize: 11), // ← تصغير الخط
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategories() {
    Map<String, int> counts = getCategoryCounts();
    List<Map<String, dynamic>> categories = [
      {
        'name': 'فان جوخ',
        'icon': Icons.star,
        'color': Color(0xFF8D6E63),
        'count': counts['فان جوخ'] ?? 0,
      },
      {
        'name': 'لوحات الفحم',
        'icon': Icons.brush,
        'color': Color(0xFF5D4037),
        'count': (counts['فحم'] ?? counts['لوحات الفحم'] ?? counts['الفحم'] ?? 0),
      },
      {
        'name': 'المخطوطات',
        'icon': Icons.edit,
        'color': Color(0xFF6D4C41),
        'count': (counts['مخطوطة'] ?? counts['المخطوطات'] ?? counts['مخطوطات'] ?? 0),
      },
    ];

    return Padding(
      padding: EdgeInsets.only(top: 10, left: 15, right: 15, bottom: 20), // ← تعديل padding
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.only(bottom: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'اكتشف مجموعاتنا',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF5D4037),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text('عرض الكل'),
                ),
              ],
            ),
          ),

          Container(
            height: 130, // ← زيادة الارتفاع
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                var category = categories[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CategoryScreen(categoryName: category['name']),
                      ),
                    );
                  },
                  child: Container(
                    width: 145, // ← زيادة العرض
                    margin: EdgeInsets.only(right: index < categories.length - 1 ? 15 : 0),
                    decoration: BoxDecoration(
                      color: category['color'].withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: category['color'], width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 5,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    padding: EdgeInsets.all(12), // ← تقليل padding
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(category['icon'], color: category['color'], size: 30), // ← تصغير الأيقونة
                        SizedBox(height: 8),
                        Flexible(
                          child: Text(
                            category['name'],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: category['color'],
                              fontSize: 14, // ← ضبط حجم الخط
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2, // ← السماح بسطرين
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '${category['count']} لوحة',
                          style: TextStyle(
                            fontSize: 11, // ← تصغير الخط
                            color: category['color'].withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedProducts() {
    List<Product> featured = products.take(4).toList();

    return Padding(
      padding: EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'اللوحات المميزة',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5D4037),
                ),
              ),
              IconButton(
                icon: Icon(Icons.arrow_back_ios_new, size: 18),
                onPressed: () {
                  // تنقل أفقياً
                },
              ),
            ],
          ),

          SizedBox(height: 15),

          Container(
            height: 350,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: featured.length,
              itemBuilder: (context, index) {
                Product product = featured[index];
                bool isFavorite = _favorites.contains(product);

                return Container(
                  width: 280,
                  margin: EdgeInsets.only(right: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                              child: Image.asset(
                                product.imagePath,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),

                            Positioned(
                              top: 15,
                              right: 15,
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  product.category,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                    color: Color(0xFF5D4037),
                                  ),
                                ),
                              ),
                            ),

                            Positioned(
                              top: 15,
                              left: 15,
                              child: IconButton(
                                icon: Icon(
                                  isFavorite ? Icons.favorite : Icons.favorite_border,
                                  color: isFavorite ? Colors.red : Colors.white,
                                  size: 24,
                                ),
                                onPressed: () {
                                  setState(() {
                                    if (isFavorite) {
                                      _favorites.remove(product);
                                    } else {
                                      _favorites.add(product);
                                    }
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.name,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),

                            SizedBox(height: 5),

                            Text(
                              product.artist,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),

                            SizedBox(height: 10),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '\$${product.price.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF5D4037),
                                  ),
                                ),

                                Row(
                                  children: [
                                    IconButton(
                                      icon: Icon(Icons.visibility, color: Color(0xFF5D4037)),
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => ProductDetailScreen(product: product),
                                          ),
                                        );
                                      },
                                    ),

                                    IconButton(
                                      icon: Icon(Icons.shopping_cart, color: Color(0xFF5D4037)),
                                      onPressed: () {
                                        setState(() => _cartItems.add(product));
                                        _showAddedSnackBar(product.name);
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArtists() {
    List<String> artists = ['فان جوخ', 'أحمد الفنان', 'سارة الرسامة', 'محمد التشكيلي'];

    return Padding(
      padding: EdgeInsets.only(top: 10, left: 15, right: 15, bottom: 30), // ← إضافة padding سفلي
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'فنانونا المميزون',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5D4037),
            ),
          ),

          SizedBox(height: 15),

          Container(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: artists.length,
              itemBuilder: (context, index) {
                return Container(
                  width: 100,
                  margin: EdgeInsets.only(right: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: Color(0xFF5D4037).withOpacity(0.1),
                        child: Icon(Icons.person, color: Color(0xFF5D4037)),
                      ),
                      SizedBox(height: 10),
                      Text(
                        artists[index],
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home, 'الرئيسية', true),
              _buildNavItem(Icons.category, 'الفئات', false),
              _buildNavItem(Icons.favorite, 'المفضلة', false),
              _buildNavItem(Icons.shopping_bag, 'المشتريات', false),
              _buildNavItem(Icons.person, 'حسابي', false),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isActive ? Color(0xFF5D4037) : Colors.grey[600],
          size: 24,
        ),
        SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: isActive ? Color(0xFF5D4037) : Colors.grey[600],
          ),
        ),
      ],
    );
  }

  void _showSideMenu() {
    showDialog(
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(Icons.home, color: Color(0xFF5D4037)),
                  title: Text('الرئيسية'),
                  onTap: () => Navigator.pop(context),
                ),
                ListTile(
                  leading: Icon(Icons.category, color: Color(0xFF5D4037)),
                  title: Text('جميع الفئات'),
                  onTap: () {},
                ),
                ListTile(
                  leading: Icon(Icons.favorite, color: Color(0xFF5D4037)),
                  title: Text('المفضلة'),
                  trailing: _favorites.isNotEmpty
                      ? CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.red,
                    child: Text(
                      _favorites.length.toString(),
                      style: TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  )
                      : null,
                  onTap: () {},
                ),
                ListTile(
                  leading: Icon(Icons.shopping_cart, color: Color(0xFF5D4037)),
                  title: Text('سلة المشتريات'),
                  trailing: _cartItems.isNotEmpty
                      ? CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.red,
                    child: Text(
                      _cartItems.length.toString(),
                      style: TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  )
                      : null,
                  onTap: _showCart,
                ),
                ListTile(
                  leading: Icon(Icons.settings, color: Color(0xFF5D4037)),
                  title: Text('الإعدادات'),
                  onTap: () {},
                ),
                ListTile(
                  leading: Icon(Icons.logout, color: Colors.red),
                  title: Text('تسجيل الخروج', style: TextStyle(color: Colors.red)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showCart() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        double total = _cartItems.fold(0, (sum, item) => sum + item.price);

        return Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'سلة المشتريات',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF5D4037),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: _cartItems.isEmpty
                    ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: 80,
                        color: Colors.grey[300],
                      ),
                      SizedBox(height: 20),
                      Text(
                        'السلة فارغة',
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.grey[600],
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'أضف لوحات إلى السلة',
                        style: TextStyle(color: Colors.grey[400]),
                      ),
                    ],
                  ),
                )
                    : ListView.builder(
                  padding: EdgeInsets.all(10),
                  itemCount: _cartItems.length,
                  itemBuilder: (context, index) {
                    Product item = _cartItems[index];
                    return Dismissible(
                      key: Key(item.id),
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: EdgeInsets.only(right: 20),
                        child: Icon(Icons.delete, color: Colors.white),
                      ),
                      direction: DismissDirection.endToStart,
                      onDismissed: (direction) {
                        setState(() => _cartItems.removeAt(index));
                      },
                      child: Container(
                        margin: EdgeInsets.only(bottom: 10),
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 5,
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                item.imagePath,
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    item.artist,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    '\$${item.price.toStringAsFixed(2)}',
                                    style: TextStyle(
                                      color: Color(0xFF5D4037),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() => _cartItems.removeAt(index));
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              if (_cartItems.isNotEmpty) ...[
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Color(0xFFF5E9D9),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'المجموع',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '\$${total.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF5D4037),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                                setState(() => _cartItems.clear());
                                _showSuccessDialog('تم تأكيد الطلب بنجاح!');
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF5D4037),
                                padding: EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                'إتمام الشراء',
                                style: TextStyle(fontSize: 18),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  void _showAddedSnackBar(String productName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تمت إضافة "$productName" إلى السلة'),
        backgroundColor: Color(0xFF5D4037),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        action: SnackBarAction(
          label: 'عرض السلة',
          textColor: Colors.white,
          onPressed: _showCart,
        ),
      ),
    );
  }

  void _showSuccessDialog(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 60),
              SizedBox(height: 20),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF5D4037),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                ),
                child: Text('متابعة التسوق'),
              ),
            ],
          ),
        );
      },
    );
  }
}