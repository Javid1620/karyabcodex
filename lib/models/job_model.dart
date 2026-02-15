class JobModel {
  final String id;
  final String title;
  final String company;
  final String description;
  final String category;
  final String location;
  final double salary;
  final bool isOwner;

  const JobModel({
    required this.id,
    required this.title,
    required this.company,
    required this.description,
    required this.category,
    required this.location,
    required this.salary,
    this.isOwner = false,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    return JobModel(
      id: json['id'].toString(),
      title: json['title'] as String,
      company: json['company'] as String,
      description: json['description'] as String,
      category: json['category'] as String? ?? 'General',
      location: json['location'] as String? ?? 'Remote',
      salary: (json['salary'] as num?)?.toDouble() ?? 0,
      isOwner: json['isOwner'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'company': company,
        'description': description,
        'category': category,
        'location': location,
        'salary': salary,
        'isOwner': isOwner,
      };
}
