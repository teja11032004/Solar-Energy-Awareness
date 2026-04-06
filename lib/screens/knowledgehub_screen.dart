import 'package:flutter/material.dart';

class KnowledgeHubPage extends StatefulWidget {
  const KnowledgeHubPage({super.key});

  @override
  State<KnowledgeHubPage> createState() => _KnowledgeHubPageState();
}

class _KnowledgeHubPageState extends State<KnowledgeHubPage>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _selectedNavIndex = 0;
  String _selectedFilter = 'All';
  String _searchQuery = '';
  final Set<int> _savedArticles = {};

  late List<Map<String, dynamic>> _allArticles;
  late List<Map<String, dynamic>> _filteredArticles;
  late List<Map<String, dynamic>> _videos;
  late List<Map<String, dynamic>> _infographics;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _allArticles = _getArticleData();
    _videos = _getVideoData();
    _infographics = _getInfographicData();
    _filteredArticles = List.from(_allArticles);
  }

  void _applyFilters() {
    setState(() {
      var articles = _allArticles;

      if (_searchQuery.isNotEmpty) {
        articles = articles.where((article) =>
            article['title'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
            article['excerpt'].toLowerCase().contains(_searchQuery.toLowerCase())
        ).toList();
      }

      if (_selectedFilter != 'All') {
        articles = articles.where((article) =>
            article['category'] == _selectedFilter
        ).toList();
      }

      _filteredArticles = articles;
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Custom App Bar
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFf39c12), Color(0xFFf1c40f)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0x4Df39c12),
                  offset: Offset(0, 2),
                  blurRadius: 10,
                ),
              ],
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back, color: Colors.white),
                        ),
                        const Text(
                          '📚 Knowledge Hub',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'EN | తె',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Tab Bar
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              indicatorColor: const Color(0xFFf39c12),
              indicatorWeight: 3,
              labelColor: const Color(0xFFf39c12),
              unselectedLabelColor: const Color(0xFF95a5a6),
              labelStyle: const TextStyle(fontWeight: FontWeight.w600),
              tabs: const [
                Tab(text: 'Articles'),
                Tab(text: 'Videos'),
                Tab(text: 'Infographics'),
              ],
            ),
          ),

          // Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildArticlesTab(),
                _buildVideosTab(),
                _buildInfographicsTab(),
              ],
            ),
          ),

          // Bottom Navigation
          _buildBottomNavigation(),
        ],
      ),
    );
  }

  Widget _buildArticlesTab() {
    return Column(
      children: [
        // Search and Filter Section
        Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Search Bar
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFf8f9fa),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: const Color(0xFFecf0f1), width: 2),
                ),
                child: TextField(
                  onChanged: (value) {
                    _searchQuery = value;
                    _applyFilters();
                  },
                  decoration: const InputDecoration(
                    hintText: 'Search articles...',
                    prefixIcon: Icon(Icons.search, color: Color(0xFF7f8c8d)),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // Filter Chips
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    'All',
                    'Solar Pumps',
                    'Irrigation',
                    'Storage',
                    'Subsidies'
                  ].map((filter) => _buildFilterChip(filter)).toList(),
                ),
              ),
            ],
          ),
        ),

        // Articles List
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _filteredArticles.length,
            itemBuilder: (context, index) {
              final article = _filteredArticles[index];
              return _buildArticleCard(article, index);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildVideosTab() {
    return Column(
      children: [
        // Search Bar for Videos
        Container(
          padding: const EdgeInsets.all(20),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFf8f9fa),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: const Color(0xFFecf0f1), width: 2),
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Search videos...',
                prefixIcon: Icon(Icons.search, color: Color(0xFF7f8c8d)),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              ),
            ),
          ),
        ),

        // Videos List
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _videos.length,
            itemBuilder: (context, index) {
              final video = _videos[index];
              return _buildVideoCard(video);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildInfographicsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: _infographics.length,
      itemBuilder: (context, index) {
        final infographic = _infographics[index];
        return _buildInfographicCard(infographic);
      },
    );
  }

  Widget _buildFilterChip(String filter) {
    final isSelected = _selectedFilter == filter;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(filter),
        selected: isSelected,
        onSelected: (selected) {
          _selectedFilter = filter;
          _applyFilters();
        },
        backgroundColor: const Color(0xFFecf0f1),
        selectedColor: const Color(0xFFf39c12),
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : const Color(0xFF7f8c8d),
          fontSize: 12,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
      ),
    );
  }

  Widget _buildArticleCard(Map<String, dynamic> article, int index) {
    final isSaved = _savedArticles.contains(index);

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 3),
            blurRadius: 15,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Article Image
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: article['colors'],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Text(
                    article['icon'],
                    style: const TextStyle(fontSize: 40),
                  ),
                ),
                if (article['badge'] != null)
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        article['badge'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Article Content
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article['title'],
                  style: const TextStyle(
                    color: Color(0xFF2c3e50),
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  article['excerpt'],
                  style: const TextStyle(
                    color: Color(0xFF7f8c8d),
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.access_time, size: 12, color: Color(0xFF95a5a6)),
                        const SizedBox(width: 5),
                        Text(
                          '${article['readTime']} min read',
                          style: const TextStyle(
                            color: Color(0xFF95a5a6),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          if (isSaved) {
                            _savedArticles.remove(index);
                          } else {
                            _savedArticles.add(index);
                          }
                        });
                      },
                      child: Icon(
                        isSaved ? Icons.bookmark : Icons.bookmark_border,
                        color: isSaved ? const Color(0xFFf39c12) : const Color(0xFF95a5a6),
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoCard(Map<String, dynamic> video) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 3),
            blurRadius: 15,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Video Thumbnail
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: video['colors'],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Text(
                    video['icon'],
                    style: const TextStyle(fontSize: 48),
                  ),
                ),
                // Play Button
                Center(
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Icon(
                      Icons.play_arrow,
                      color: video['colors'][0],
                      size: 30,
                    ),
                  ),
                ),
                // Duration
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      video['duration'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Video Content
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  video['title'],
                  style: const TextStyle(
                    color: Color(0xFF2c3e50),
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  video['description'],
                  style: const TextStyle(
                    color: Color(0xFF7f8c8d),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '👁️ ${video['views']} views',
                      style: const TextStyle(
                        color: Color(0xFF95a5a6),
                        fontSize: 11,
                      ),
                    ),
                    Text(
                      '👍 ${video['likes']} likes',
                      style: const TextStyle(
                        color: Color(0xFF95a5a6),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfographicCard(Map<String, dynamic> infographic) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 3),
            blurRadius: 15,
          ),
        ],
      ),
      child: Column(
        children: [
          // Infographic Visual
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: infographic['colors'],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                infographic['icon'],
                style: const TextStyle(fontSize: 50),
              ),
            ),
          ),
          const SizedBox(height: 15),

          // Content
          Text(
            infographic['title'],
            style: const TextStyle(
              color: Color(0xFF2c3e50),
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            infographic['subtitle'],
            style: const TextStyle(
              color: Color(0xFF7f8c8d),
              fontSize: 13,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFf39c12),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'View Full',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFf39c12),
                    side: const BorderSide(color: Color(0xFFf39c12), width: 2),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Download',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: Color(0xFF2c3e50),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(0, '🏠', 'Home'),
          _buildNavItem(1, '💬', 'Forum'),
          _buildNavItem(2, '💾', 'Saved'),
          _buildNavItem(3, '👤', 'Profile'),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, String icon, String label) {
    final isSelected = _selectedNavIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedNavIndex = index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            icon,
            style: TextStyle(
              fontSize: 20,
              color: isSelected ? const Color(0xFFf39c12) : const Color(0xFF95a5a6),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isSelected ? const Color(0xFFf39c12) : const Color(0xFF95a5a6),
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getArticleData() {
    return [
      {
        'title': 'Solar Water Pumps: Complete Guide for Farmers',
        'excerpt': 'Learn how solar water pumps can reduce your electricity costs by 90% while providing reliable irrigation...',
        'readTime': 5,
        'category': 'Solar Pumps',
        'colors': [const Color(0xFF3498db), const Color(0xFF2ecc71)],
        'icon': '💧⚡',
        'badge': 'Featured',
      },
      {
        'title': 'Government Subsidies: How to Apply for PM-KUSUM',
        'excerpt': 'Step-by-step guide to apply for government solar subsidies and get up to 60% funding for your solar setup...',
        'readTime': 7,
        'category': 'Subsidies',
        'colors': [const Color(0xFFe67e22), const Color(0xFFf39c12)],
        'icon': '🏛️💰',
        'badge': null,
      },
      {
        'title': 'Success Story: Ravi\'s Journey to Solar Farming',
        'excerpt': 'How farmer Ravi from Karnataka increased his crop yield by 40% and reduced costs with solar irrigation...',
        'readTime': 4,
        'category': 'All',
        'colors': [const Color(0xFF27ae60), const Color(0xFF2ecc71)],
        'icon': '🌱☀️',
        'badge': null,
      },
      {
        'title': 'Solar Panel Maintenance: Seasonal Care Tips',
        'excerpt': 'Essential maintenance checklist to keep your solar panels working efficiently throughout the year...',
        'readTime': 6,
        'category': 'All',
        'colors': [const Color(0xFF9b59b6), const Color(0xFF8e44ad)],
        'icon': '🔧⚙️',
        'badge': null,
      },
      {
        'title': 'Solar Cold Storage Solutions for Farmers',
        'excerpt': 'Preserve your harvest longer with solar-powered cold storage systems. Reduce post-harvest losses significantly...',
        'readTime': 8,
        'category': 'Storage',
        'colors': [const Color(0xFF1abc9c), const Color(0xFF16a085)],
        'icon': '❄️📦',
        'badge': null,
      },
    ];
  }

  List<Map<String, dynamic>> _getVideoData() {
    return [
      {
        'title': 'How to Install Solar Water Pump - Complete Tutorial',
        'description': 'Watch our expert demonstrate the complete installation process of a 5HP solar water pump system...',
        'duration': '12:34',
        'views': '45K',
        'likes': '2.1K',
        'colors': [const Color(0xFFe74c3c), const Color(0xFFc0392b)],
        'icon': '🎥💧',
      },
      {
        'title': 'Solar vs Traditional Pumps - Cost Comparison',
        'description': 'Detailed analysis of operational costs, maintenance, and long-term benefits of solar pumps...',
        'duration': '8:45',
        'views': '32K',
        'likes': '1.8K',
        'colors': [const Color(0xFFf39c12), const Color(0xFFe67e22)],
        'icon': '📊💰',
      },
      {
        'title': 'Farmer\'s Testimonial: My Solar Journey',
        'description': 'Meet Ramesh from Andhra Pradesh who shares his 2-year experience with solar irrigation...',
        'duration': '15:20',
        'views': '28K',
        'likes': '1.5K',
        'colors': [const Color(0xFF27ae60), const Color(0xFF2ecc71)],
        'icon': '🌾☀️',
      },
    ];
  }

  List<Map<String, dynamic>> _getInfographicData() {
    return [
      {
        'title': 'Solar Pump Benefits at a Glance',
        'subtitle': 'Visual breakdown of cost savings, environmental impact, and efficiency gains',
        'colors': [const Color(0xFF9b59b6), const Color(0xFF8e44ad)],
        'icon': '📊💡',
      },
      {
        'title': 'Government Schemes Flowchart',
        'subtitle': 'Step-by-step application process for all major solar subsidies',
        'colors': [const Color(0xFFe74c3c), const Color(0xFFc0392b)],
        'icon': '🏛️📋',
      },
      {
        'title': 'Maintenance Calendar',
        'subtitle': 'Monthly checklist for optimal solar panel performance',
        'colors': [const Color(0xFFf39c12), const Color(0xFFe67e22)],
        'icon': '🔧⚙️',
      },
      {
        'title': 'Environmental Impact Calculator',
        'subtitle': 'See how much CO2 you save with solar energy adoption',
        'colors': [const Color(0xFF1abc9c), const Color(0xFF16a085)],
        'icon': '🌍♻️',
      },
    ];
  }
}