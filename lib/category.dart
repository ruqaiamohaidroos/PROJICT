import 'package:flutter/material.dart';
import 'product.dart';
import '../models/product.dart';

class CategoryScreen extends StatefulWidget {
  final String categoryName;

  CategoryScreen({required this.categoryName});

  @override
  _CategoryScreenState createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  String _sortBy = 'الأحدث';
  String _filterBy = 'الكل';

  @override
  void initState() {
    super.initState();
    _products = getProductsByCategory(widget.categoryName);
    _filteredProducts = List.from(_products);
  }

  void _sortProducts(String value) {
    setState(() {
      _sortBy = value;
      switch (value) {
        case 'الأحدث':
          _filteredProducts.sort((a, b) => b.year.compareTo(a.year));
          break;
        case 'الأعلى سعراً':
          _filteredProducts.sort((a, b) => b.price.compareTo(a.price));
          break;
        case 'الأقل سعراً':
          _filteredProducts.sort((a, b) => a.price.compareTo(b.price));
          break;
        case 'الأكثر شيوعاً':
        // يمكن إضافة منطق الشعبية لاحقاً
          break;
      }
    });
  }

  void _filterProducts(String value) {
    setState(() {
      _filterBy = value;
      if (value == 'الكل') {
        _filteredProducts = List.from(_products);
      } else {
        // يمكن إضافة فلتر حسب السنة أو الفنان
        _filteredProducts = List.from(_products);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),

      body: Column(
        children: [
          // شريط البحث والتصفية
          Padding(
            padding: EdgeInsets.all(15),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 45,
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search, color: Colors.grey[500], size: 20),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'ابحث في ${widget.categoryName}...',
                              border: InputBorder.none,
                              hintStyle: TextStyle(color: Colors.grey[500]),
                            ),
                            onChanged: (value) {
                              setState(() {
                                _filteredProducts = _products.where((product) {
                                  return product.name.toLowerCase().contains(value.toLowerCase()) ||
                                      product.artist.toLowerCase().contains(value.toLowerCase());
                                }).toList();
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(width: 10),

                Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    color: Color(0xFF5D4037),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: Icon(Icons.tune, color: Colors.white, size: 20),
                    onPressed: _showSortDialog,
                  ),
                ),
              ],
            ),
          ),

          // عدد النتائج
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_filteredProducts.length} لوحة',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  '${_sortBy} • ${_filterBy}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF5D4037),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 10),

          // شبكة اللوحات
          Expanded(
            child: _filteredProducts.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off, size: 60, color: Colors.grey[300]),
                  SizedBox(height: 20),
                  Text(
                    'لا توجد لوحات',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'جرب بحثاً مختلفاً',
                    style: TextStyle(color: Colors.grey[400]),
                  ),
                ],
              ),
            )
                : Scrollbar(
              thumbVisibility: true,
              thickness: 6,
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                ),
                padding: EdgeInsets.all(15),
                itemCount: _filteredProducts.length,
                itemBuilder: (context, index) {
                  Product product = _filteredProducts[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailScreen(product: product),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
                              child: Stack(
                                children: [
                                  Image.asset(
                                    product.imagePath,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                  Positioned(
                                    top: 10,
                                    left: 10,
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.6),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        product.year,
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),

                                SizedBox(height: 5),

                                Text(
                                  product.artist,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),

                                SizedBox(height: 8),

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '\$${product.price.toStringAsFixed(2)}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF5D4037),
                                        fontSize: 16,
                                      ),
                                    ),

                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Color(0xFF5D4037).withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        product.size.split(' ')[0],
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Color(0xFF5D4037),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),

      // زر العودة السريع
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context);
        },
        backgroundColor: Color(0xFF5D4037),
        child: Icon(Icons.arrow_back),
        mini: true,
      ),
    );
  }

  void _showSortDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ترتيب حسب',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5D4037),
                ),
              ),

              SizedBox(height: 20),

              ...['الأحدث', 'الأعلى سعراً', 'الأقل سعراً', 'الأكثر شيوعاً'].map((option) {
                return ListTile(
                  leading: Radio(
                    value: option,
                    groupValue: _sortBy,
                    onChanged: (value) {
                      _sortProducts(value.toString());
                      Navigator.pop(context);
                    },
                    activeColor: Color(0xFF5D4037),
                  ),
                  title: Text(option),
                  onTap: () {
                    _sortProducts(option);
                    Navigator.pop(context);
                  },
                );
              }).toList(),

              SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'تصفية حسب',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5D4037),
                ),
              ),

              SizedBox(height: 20),

              ...['الكل', 'السنة', 'الفنان', 'المقاس'].map((option) {
                return ListTile(
                  leading: Radio(
                    value: option,
                    groupValue: _filterBy,
                    onChanged: (value) {
                      _filterProducts(value.toString());
                      Navigator.pop(context);
                    },
                    activeColor: Color(0xFF5D4037),
                  ),
                  title: Text(option),
                  onTap: () {
                    _filterProducts(option);
                    Navigator.pop(context);
                  },
                );
              }).toList(),

              SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}