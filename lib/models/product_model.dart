class ProductModel {
  final int id;
  final String title;
  final String description;
  final double price;
  final double rating;
  final int reviewsCount;
  final String brand;
  final int stock;
  final String availabilityStatus;
  final String thumbnail;
  final List<String> images;

  const ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviewsCount,
    required this.brand,
    required this.stock,
    required this.availabilityStatus,
    required this.thumbnail,
    required this.images,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final stock = (json['stock'] as num?)?.toInt() ?? 0;

    return ProductModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      reviewsCount: (json['reviews'] as List?)?.length ?? 0,
      brand: json['brand'] as String? ?? 'Unknown',
      stock: stock,
      availabilityStatus: json['availabilityStatus'] as String? ??
          (stock > 0 ? 'In Stock' : 'Out of Stock'),
      thumbnail: json['thumbnail'] as String? ?? '',
      images: (json['images'] as List?)?.cast<String>() ?? const [],
    );
  }
  String get mainImage => images.isNotEmpty ? images.first : thumbnail;
}
