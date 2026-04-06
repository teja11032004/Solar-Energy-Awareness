import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/colors.dart';
import 'vendor_locator_screen.dart';
import 'community_forum_screen.dart';
import 'events_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _HomeScaffold();
  }
}

class _HomeScaffold extends StatefulWidget {
  const _HomeScaffold();

  @override
  State<_HomeScaffold> createState() => _HomeScaffoldState();
}

class _HomeScaffoldState extends State<_HomeScaffold> {
  int _currentIndex = 0;

  List<MenuItemData> get _items => <MenuItemData>[
    MenuItemData(
        label: 'Knowledge Hub',
        iconData: Icons.menu_book_rounded,
        circleColor: const Color(0xFF1E88E5),
        onTap: (context) => Navigator.pushNamed(context, '/knowledgehub')),
    MenuItemData(
        label: 'Savings Calculator',
        iconData: Icons.calculate_rounded,
        circleColor: const Color(0xFFE53935),
        onTap: (context) => Navigator.pushNamed(context, '/solar')),
    MenuItemData(
        label: 'Govt Schemes',
        iconData: Icons.account_balance_rounded,
        circleColor: const Color(0xFF8E24AA),
        onTap: (context) => Navigator.pushNamed(context, '/schemes')),
    MenuItemData(
        label: 'Find Vendors',
        iconData: Icons.location_on_rounded,
        circleColor: const Color(0xFFFB8C00),
        onTap: (context) => setState(() => _currentIndex = 1)),
    MenuItemData(
        label: 'Community',
        iconData: Icons.chat_bubble_rounded,
        circleColor: const Color(0xFF43A047),
        onTap: (context) => Navigator.push(context, MaterialPageRoute(builder: (_) => const CommunityForumScreen()))),
    MenuItemData(
        label:'Events',
        iconData: Icons.event_rounded,
        circleColor: const Color(0xFF283593),
        onTap: (context) => Navigator.push(context, MaterialPageRoute(builder: (_) => const EventsScreen()))),
    MenuItemData(
        label: 'Find Vector',
        iconData: Icons.search_rounded,
        circleColor: const Color(0xFF1E88E5),
        onTap: (context) => Navigator.push(context, MaterialPageRoute(builder: (_) => const FindVectorPage()))),
  ];

  List<Widget> get _pages => <Widget>[
    _buildHomeView(context),
    const VendorLocatorScreen(),
    const Center(child: Text('Saved Items')),
    const Center(child: Text('Profile')),
  ];

  PreferredSizeWidget? _buildAppBar() {
    if (_currentIndex != 0) return null;

    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: <Color>[AppColors.primaryColor, Color(0xFFFFD54F)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
      titleSpacing: 16,
      title: Row(
        children: <Widget>[
          const Expanded(
            child: Text(
              'Hello, Ramesh! 👋',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(999),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Text(
              'EN',
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: _buildAppBar(),
      body: _pages[_currentIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.primaryColor,
          unselectedItemColor: Colors.grey,
          currentIndex: _currentIndex,
          onTap: (int idx) {
            setState(() {
              _currentIndex = idx;
            });
          },
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
                icon: Icon(Icons.location_on_outlined), activeIcon: Icon(Icons.location_on), label: 'Vendors'),
            BottomNavigationBarItem(
                icon: Icon(Icons.bookmark_border), activeIcon: Icon(Icons.bookmark), label: 'Saved'),
            BottomNavigationBarItem(
                icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeView(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final int crossAxisCount = screenWidth > 900 ? 4 : (screenWidth > 600 ? 3 : 2);
    
    final double iconSize;
    final double avatarRadius;
    if (screenWidth > 900) {
      iconSize = 48;
      avatarRadius = 52;
    } else if (screenWidth > 600) {
      iconSize = 32;
      avatarRadius = 36;
    } else {
      iconSize = 24;
      avatarRadius = 28;
    }

    return CustomScrollView(
      slivers: <Widget>[
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: _SavingsCard(savingsAmount: '₹4,200'),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1,
            ),
            delegate: SliverChildBuilderDelegate(
              (BuildContext context, int index) {
                return MenuCard(
                  item: _items[index],
                  iconSize: iconSize,
                  avatarRadius: avatarRadius,
                  onTap: () => _items[index].onTap?.call(context),
                );
              },
              childCount: _items.length,
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 16)),
      ],
    );
  }
}

class FindVectorPage extends StatefulWidget {
  const FindVectorPage({super.key});

  @override
  State<FindVectorPage> createState() => _FindVectorPageState();
}

enum _SearchState { initial, loading, success, empty, error }

class _FindVectorPageState extends State<FindVectorPage> {
  _SearchState _searchState = _SearchState.initial;
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    
    if (query.isEmpty) {
      setState(() {
        _searchState = _SearchState.initial;
      });
      return;
    }

    setState(() {
      _searchState = _SearchState.loading;
    });

    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (!mounted) return;

      // Simulate API call
      if (query == 'empty') {
        setState(() {
          _searchState = _SearchState.empty;
        });
      } else if (query == 'error') {
        setState(() {
          _searchState = _SearchState.error;
        });
      } else {
        setState(() {
          _searchState = _SearchState.success;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Vector'),
        backgroundColor: AppColors.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Enter vector name or keyword',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(width: 1, color: Color(0xFFE0E0E0)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(width: 2, color: AppColors.primaryColor),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _buildBody(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    switch (_searchState) {
      case _SearchState.initial:
        return const Center(child: Text('Enter a search term to begin.'));
      case _SearchState.loading:
        return const Center(child: CircularProgressIndicator());
      case _SearchState.success:
        return _buildResultsList();
      case _SearchState.empty:
        return const Center(child: Text('No results found.'));
      case _SearchState.error:
        return const Center(child: Text('An error occurred.'));
    }
  }

  Widget _buildResultsList() {
    final List<Vector> mockVectors = [
      Vector(name: 'Vector A', description: 'This is a description for Vector A'),
      Vector(name: 'Vector B', description: 'This is a description for Vector B'),
      Vector(name: 'Vector C', description: 'This is a description for Vector C'),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 600) {
          return GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemCount: mockVectors.length,
            itemBuilder: (context, index) {
              return _VectorCard(vector: mockVectors[index]);
            },
          );
        } else {
          return ListView.builder(
            itemCount: mockVectors.length,
            itemBuilder: (context, index) {
              return _VectorCard(vector: mockVectors[index]);
            },
          );
        }
      },
    );
  }
}

class Vector {
  const Vector({required this.name, required this.description});

  final String name;
  final String description;
}

class _VectorCard extends StatelessWidget {
  const _VectorCard({required this.vector});

  final Vector vector;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(vector.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(vector.description),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerRight,
              child: Semantics(
                label: 'View details for ${vector.name}',
                button: true,
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('View'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class _SavingsCard extends StatelessWidget {
  final String savingsAmount;

  const _SavingsCard({required this.savingsAmount});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.solarGreen,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Potential Monthly Savings',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              savingsAmount,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w800,
                height: 1.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuItemData {
  const MenuItemData({
    required this.label,
    required this.iconData,
    required this.circleColor,
    this.onTap,
  });

  final String label;
  final IconData iconData;
  final Color circleColor;
  final void Function(BuildContext context)? onTap;
}

class MenuCard extends StatefulWidget {
  const MenuCard({
    super.key,
    required this.item,
    this.onTap,
    this.iconSize = 28,
    required this.avatarRadius,
  });

  final MenuItemData item;
  final VoidCallback? onTap;
  final double iconSize;
  final double avatarRadius;

  @override
  State<MenuCard> createState() => _MenuCardState();
}

class _MenuCardState extends State<MenuCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Semantics(
      label: widget.item.label,
      hint: 'Tap to open ${widget.item.label} section',
      button: true,
      excludeSemantics: true,
      child: Tooltip(
        message: widget.item.label,
        child: AnimatedScale(
          scale: _isHovered ? 1.05 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: Material(
            color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            elevation: _isHovered ? 8 : 0,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: widget.onTap,
              onHover: (bool hover) {
                setState(() {
                  _isHovered = hover;
                });
              },
              splashColor: widget.item.circleColor.withValues(alpha: 0.1),
              highlightColor: widget.item.circleColor.withValues(alpha: 0.05),
              child: Ink(
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                  border: Border.all(
                    color: isDark ? const Color(0xFF333333) : const Color(0xFFF0F0F0),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    CircleAvatar(
                      radius: widget.avatarRadius,
                      backgroundColor: widget.item.circleColor,
                      child: Icon(
                        widget.item.iconData,
                        color: Colors.white,
                        size: widget.iconSize,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        widget.item.label,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white : const Color(0xFF212121),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
