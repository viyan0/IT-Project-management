class Trip {
  final String id;
  final String title;
  final DateTime date;
  final String description;
  final String imageUrl;
  final int availableSeats;
  final int totalSeats;
  final String? createdBy;
  final DateTime? createdAt;

  Trip({
    required this.id,
    required this.title,
    required this.date,
    required this.description,
    required this.imageUrl,
    this.availableSeats = 21,
    this.totalSeats = 21,
    this.createdBy,
    this.createdAt,
  });

  // From JSON
  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      id: json['id'].toString(),
      title: json['title'] as String,
      date: DateTime.parse(json['date'] as String),
      description: json['description'] as String,
      imageUrl: json['image_url'] as String,
      availableSeats: json['seats_available'] as int? ?? 21,
      totalSeats: 21,
      createdBy: json['created_by'] as String?,
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at'] as String)
          : null,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'date': date.toIso8601String(),
      'description': description,
      'image_url': imageUrl,
      'seats_available': availableSeats,
      'created_by': createdBy,
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
