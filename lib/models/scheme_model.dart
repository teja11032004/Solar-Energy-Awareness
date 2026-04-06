
class Scheme {
  final String id;
  final String title;
  final String department;
  final String description;
  final String subsidy;
  final String location;
  final String type; // Subsidy, Loans, Training
  final bool isRecommended;
  final List<String> tags;
  final String status;
  final String appliedCount;
  final String iconAsset;
  final String details;
  final List<String> eligibility;
  final List<String> documents;
  final String deadline;
  final String processingTime;

  Scheme({
    required this.id,
    required this.title,
    required this.department,
    required this.description,
    required this.subsidy,
    required this.location,
    required this.type,
    this.isRecommended = false,
    required this.tags,
    required this.status,
    required this.appliedCount,
    required this.iconAsset,
    required this.details,
    required this.eligibility,
    required this.documents,
    required this.deadline,
    required this.processingTime,
  });
}
