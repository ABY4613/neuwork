enum JobCategory { tech, design, marketing, construction, hospitality, other }

class JobModel {
  final String id;
  final String title;
  final String companyName;
  final String companyLogo;
  final String location;
  final double salary;
  final JobCategory category;
  final String description;
  final List<DateTime> availableDays;
  final String postedBy;

  JobModel({
    required this.id,
    required this.title,
    required this.companyName,
    required this.companyLogo,
    required this.location,
    required this.salary,
    required this.category,
    required this.description,
    required this.availableDays,
    required this.postedBy,
  });
}
