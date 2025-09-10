import 'package:flutter/material.dart';

class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  @override
  _CustomAppBarState createState() => _CustomAppBarState();

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class _CustomAppBarState extends State<CustomAppBar> {
  TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      leading: Padding(
        padding: EdgeInsets.all(12),
        child: Text(
          'M',
          style: TextStyle(
            color: Color(0xFFFF3F6C),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      title: _isSearching ? _buildSearchField() : _buildLogo(),
      actions: [
        if (!_isSearching)
          IconButton(
            icon: Icon(Icons.search, color: Color(0xFF282C3F)),
            onPressed: () {
              setState(() {
                _isSearching = true;
              });
            },
          ),
        IconButton(
          icon: Icon(Icons.favorite_border, color: Color(0xFF282C3F)),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(Icons.shopping_bag_outlined, color: Color(0xFF282C3F)),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(Icons.person_outline, color: Color(0xFF282C3F)),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildLogo() {
    return Text(
      'Myntra',
      style: TextStyle(
        color: Color(0xFFFF3F6C),
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      autofocus: true,
      decoration: InputDecoration(
        hintText: 'Search for brands & products',
        border: InputBorder.none,
        hintStyle: TextStyle(color: Colors.grey[600]),
        suffixIcon: IconButton(
          icon: Icon(Icons.clear, color: Colors.grey[600]),
          onPressed: () {
            setState(() {
              _isSearching = false;
              _searchController.clear();
            });
          },
        ),
      ),
      style: TextStyle(color: Color(0xFF282C3F), fontSize: 16),
    );
  }
}
