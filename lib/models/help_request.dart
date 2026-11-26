class HelpRequest {
  final String id;
  final String serviceTitle;
  final String requesterName;
  final String phone;
  final String location;
  final String details;
  String status;

  HelpRequest({
    required this.id,
    required this.serviceTitle,
    required this.requesterName,
    required this.phone,
    required this.location,
    required this.details,
    this.status = 'قيد الانتظار',
  });
  Map<String, dynamic> toJson() => {
        'id': id,
        'serviceTitle': serviceTitle,
        'requesterName': requesterName,
        'phone': phone,
        'location': location,
        'details': details,
        'status': status,
      };

  factory HelpRequest.fromJson(Map<String, dynamic> j) => HelpRequest(
        id: j['id'] as String,
        serviceTitle: j['serviceTitle'] as String,
        requesterName: j['requesterName'] as String,
        phone: j['phone'] as String,
        location: j['location'] as String,
        details: j['details'] as String,
        status: j['status'] as String,
      );
}
