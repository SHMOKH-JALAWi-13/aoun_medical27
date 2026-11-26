import 'package:flutter/material.dart';
import '../models/help_request.dart';

class MyRequestsScreen extends StatefulWidget {
  final List<HelpRequest> requests;
  final void Function(String id) onDeleteRequest;

  const MyRequestsScreen({
    super.key,
    required this.requests,
    required this.onDeleteRequest,
  });

  @override
  State<MyRequestsScreen> createState() => _MyRequestsScreenState();
}

class _MyRequestsScreenState extends State<MyRequestsScreen> {
  String _selectedFilter = 'الكل';
  static const List<String> _filters = ['الكل', 'قيد الانتظار', 'تم القبول'];

  @override
  Widget build(BuildContext context) {
    final filteredRequests = _selectedFilter == 'الكل'
        ? widget.requests
        : widget.requests.where((r) => r.status == _selectedFilter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('طلباتي'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: _filters.map((filter) {
                return Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: _selectedFilter == filter,
                    onSelected: (_) {
                      setState(() {
                        _selectedFilter = filter;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: filteredRequests.isEmpty
                ? Center(
                    child: Text(
                      widget.requests.isEmpty
                          ? 'لم تقومي بإرسال أي طلب مساعدة بعد.\nاختاري خدمة من تبويب الخدمات لبدء طلب جديد.'
                          : 'لا توجد طلبات بحالة "$_selectedFilter" حالياً.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredRequests.length,
                    itemBuilder: (context, index) {
                      final req = filteredRequests[index];
                      final isAccepted = req.status == 'تم القبول';

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      req.serviceTitle,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Chip(
                                    label: Text(req.status),
                                    backgroundColor: isAccepted
                                        ? Colors.teal.shade100
                                        : Colors.amber.shade100,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text('الاسم: ${req.requesterName}'),
                              Text('الحي / الموقع: ${req.location}'),
                              Text('التفاصيل: ${req.details}'),
                              const SizedBox(height: 10),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: TextButton.icon(
                                  onPressed: () {
                                    widget.onDeleteRequest(req.id);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('تم إلغاء الطلب'),
                                      ),
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                  label: const Text(
                                    'إلغاء الطلب',
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
