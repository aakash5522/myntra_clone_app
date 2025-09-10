import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  String _selectedCategory = 'MEN';
  int _currentBannerIndex = 0;

  final List<String> categories = const [
    'MEN',
    'WOMEN',
    'KIDS',
    'HOME & LIVING',
    'BEAUTY',
  ];

  final List<String> bannerImages = const [
    'assets/images/banner_1.JPG',
    'assets/images/banner_2.JPG',
    'assets/images/banner_3.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(
            'assets/images/myntra_logo.png',
            width: 40,
            height: 40,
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
            onPressed: null, // Use null for a non-functional button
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
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category Tabs
            SizedBox(
              height: 50,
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
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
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
                          fontSize: 14,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),

            // Banner
            SizedBox(
              height: 180,
              child: PageView.builder(
                itemCount: bannerImages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentBannerIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        bannerImages[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),

            // Banner Indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                bannerImages.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentBannerIndex == index
                        ? const Color(0xFFFF3F6C)
                        : Colors.grey,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Categories Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Shop by Category',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF282C3F),
                    ),
                  ),
                  const SizedBox(height: 12),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 3,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    children: [
                      _buildCategoryItem('Men', 'assets/images/mens.JPEG'),
                      _buildCategoryItem('Women', 'assets/images/womens.JPEG'),
                      _buildCategoryItem('Kids', 'assets/images/kids.JPEG'),
                      _buildCategoryItem('Beauty', 'assets/images/beauty.JPEG'),
                      _buildCategoryItem('Home', 'assets/images/home.JPEG'),
                      _buildCategoryItem('Footwear', 'assets/images/shoes.JPG'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Products Section 1
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Deals of the Day',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF282C3F),
                ),
              ),
            ),
            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.7,
                children: [
                  _buildProductCard(
                    'Roadster',
                    'T-Shirt',
                    '₹399',
                    '₹999',
                    '60% OFF',
                    'assets/images/t-shirt.JPG',
                  ),
                  _buildProductCard(
                    'H&M',
                    'Dress',
                    '₹1599',
                    '₹1999',
                    '20% OFF',
                    'assets/images/dress.JPEG',
                  ),
                  _buildProductCard(
                    'Nike',
                    'Shoes',
                    '₹3499',
                    '₹4999',
                    '30% OFF',
                    'assets/images/nike.JPG',
                  ),
                  _buildProductCard(
                    'Levis',
                    'Jeans',
                    '₹1599',
                    '₹3199',
                    '50% OFF',
                    'assets/images/levis.JPEG',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Products Section 2
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Flat 50% Sale is Here',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF282C3F),
                ),
              ),
            ),
            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.7,
                children: [
                  _buildProductCard(
                    'Lamp',
                    'Home Decor',
                    '₹499',
                    '₹999',
                    '50% OFF',
                    'assets/images/lamp.JPEG',
                  ),
                  _buildProductCard(
                    'Ganpati Statue',
                    'ceremic',
                    '₹1299',
                    '₹2599',
                    '50% OFF',
                    'assets/images/ganpati.JPG',
                  ),
                  _buildProductCard(
                    'Addidas',
                    'Shoes',
                    '₹2999',
                    '₹4999',
                    '50% OFF',
                    'assets/images/addidas.JPEG',
                  ),
                  _buildProductCard(
                    'U.S Polo Assn.',
                    'Polo T-shirt',
                    '₹1599',
                    '₹3199',
                    '50% OFF',
                    'assets/images/polo.JPG',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Products Section 3
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Sponsored Brands',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF282C3F),
                ),
              ),
            ),
            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.7,
                children: [
                  _buildProductCard(
                    'Doctor Extra Soft',
                    'Flip Flops',
                    '₹617',
                    '₹1799',
                    'Rs.1182 OFF',
                    'assets/images/flipflops.JPG',
                  ),
                  _buildProductCard(
                    'Aurelia',
                    'Printed Duppatta',
                    '₹999',
                    '₹1499',
                    'Rs.499 OFF',
                    'assets/images/dupatta.JPG',
                  ),
                  _buildProductCard(
                    'Huda Beauty',
                    'Lipstick',
                    '₹1470',
                    '₹2100',
                    '30% OFF',
                    'assets/images/lipstick.JPG',
                  ),
                  _buildProductCard(
                    'Athlisis',
                    'Slim Fit T-shirt',
                    '₹575',
                    '₹1599',
                    '64% OFF',
                    'assets/images/slimfit.JPG',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Products Section 4
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Featured Brands',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF282C3F),
                ),
              ),
            ),
            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.7,
                children: [
                  _buildProductCard(
                    'Mufti',
                    'Skinny Fit Jeans',
                    '₹1393',
                    '₹3399',
                    '50% OFF',
                    'assets/images/skinny.JPEG',
                  ),
                  _buildProductCard(
                    'Mochi',
                    'Open Toe Flats',
                    '₹969',
                    '₹1490',
                    '34% OFF',
                    'assets/images/flats.JPEG',
                  ),
                  _buildProductCard(
                    'Home Decor Delights',
                    'Festive Decor',
                    '₹218',
                    '₹1998',
                    '89% OFF',
                    'assets/images/decor.JPEG',
                  ),
                  _buildProductCard(
                    'Puma',
                    'Unisex Wallet',
                    '₹919',
                    '₹1999',
                    '54% OFF',
                    'assets/images/wallet.JPEG',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFFFF3F6C),
        unselectedItemColor: Colors.grey[600],
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.apps), label: 'Categories'),
          BottomNavigationBarItem(
            icon: Icon(Icons.play_circle),
            label: 'Luxury',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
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

  Widget _buildProductCard(
    String name,
    String brand,
    String price,
    String originalPrice,
    String discount,
    String imagePath,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(8),
                  ),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
                const Positioned(
                  top: 8,
                  right: 8,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 12,
                    child: Icon(
                      Icons.favorite_border,
                      color: Colors.grey,
                      size: 16,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF3F6C),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      discount,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    brand,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF282C3F),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Text(
                        price,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF282C3F),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        originalPrice,
                        style: TextStyle(
                          fontSize: 12,
                          decoration: TextDecoration.lineThrough,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 14),
                      SizedBox(width: 2),
                      Text(
                        '4.2',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
