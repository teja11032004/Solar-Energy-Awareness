import 'package:flutter/material.dart';
import '../models/vendor_model.dart';
import 'vendor_details_screen.dart';

class VendorLocatorScreen extends StatefulWidget {
  const VendorLocatorScreen({super.key});

  @override
  State<VendorLocatorScreen> createState() => _VendorLocatorScreenState();
}

class _VendorLocatorScreenState extends State<VendorLocatorScreen> {
  bool _isMapView = true;
  String _selectedFilter = 'All';

  final List<String> _filters = ['All', 'Verified✓', 'Solar Pumps', 'Installation', 'Maintenance'];

  List<Vendor> get _filteredVendors {
    if (_selectedFilter == 'All') return dummyVendors;
    if (_selectedFilter == 'Verified✓') return dummyVendors.where((v) => v.isVerified).toList();
    return dummyVendors.where((v) => v.tags.contains(_selectedFilter)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildFilters(),
            Expanded(
              child: _isMapView ? _buildMapView() : _buildListView(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Color(0xFFFF8A00),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Icon(Icons.location_on, color: Color(0xFFE91E63), size: 24),
                  SizedBox(width: 8),
                  Text(
                    'Solar Vendor Locator',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('EN | తె', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Find trusted solar pump vendors near you',
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
          const SizedBox(height: 16),
          // Search Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const TextField(
              decoration: InputDecoration(
                icon: Icon(Icons.search, color: Colors.grey),
                hintText: 'Search vendors near you...',
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Toggle map/list
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () => setState(() => _isMapView = true),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: _isMapView ? Colors.white : Colors.transparent,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.map_outlined, size: 18, color: _isMapView ? const Color(0xFFFF8A00) : Colors.white),
                        const SizedBox(width: 4),
                        Text('Map View', style: TextStyle(color: _isMapView ? const Color(0xFFFF8A00) : Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => setState(() => _isMapView = false),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: !_isMapView ? Colors.white : Colors.transparent,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.list, size: 18, color: !_isMapView ? const Color(0xFFFF8A00) : Colors.white),
                        const SizedBox(width: 4),
                        Text('List View', style: TextStyle(color: !_isMapView ? const Color(0xFFFF8A00) : Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Container(
      color: const Color(0xFFF6F7FB),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: _filters.map((filter) {
            bool isSelected = _selectedFilter == filter;
            return Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: ChoiceChip(
                label: Text(filter, style: TextStyle(color: isSelected ? Colors.white : Colors.grey[700], fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
                selected: isSelected,
                onSelected: (selected) {
                  if (selected) setState(() => _selectedFilter = filter);
                },
                backgroundColor: Colors.white,
                selectedColor: const Color(0xFFFF8A00),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: isSelected ? Colors.transparent : Colors.grey[300]!),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildMapView() {
    // Return a mocked map background grid with pins since we don't have google_maps_flutter ready.
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: const Color(0xFFFFFDF5),
          child: Stack(
            children: [
              // Mock Grid
              CustomPaint(
                size: const Size(double.infinity, double.infinity),
                painter: _GridPainter(),
              ),
              // Pins
              ..._filteredVendors.map((v) {
                // Determine mock position
                double left = v.lng == 79.60 ? 80.0 : (v.lng == 79.62 ? 180.0 : (v.lng == 79.64 ? 250.0 : 130.0));
                double top = v.lat == 17.98 ? 150.0 : (v.lat == 18.00 ? 220.0 : (v.lat == 18.02 ? 120.0 : 300.0));
                Color color = v.initials == 'SS' || v.initials == 'SK' ? const Color(0xFFFF8A00) : (v.initials == 'GE' ? const Color(0xFF4CAF50) : const Color(0xFF2196F3));
                
                return Positioned(
                  left: left,
                  top: top,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => VendorDetailsScreen(vendor: v)));
                    },
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 45,
                              height: 45,
                              decoration: BoxDecoration(
                                color: color,
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 2),
                                boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2))],
                              ),
                              child: Center(
                                child: Text(v.initials, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                              ),
                            ),
                            Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(color: color, shape: BoxShape.rectangle, border: Border.all(color: Colors.white, width: 1)),
                              transform: Matrix4.rotationZ(0.785398)..translate(-5.0, -10.0),
                            ),
                          ],
                        ),
                        if (v.isVerified)
                          Positioned(
                            top: -2,
                            right: -2,
                            child: Container(
                              decoration: const BoxDecoration(color: Color(0xFF4CAF50), shape: BoxShape.circle),
                              child: const Icon(Icons.check, color: Colors.white, size: 12),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }),
              // Map controls
              Positioned(
                right: 16,
                top: 16,
                child: Column(
                  children: [
                    _buildMapControlButton(Icons.add),
                    const SizedBox(height: 8),
                    _buildMapControlButton(Icons.remove),
                    const SizedBox(height: 16),
                    _buildMapControlButton(Icons.my_location, color: const Color(0xFF2196F3)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMapControlButton(IconData icon, {Color color = Colors.black87}) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }

  Widget _buildListView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${_filteredVendors.length} Vendors Found', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Row(
                children: const [
                  Icon(Icons.filter_list, color: Color(0xFFFF8A00), size: 18),
                  SizedBox(width: 4),
                  Text('Sort', style: TextStyle(color: Color(0xFFFF8A00), fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _filteredVendors.length,
            itemBuilder: (context, index) {
              final vendor = _filteredVendors[index];
              return _buildVendorCard(vendor);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildVendorCard(Vendor v) {
    Color avatarColor = v.initials == 'SS' || v.initials == 'SK' ? const Color(0xFFFF8A00) : (v.initials == 'GE' ? const Color(0xFF4CAF50) : const Color(0xFF2196F3));

    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: avatarColor,
                      child: Text(v.initials, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                    ),
                    if (v.isVerified)
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF4CAF50),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(Icons.check, color: Colors.white, size: 14),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: Text(v.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, height: 1.2))),
                          if (v.isVerified)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(12)),
                              child: Row(
                                children: const [
                                  Text('Verified', style: TextStyle(color: Color(0xFF2E7D32), fontSize: 10, fontWeight: FontWeight.bold)),
                                  Icon(Icons.check, color: Color(0xFF2E7D32), size: 10),
                                ],
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Row(
                            children: List.generate(5, (index) => Icon(
                              index < v.rating.floor() ? Icons.star : (index < v.rating ? Icons.star_half : Icons.star_border),
                              color: const Color(0xFFFFC107),
                              size: 14,
                            )),
                          ),
                          const SizedBox(width: 4),
                          Text(v.rating.toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                          const SizedBox(width: 4),
                          Text('(${v.reviewsCount})', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, color: Color(0xFFFF8A00), size: 14),
                          const SizedBox(width: 4),
                          Text('${v.distance} km away', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ...v.tags.take(3).map((tag) => _buildTag(tag)),
                if (v.tags.length > 3)
                  _buildTag('+${v.tags.length - 3} more'),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12.0),
              child: Divider(height: 1),
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF8A00),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.phone_outlined, color: Colors.white, size: 18),
                    label: const Text('Call', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2E7D32),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.chat_bubble_outline, color: Colors.white, size: 18),
                    label: const Text('Chat', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      side: const BorderSide(color: Colors.grey),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => VendorDetailsScreen(vendor: v)));
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text('Details', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
                        Icon(Icons.chevron_right, color: Colors.black87, size: 18),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(label, style: const TextStyle(fontSize: 11, color: Colors.black87)),
    );
  }
}

// Background painter to mimic the grid lines from the screenshot
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x10000000)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    const double gridSize = 30.0;

    for (double i = 0; i < size.width; i += gridSize) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += gridSize) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
