import '../models/destination.dart';
import '../models/trip.dart';
import '../models/expense.dart';
import '../models/user.dart';

/// Provides rich mock data for the entire app.
class MockData {
  MockData._();

  static final AppUser currentUser = AppUser(
    id: 'user_1',
    name: 'Alex Morgan',
    email: 'alex.morgan@email.com',
    avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200',
    joinedDate: DateTime(2024, 3, 15),
    tripsCount: 12,
    countriesVisited: 8,
    role: UserRole.admin, // Setting current user as admin for testing
  );

  static final AppUser adminUser = AppUser(
    id: 'admin_1',
    name: 'Admin User',
    email: 'admin@wandr.com',
    avatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200',
    joinedDate: DateTime(2023, 1, 1),
    role: UserRole.admin,
  );

  static final Map<String, dynamic> appStats = {
    'totalUsers': 12450,
    'totalRevenue': 452800.0,
    'activeTrips': 856,
    'totalDestinations': 42,
    'monthlyGrowth': 12.5,
    'revenueData': [
      {'month': 'Jan', 'value': 32000.0},
      {'month': 'Feb', 'value': 28000.0},
      {'month': 'Mar', 'value': 45000.0},
      {'month': 'Apr', 'value': 38000.0},
      {'month': 'May', 'value': 52000.0},
      {'month': 'Jun', 'value': 61000.0},
    ],
  };

  static final List<Destination> destinations = [
    Destination(
      id: 'dest_1',
      name: 'Santorini',
      country: 'Greece',
      description:
          'Santorini is one of the Cyclades islands in the Aegean Sea. It was devastated by a volcanic eruption in the 16th century BC, forever shaping its rugged landscape. The whitewashed, cubiform houses of its two principal towns, Fira and Oia, cling to cliffs above an underwater caldera. They overlook the clear, dazzling blue sea and a small port below.',
      imageUrls: [
        'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?w=800',
        'https://images.unsplash.com/photo-1613395877344-13d4a8e0d49e?w=800',
        'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?w=800',
      ],
      rating: 4.8,
      reviewCount: 2453,
      category: 'Island',
      pricePerDay: 120,
      tags: ['Romantic', 'Sunset', 'Architecture', 'Wine'],
      latitude: 36.3932,
      longitude: 25.4615,
      isFeatured: true,
      isTrending: true,
      reviews: [
        Review(
          id: 'rev_1',
          userName: 'Sarah Kim',
          avatarUrl: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=100',
          rating: 5.0,
          comment: 'Absolutely breathtaking! The sunsets are even more spectacular in person.',
          date: DateTime(2025, 8, 15),
        ),
        Review(
          id: 'rev_2',
          userName: 'Marco Rossi',
          avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100',
          rating: 4.5,
          comment: 'Amazing views and incredible food. A must-visit destination.',
          date: DateTime(2025, 7, 20),
        ),
      ],
    ),
    Destination(
      id: 'dest_2',
      name: 'Bali',
      country: 'Indonesia',
      description:
          'Bali is an Indonesian island known for its forested volcanic mountains, iconic rice paddies, beaches, and coral reefs. The island is home to religious sites such as cliffside Uluwatu Temple, and is renowned for its yoga and meditation retreats.',
      imageUrls: [
        'https://images.unsplash.com/photo-1537996194471-e657df975ab4?w=800',
        'https://images.unsplash.com/photo-1555400038-63f5ba517a47?w=800',
        'https://images.unsplash.com/photo-1573790387438-4da905039392?w=800',
      ],
      rating: 4.7,
      reviewCount: 3210,
      category: 'Beach',
      pricePerDay: 85,
      tags: ['Temples', 'Surfing', 'Nature', 'Culture'],
      latitude: -8.3405,
      longitude: 115.0920,
      isFeatured: true,
      isTrending: true,
      reviews: [
        Review(
          id: 'rev_3',
          userName: 'Emily Chen',
          avatarUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100',
          rating: 4.8,
          comment: 'Bali is magical! The temples, rice terraces, and people are incredible.',
          date: DateTime(2025, 9, 1),
        ),
      ],
    ),
    Destination(
      id: 'dest_3',
      name: 'Swiss Alps',
      country: 'Switzerland',
      description:
          'The Swiss Alps are a spectacular mountain range offering world-class skiing, hiking, and breathtaking panoramic views. With charming mountain villages, crystal-clear lakes, and some of the most beautiful landscapes on Earth.',
      imageUrls: [
        'https://images.unsplash.com/photo-1531366936337-7c912a4589a7?w=800',
        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800',
        'https://images.unsplash.com/photo-1491555103944-7c647fd857e6?w=800',
      ],
      rating: 4.9,
      reviewCount: 1876,
      category: 'Mountains',
      pricePerDay: 200,
      tags: ['Skiing', 'Hiking', 'Scenic', 'Luxury'],
      latitude: 46.8182,
      longitude: 8.2275,
      isFeatured: true,
      reviews: [
        Review(
          id: 'rev_4',
          userName: 'James Wilson',
          avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100',
          rating: 5.0,
          comment: 'Paradise on Earth. The mountain trails are simply stunning.',
          date: DateTime(2025, 6, 12),
        ),
      ],
    ),
    Destination(
      id: 'dest_4',
      name: 'Tokyo',
      country: 'Japan',
      description:
          'Tokyo, Japan\'s busy capital, mixes ultramodern and traditional, from neon-lit skyscrapers to historic temples. The opulent Meiji Shinto Shrine is known for its towering gate and surrounding woods. The city offers an extraordinary culinary scene, vibrant nightlife, and cutting-edge technology.',
      imageUrls: [
        'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?w=800',
        'https://images.unsplash.com/photo-1503899036084-c55cdd92da26?w=800',
        'https://images.unsplash.com/photo-1536098561742-ca998e48cbcc?w=800',
      ],
      rating: 4.8,
      reviewCount: 4502,
      category: 'City',
      pricePerDay: 150,
      tags: ['Culture', 'Food', 'Technology', 'Nightlife'],
      latitude: 35.6762,
      longitude: 139.6503,
      isTrending: true,
      reviews: [
        Review(
          id: 'rev_5',
          userName: 'Lisa Park',
          avatarUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=100',
          rating: 4.9,
          comment: 'Tokyo is incredible! So much to see and the food is next level.',
          date: DateTime(2025, 10, 5),
        ),
      ],
    ),
    Destination(
      id: 'dest_5',
      name: 'Machu Picchu',
      country: 'Peru',
      description:
          'Machu Picchu is an Incan citadel set high in the Andes Mountains in Peru. Built in the 15th century and later abandoned, it\'s renowned for its sophisticated dry-stone walls that fuse huge blocks without the use of mortar, intriguing buildings, and panoramic views.',
      imageUrls: [
        'https://images.unsplash.com/photo-1526392060635-9d6019884377?w=800',
        'https://images.unsplash.com/photo-1580619305218-8423a7ef79b4?w=800',
      ],
      rating: 4.9,
      reviewCount: 1543,
      category: 'Adventure',
      pricePerDay: 95,
      tags: ['History', 'Trekking', 'Wonder', 'Ruins'],
      latitude: -13.1631,
      longitude: -72.5450,
      isFeatured: true,
      isTrending: true,
    ),
    Destination(
      id: 'dest_6',
      name: 'Maldives',
      country: 'Maldives',
      description:
          'The Maldives is a tropical nation in the Indian Ocean composed of 26 ring-shaped atolls, which are made up of more than 1,000 coral islands. It\'s known for its beaches, blue lagoons and extensive reefs, and luxury resorts.',
      imageUrls: [
        'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?w=800',
        'https://images.unsplash.com/photo-1573843981267-be1999ff37cd?w=800',
      ],
      rating: 4.9,
      reviewCount: 2100,
      category: 'Beach',
      pricePerDay: 300,
      tags: ['Luxury', 'Diving', 'Honeymoon', 'Resort'],
      latitude: 3.2028,
      longitude: 73.2207,
      isFeatured: true,
    ),
    Destination(
      id: 'dest_7',
      name: 'Kyoto',
      country: 'Japan',
      description:
          'Kyoto, once the capital of Japan, is a city on the island of Honshu. It\'s famous for its numerous classical Buddhist temples, gardens, imperial palaces, Shinto shrines, and traditional wooden houses.',
      imageUrls: [
        'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?w=800',
        'https://images.unsplash.com/photo-1545569341-9eb8b30979d9?w=800',
      ],
      rating: 4.7,
      reviewCount: 1890,
      category: 'Cultural',
      pricePerDay: 130,
      tags: ['Temples', 'Gardens', 'Traditional', 'Cherry Blossoms'],
      latitude: 35.0116,
      longitude: 135.7681,
      isTrending: true,
    ),
    Destination(
      id: 'dest_8',
      name: 'Patagonia',
      country: 'Argentina',
      description:
          'Patagonia is a sparsely populated region at the southern end of South America, shared by Argentina and Chile. It is known for dramatic mountain peaks, glaciers, and vast steppe-like plains.',
      imageUrls: [
        'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=800',
        'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=800',
      ],
      rating: 4.8,
      reviewCount: 987,
      category: 'Adventure',
      pricePerDay: 110,
      tags: ['Glaciers', 'Trekking', 'Wildlife', 'Nature'],
      latitude: -41.8101,
      longitude: -68.9063,
    ),
    Destination(
      id: 'dest_9',
      name: 'Dubai',
      country: 'UAE',
      description:
          'Dubai is a city and emirate in the United Arab Emirates known for luxury shopping, ultramodern architecture and a lively nightlife scene. Burj Khalifa, the world\'s tallest building, dominates the skyscraper-filled skyline.',
      imageUrls: [
        'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=800',
        'https://images.unsplash.com/photo-1518684079-3c830dcef090?w=800',
      ],
      rating: 4.6,
      reviewCount: 3500,
      category: 'City',
      pricePerDay: 180,
      tags: ['Luxury', 'Shopping', 'Architecture', 'Desert'],
      latitude: 25.2048,
      longitude: 55.2708,
      isTrending: true,
    ),
    Destination(
      id: 'dest_10',
      name: 'Iceland',
      country: 'Iceland',
      description:
          'Iceland is a Nordic island nation defined by its dramatic landscape with volcanoes, geysers, hot springs and lava fields. The Northern Lights are one of the most magical experiences you can witness.',
      imageUrls: [
        'https://images.unsplash.com/photo-1476610182048-b716b8518aae?w=800',
        'https://images.unsplash.com/photo-1504829857797-ddff29c27927?w=800',
      ],
      rating: 4.8,
      reviewCount: 1650,
      category: 'Adventure',
      pricePerDay: 170,
      tags: ['Northern Lights', 'Geysers', 'Glaciers', 'Nature'],
      latitude: 64.9631,
      longitude: -19.0208,
    ),
  ];

  static List<Trip> get trips => [
    Trip(
      id: 'trip_1',
      title: 'Greek Island Adventure',
      coverImageUrl: 'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?w=800',
      startDate: DateTime(2026, 5, 15),
      endDate: DateTime(2026, 5, 22),
      budget: 3500,
      destinationIds: ['dest_1'],
      itinerary: [
        ItineraryDay(
          dayNumber: 1,
          date: DateTime(2026, 5, 15),
          activities: [
            ItineraryActivity(id: 'act_1', title: 'Arrive at Santorini Airport', time: '10:00 AM', location: 'Santorini Airport'),
            ItineraryActivity(id: 'act_2', title: 'Check-in at Hotel', time: '12:00 PM', location: 'Oia Village'),
            ItineraryActivity(id: 'act_3', title: 'Sunset at Oia Castle', time: '6:30 PM', location: 'Oia Castle'),
          ],
        ),
        ItineraryDay(
          dayNumber: 2,
          date: DateTime(2026, 5, 16),
          activities: [
            ItineraryActivity(id: 'act_4', title: 'Visit Red Beach', time: '9:00 AM', location: 'Red Beach'),
            ItineraryActivity(id: 'act_5', title: 'Wine Tasting Tour', time: '2:00 PM', location: 'Santo Wines'),
            ItineraryActivity(id: 'act_6', title: 'Dinner at Ammoudi Bay', time: '7:00 PM', location: 'Ammoudi Bay'),
          ],
        ),
        ItineraryDay(
          dayNumber: 3,
          date: DateTime(2026, 5, 17),
          activities: [
            ItineraryActivity(id: 'act_7', title: 'Boat Tour to Volcano', time: '9:30 AM', location: 'Fira Port'),
            ItineraryActivity(id: 'act_8', title: 'Hot Springs Visit', time: '1:00 PM', location: 'Palea Kameni'),
          ],
        ),
      ],
      checklist: [
        ChecklistItem(id: 'chk_1', title: 'Book flights', isChecked: true),
        ChecklistItem(id: 'chk_2', title: 'Reserve hotel', isChecked: true),
        ChecklistItem(id: 'chk_3', title: 'Travel insurance', isChecked: true),
        ChecklistItem(id: 'chk_4', title: 'Pack sunscreen', isChecked: false),
        ChecklistItem(id: 'chk_5', title: 'Download offline maps', isChecked: false),
        ChecklistItem(id: 'chk_6', title: 'Exchange currency', isChecked: false),
      ],
    ),
    Trip(
      id: 'trip_2',
      title: 'Japan Culture Tour',
      coverImageUrl: 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?w=800',
      startDate: DateTime(2026, 9, 1),
      endDate: DateTime(2026, 9, 10),
      budget: 5000,
      destinationIds: ['dest_4', 'dest_7'],
      itinerary: [
        ItineraryDay(
          dayNumber: 1,
          date: DateTime(2026, 9, 1),
          activities: [
            ItineraryActivity(id: 'act_9', title: 'Land at Narita Airport', time: '8:00 AM', location: 'Tokyo'),
            ItineraryActivity(id: 'act_10', title: 'Visit Meiji Shrine', time: '2:00 PM', location: 'Shibuya'),
            ItineraryActivity(id: 'act_11', title: 'Explore Shibuya Crossing', time: '5:00 PM', location: 'Shibuya'),
          ],
        ),
      ],
      checklist: [
        ChecklistItem(id: 'chk_7', title: 'Apply for visa', isChecked: true),
        ChecklistItem(id: 'chk_8', title: 'Book JR Pass', isChecked: false),
        ChecklistItem(id: 'chk_9', title: 'Learn basic Japanese phrases', isChecked: false),
      ],
    ),
  ];

  static List<Expense> get expenses => [
    Expense(id: 'exp_1', tripId: 'trip_1', title: 'Flight tickets', amount: 850, category: 'Transport', date: DateTime(2026, 5, 15)),
    Expense(id: 'exp_2', tripId: 'trip_1', title: 'Hotel - 7 nights', amount: 1400, category: 'Hotel', date: DateTime(2026, 5, 15)),
    Expense(id: 'exp_3', tripId: 'trip_1', title: 'Restaurant dinner', amount: 65, category: 'Food', date: DateTime(2026, 5, 15)),
    Expense(id: 'exp_4', tripId: 'trip_1', title: 'Wine tasting tour', amount: 45, category: 'Activities', date: DateTime(2026, 5, 16)),
    Expense(id: 'exp_5', tripId: 'trip_1', title: 'Boat tour', amount: 80, category: 'Activities', date: DateTime(2026, 5, 17)),
    Expense(id: 'exp_6', tripId: 'trip_1', title: 'Souvenirs', amount: 120, category: 'Shopping', date: DateTime(2026, 5, 18)),
    Expense(id: 'exp_7', tripId: 'trip_1', title: 'Local transport', amount: 35, category: 'Transport', date: DateTime(2026, 5, 16)),
    Expense(id: 'exp_8', tripId: 'trip_1', title: 'Lunch at Fira', amount: 28, category: 'Food', date: DateTime(2026, 5, 17)),
    Expense(id: 'exp_9', tripId: 'trip_2', title: 'Flight tickets', amount: 1200, category: 'Transport', date: DateTime(2026, 9, 1)),
    Expense(id: 'exp_10', tripId: 'trip_2', title: 'JR Pass', amount: 280, category: 'Transport', date: DateTime(2026, 9, 1)),
  ];
}
