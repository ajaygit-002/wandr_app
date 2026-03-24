import 'package:flutter/material.dart';

/// Represents a travel destination.
class Destination {
  final String id;
  final String name;
  final String country;
  final String description;
  final List<String> imageUrls;
  final double rating;
  final int reviewCount;
  final String category;
  final double pricePerDay;
  final List<String> tags;
  final double latitude;
  final double longitude;
  final List<Review> reviews;
  final bool isFeatured;
  final bool isTrending;

  const Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.description,
    required this.imageUrls,
    required this.rating,
    required this.reviewCount,
    required this.category,
    required this.pricePerDay,
    this.tags = const [],
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.reviews = const [],
    this.isFeatured = false,
    this.isTrending = false,
  });

  /// Hero tag for animations.
  String get heroTag => 'destination_$id';

  /// Primary image.
  String get primaryImage =>
      imageUrls.isNotEmpty ? imageUrls.first : '';

  /// Category icon.
  IconData get categoryIcon {
    switch (category.toLowerCase()) {
      case 'beach':
        return Icons.beach_access_rounded;
      case 'mountains':
        return Icons.terrain_rounded;
      case 'city':
        return Icons.location_city_rounded;
      case 'adventure':
        return Icons.paragliding_rounded;
      case 'cultural':
        return Icons.account_balance_rounded;
      case 'island':
        return Icons.sailing_rounded;
      default:
        return Icons.place_rounded;
    }
  }

  Destination copyWith({
    String? id,
    String? name,
    String? country,
    String? description,
    List<String>? imageUrls,
    double? rating,
    int? reviewCount,
    String? category,
    double? pricePerDay,
    List<String>? tags,
    double? latitude,
    double? longitude,
    List<Review>? reviews,
    bool? isFeatured,
    bool? isTrending,
  }) {
    return Destination(
      id: id ?? this.id,
      name: name ?? this.name,
      country: country ?? this.country,
      description: description ?? this.description,
      imageUrls: imageUrls ?? this.imageUrls,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      category: category ?? this.category,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      tags: tags ?? this.tags,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      reviews: reviews ?? this.reviews,
      isFeatured: isFeatured ?? this.isFeatured,
      isTrending: isTrending ?? this.isTrending,
    );
  }
}

/// A user review for a destination.
class Review {
  final String id;
  final String userName;
  final String avatarUrl;
  final double rating;
  final String comment;
  final DateTime date;

  const Review({
    required this.id,
    required this.userName,
    required this.avatarUrl,
    required this.rating,
    required this.comment,
    required this.date,
  });
}
