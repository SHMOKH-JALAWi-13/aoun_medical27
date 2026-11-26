import 'package:flutter/material.dart';
import '../models/help_request.dart';

class RequestScreen extends StatefulWidget {
  final String serviceTitle;
  const RequestScreen({super.key, required this.serviceTitle});

  @override
  State<RequestScreen> createState() => _RequestScreenState();
}

class _RequestScreenState extends State<RequestScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _locationController = TextEditingController();
  final _detailsController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  bool _isValidPhone(String phone) {
    final digitsOnly = phone.replaceAll(RegExp(r'\s+'), '');
    return RegExp(r'^(05\d{8}|5\d{8}|\d{9,15})$').hasMatch(digitsOnly);
  }

  void _submitRequest() {
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    final location = _locationController.text.trim();
    final details = _detailsController.text.trim();

    if (name.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى إدخال اسم صحيح لا يقل عن حرفين')),
      );
      return;
    }

    if (!_isValidPhone(phone)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يرجى إدخال رقم جوال صحيح (مثال: 05XXXXXXXX)'),
        ),
      );
      return;
    }

    if (location.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى إدخال الحي أو الموقع التقريبي')),
      );
      return;
    }

    final newRequest = HelpRequest(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      serviceTitle: widget.serviceTitle,
      requesterName: name,
      phone: phone.replaceAll(RegExp(r'\s+'), ''),
      location: location,
      details: details.isEmpty ? 'لا توجد تفاصيل إضافية' : details,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم إرسال طلب: ${widget.serviceTitle} بنجاح')),
    );

    Navigator.pop(context, newRequest);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.serviceTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'الاسم الكامل',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'رقم الجوال للتواصل (مثال: 05XXXXXXXX)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'الحي أو الموقع التقريبي',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _detailsController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'تفاصيل المساعدة المطلوبة',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitRequest,
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text('إرسال الطلب', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
