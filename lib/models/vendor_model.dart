class Vendor {
  final String id;
  final String name;
  final String initials;
  final bool isVerified;
  final double rating;
  final int reviewsCount;
  final double distance;
  final List<String> tags;
  final int yearsOfExperience;
  final int projectsCompleted;
  final String description;
  final List<String> certifications;
  final List<String> services;
  final String phone;
  final String email;
  final String address;
  final String hours;
  final List<Review> reviews;
  final double lat; // For map
  final double lng; // For map

  Vendor({
    required this.id,
    required this.name,
    required this.initials,
    required this.isVerified,
    required this.rating,
    required this.reviewsCount,
    required this.distance,
    required this.tags,
    required this.yearsOfExperience,
    required this.projectsCompleted,
    required this.description,
    required this.certifications,
    required this.services,
    required this.phone,
    required this.email,
    required this.address,
    required this.hours,
    required this.reviews,
    required this.lat,
    required this.lng,
  });
}

class Review {
  final String authorName;
  final double rating;
  final String timeAgo;
  final String text;

  Review({
    required this.authorName,
    required this.rating,
    required this.timeAgo,
    required this.text,
  });
}

// Dummy Data matching screenshots
final List<Vendor> dummyVendors = [
  Vendor(
    id: 'v1',
    name: 'SunPower Solar Solutions',
    initials: 'SS',
    isVerified: true,
    rating: 4.8,
    reviewsCount: 124,
    distance: 2.5,
    tags: ['Solar Pumps', 'Installation', 'Maintenance', 'Battery Systems', 'Consultation'],
    yearsOfExperience: 8,
    projectsCompleted: 450,
    description: 'Leading solar pump solutions provider serving farmers across Telangana. Specializing in high-efficiency solar water pumping systems with comprehensive after-sales support.',
    certifications: ['MNRE Certified', 'ISO 9001:2015', 'BIS Approved'],
    services: ['Solar Pumps', 'Installation', 'Maintenance', '24/7 Support', 'Battery Systems', 'Consultation'],
    phone: '+91 98765 43210',
    email: 'info@sunpowersolar.in',
    address: 'Plot 12, Industrial Area, Warangal, Telangana',
    hours: 'Mon-Sat: 9AM - 6PM',
    lat: 17.98,
    lng: 79.60,
    reviews: [
      Review(
        authorName: 'Rajesh Kumar',
        rating: 5.0,
        timeAgo: '2 weeks ago',
        text: 'Excellent service! Installed my 5HP solar pump in just 2 days. Very professional team.',
      ),
      Review(
        authorName: 'Lakshmi Devi',
        rating: 4.0,
        timeAgo: '1 month ago',
        text: 'Good quality pump and fair pricing. After-sales support could be slightly faster.',
      ),
      Review(
        authorName: 'Venkat Reddy',
        rating: 5.0,
        timeAgo: '2 months ago',
        text: 'Best solar pump vendor in the area. Highly recommended for all farmers.',
      ),
    ],
  ),
  Vendor(
    id: 'v2',
    name: 'Green Earth Agri Tech',
    initials: 'GE',
    isVerified: true,
    rating: 4.6,
    reviewsCount: 89,
    distance: 4.2,
    tags: ['Solar Pumps', 'Installation', 'Maintenance', 'Irrigation'],
    yearsOfExperience: 5,
    projectsCompleted: 210,
    description: 'Specialists in agricultural technology and sustainable farming solutions. We provide eco-friendly and cost-effective solar pumps.',
    certifications: ['ISO 9001:2015'],
    services: ['Solar Pumps', 'Installation', 'Maintenance', 'Irrigation Setup'],
    phone: '+91 88776 55443',
    email: 'contact@greenearthagri.com',
    address: 'Shop 4, Market Road, Karimnagar, Telangana',
    hours: 'Mon-Fri: 10AM - 5PM',
    lat: 18.00,
    lng: 79.62,
    reviews: [
      Review(
        authorName: 'Suresh Babu',
        rating: 4.5,
        timeAgo: '1 week ago',
        text: 'Very helpful staff. They explained the subsidy process clearly.',
      ),
    ],
  ),
  Vendor(
    id: 'v3',
    name: 'Kisan Solar Works',
    initials: 'KS',
    isVerified: false,
    rating: 4.2,
    reviewsCount: 45,
    distance: 6.8,
    tags: ['Solar Pumps', 'Repair'],
    yearsOfExperience: 3,
    projectsCompleted: 120,
    description: 'Providing robust and affordable solar solutions for local farmers.',
    certifications: [],
    services: ['Solar Pumps', 'Repair'],
    phone: '+91 99887 76655',
    email: 'support@kisansolar.com',
    address: 'Near Old Bus Stand, Khammam, Telangana',
    hours: 'Mon-Sat: 8AM - 8PM',
    lat: 18.02,
    lng: 79.64,
    reviews: [],
  ),
  Vendor(
    id: 'v4',
    name: 'Suryakiran Energy',
    initials: 'SK',
    isVerified: true,
    rating: 4.9,
    reviewsCount: 231,
    distance: 8.5,
    tags: ['Solar Pumps', 'Installation', 'Grid Tie', 'Battery Systems'],
    yearsOfExperience: 12,
    projectsCompleted: 800,
    description: 'Pioneers in solar energy in the region with over a decade of experience. Unmatched quality and service.',
    certifications: ['MNRE Certified', 'ISO 9001:2015'],
    services: ['Solar Pumps', 'Installation', 'Grid Tie', 'Battery Systems'],
    phone: '+91 91234 56780',
    email: 'hello@suryakiran.com',
    address: 'Main Road, Nalgonda, Telangana',
    hours: 'Mon-Sun: 9AM - 7PM',
    lat: 17.96,
    lng: 79.61,
    reviews: [],
  ),
];
