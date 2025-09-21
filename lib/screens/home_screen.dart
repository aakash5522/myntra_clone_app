import 'package:flutter/material.dart';
import 'dart:async';

import 'package:myntra_clone/widgets/bottom_navigation.dart';
import 'package:myntra_clone/widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  String _selectedCategory = 'MEN';
  int _currentBannerIndex = 0;
  late final PageController _bannerController;
  late final List<String> categories;
  late final List<String> bannerImages;
  Timer? _bannerTimer;

  @override
  void initState() {
    super.initState();
    categories = const [
      'MEN',
      'WOMEN',
      'KIDS',
      'HOME & LIVING',
      'BEAUTY',
    ];
    bannerImages = const [
      'assets/images/banner_1.jpg',
      'assets/images/banner_2.jpg',
      'assets/images/banner_3.png',
    ];
    _bannerController = PageController(initialPage: 0);
    _startBannerAutoSlide();
  }

  void _startBannerAutoSlide() {
    _bannerTimer?.cancel();
    _bannerTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_bannerController.hasClients) {
        int nextPage = (_currentBannerIndex + 1) % bannerImages.length;
        _bannerController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    final bannerHeight = screenHeight * 0.25;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(
            'assets/images/myntra_logo.png',
            width: screenWidth * 0.1,
            height: screenWidth * 0.1,
          ),
        ),
        title: const Text(
          'Myntra',
          style: TextStyle(
            color: Color.fromARGB(255, 0, 0, 0),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          IconButton(
            icon: Icon(Icons.search, color: Color(0xFF282C3F)),
            onPressed: null,
          ),
          IconButton(
            icon: Icon(Icons.favorite_border, color: Color(0xFF282C3F)),
            onPressed: null,
          ),
          IconButton(
            icon: Icon(
              Icons.shopping_bag_outlined,
              color: Color(0xFF282C3F),
            ),
            onPressed: null,
          ),
          IconButton(
            icon: Icon(Icons.person_outline, color: Color(0xFF282C3F)),
            onPressed: null,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Category Tabs
              SizedBox(
                height: screenHeight * 0.07,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final isSelected = category == _selectedCategory;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedCategory = category;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.05,
                          vertical: screenHeight * 0.015,
                        ),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: isSelected
                                  ? const Color(0xFFFF3F6C)
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                        ),
                        child: Text(
                          category,
                          style: TextStyle(
                            color: isSelected
                                ? const Color(0xFFFF3F6C)
                                : const Color(0xFF282C3F),
                            fontSize: screenWidth * 0.035,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: screenHeight * 0.01),

              // Banner
              SizedBox(
                height: bannerHeight,
                child: PageView.builder(
                  controller: _bannerController,
                  itemCount: bannerImages.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentBannerIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Container(
                      margin:
                          EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          bannerImages[index],
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: screenHeight * 0.01),

              // Banner indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  bannerImages.length,
                  (index) => Container(
                    margin:
                        EdgeInsets.symmetric(horizontal: screenWidth * 0.01),
                    width: screenWidth * 0.02,
                    height: screenWidth * 0.02,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentBannerIndex == index
                          ? const Color(0xFFFF3F6C)
                          : Colors.grey,
                    ),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),

              // Categories Grid
              Padding(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Shop by Category',
                      style: TextStyle(
                        fontSize: screenWidth * 0.05,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF282C3F),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.015),
                    SizedBox(
                      height: screenHeight * 0.3,
                      child: GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 3,
                        crossAxisSpacing: screenWidth * 0.04,
                        mainAxisSpacing: screenWidth * 0.04,
                        children: [
                          _buildCategoryItem('Men', 'assets/images/mens.jpeg'),
                          _buildCategoryItem(
                              'Women', 'assets/images/womens.jpeg'),
                          _buildCategoryItem('Kids', 'assets/images/kids.jpeg'),
                          _buildCategoryItem(
                              'Beauty', 'assets/images/beauty.jpeg'),
                          _buildCategoryItem('Home', 'assets/images/home.jpeg'),
                          _buildCategoryItem(
                              'Footwear', 'assets/images/shoes.jpg'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.02),

              // Product sections
              _buildProductSection(
                'Deals of the Day',
                [
                  [
                    'Roadster',
                    'T-Shirt',
                    '₹399',
                    '₹999',
                    '60% OFF',
                    'assets/images/t-shirt.jpg'
                  ],
                  [
                    'H&M',
                    'Dress',
                    '₹1599',
                    '₹1999',
                    '20% OFF',
                    'assets/images/dress.jpeg'
                  ],
                  [
                    'Nike',
                    'Shoes',
                    '₹3499',
                    '₹4999',
                    '30% OFF',
                    'assets/images/nike.jpg'
                  ],
                  [
                    'Levis',
                    'Jeans',
                    '₹1599',
                    '₹3199',
                    '50% OFF',
                    'assets/images/levis.jpeg'
                  ],
                ],
                screenWidth,
                screenHeight,
              ),
              SizedBox(height: screenHeight * 0.02),

              _buildProductSection(
                'Flat 50% Sale is Here',
                [
                  [
                    'Lamp',
                    'Home Decor',
                    '₹499',
                    '₹999',
                    '50% OFF',
                    'assets/images/lamp.jpeg'
                  ],
                  [
                    'Ganpati Statue',
                    'ceramic',
                    '₹1299',
                    '₹2599',
                    '50% OFF',
                    'assets/images/ganpati.jpg'
                  ],
                  [
                    'Adidas',
                    'Shoes',
                    '₹2999',
                    '₹4999',
                    '50% OFF',
                    'assets/images/addidas.jpeg'
                  ],
                  [
                    'U.S Polo Assn.',
                    'Polo T-shirt',
                    '₹1599',
                    '₹3199',
                    '50% OFF',
                    'assets/images/polo.jpg'
                  ],
                ],
                screenWidth,
                screenHeight,
              ),
              SizedBox(height: screenHeight * 0.02),

              _buildProductSection(
                'Sponsored Brands',
                [
                  [
                    'Doctor Extra Soft',
                    'Flip Flops',
                    '₹617',
                    '₹1799',
                    'Rs.1182 OFF',
                    'assets/images/flipflops.jpg'
                  ],
                  [
                    'Aurelia',
                    'Printed Dupatta',
                    '₹999',
                    '₹1499',
                    'Rs.499 OFF',
                    'assets/images/dupatta.jpg'
                  ],
                  [
                    'Huda Beauty',
                    'Lipstick',
                    '₹1470',
                    '₹2100',
                    '30% OFF',
                    'assets/images/lipstick.jpg'
                  ],
                  [
                    'Athlisis',
                    'Slim Fit T-shirt',
                    '₹575',
                    '₹1599',
                    '64% OFF',
                    'assets/images/slimfit.jpg'
                  ],
                ],
                screenWidth,
                screenHeight,
              ),
              SizedBox(height: screenHeight * 0.02),

              _buildProductSection(
                'Featured Brands',
                [
                  [
                    'Mufti',
                    'Skinny Fit Jeans',
                    '₹1393',
                    '₹3399',
                    '50% OFF',
                    'assets/images/skinny.jpeg'
                  ],
                  [
                    'Mochi',
                    'Open Toe Flats',
                    '₹969',
                    '₹1490',
                    '34% OFF',
                    'assets/images/flats.jpeg'
                  ],
                  [
                    'Home Decor Delights',
                    'Festive Decor',
                    '₹218',
                    '₹1998',
                    '89% OFF',
                    'assets/images/decor.jpeg'
                  ],
                  [
                    'Puma',
                    'Unisex Wallet',
                    '₹919',
                    '₹1999',
                    '54% OFF',
                    'assets/images/wallet.jpeg'
                  ],
                ],
                screenWidth,
                screenHeight,
              ),
              SizedBox(height: screenHeight * 0.02),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildCategoryItem(String name, String imagePath) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: const BoxDecoration(shape: BoxShape.circle),
          child: ClipOval(child: Image.asset(imagePath, fit: BoxFit.cover)),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF282C3F),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildProductSection(
    String sectionTitle,
    List<List<String>> products,
    double screenWidth,
    double screenHeight,
  ) {
    final productCardHeight = screenHeight * 0.38;
    const crossAxisCount = 2;
    final itemCount = products.length;
    final rowCount = (itemCount / crossAxisCount).ceil();

    final gridHeight = rowCount * productCardHeight + (rowCount - 1) * 12;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(sectionTitle,
              style: TextStyle(
                fontSize: screenWidth * 0.05,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF282C3F),
              )),
          SizedBox(height: screenHeight * 0.015),
          SizedBox(
            height: gridHeight,
            child: GridView.count(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: screenWidth * 0.03,
              mainAxisSpacing: screenWidth * 0.03,
              childAspectRatio: 0.7,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: products
                  .map(
                    (p) => ProductCard(
                      brand: p[0],
                      name: p[1],
                      price: p[2],
                      originalPrice: p[3],
                      discount: p[4],
                      imagePath: p[5],
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
