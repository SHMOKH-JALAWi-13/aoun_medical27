import 'package:flutter/material.dart';
import '../models/help_request.dart';
import 'request_screen.dart';

class HomeScreen extends StatelessWidget {
  final void Function(HelpRequest) onRequestCreated;

  const HomeScreen({super.key, required this.onRequestCreated});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('عَوْن الطبي | AOUN MEDICAL'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildServiceCard(
            context,
            icon: Icons.medication_outlined,
            title: 'توصيل الأدوية من الصيدلية',
            subtitle: 'مساعدة غير طارئة لتوصيل الأدوية للمحتاجين',
          ),
          _buildServiceCard(
            context,
            icon: Icons.monitor_heart_outlined,
            title: 'توصيل المستلزمات الطبية',
            subtitle: 'مثل أجهزة قياس الضغط والسكر',
          ),
          _buildServiceCard(
            context,
            icon: Icons.elderly_outlined,
            title: 'مرافقة كبار السن',
            subtitle: 'مرافقة كبار السن إلى المواعيد الطبية',
          ),
          _buildServiceCard(
            context,
            icon: Icons.accessible_forward,
            title: 'مساعدة الأشخاص ذوي الإعاقة',
            subtitle: 'المساعدة في الوصول إلى المرافق الصحية',
          ),
          _buildServiceCard(
            context,
            icon: Icons.volunteer_activism_outlined,
            title: 'التبرع بالمستلزمات الطبية',
            subtitle: 'التبرع بالمستلزمات المسموح بها وفق الأنظمة',
          ),
          _buildServiceCard(
            context,
            icon: Icons.calendar_month_outlined,
            title: 'المساعدة في حجز المواعيد الطبية',
            subtitle: 'تنظيم وحجز المواعيد الصحية بسهولة',
          ),
          _buildServiceCard(
            context,
            icon: Icons.health_and_safety_outlined,
            title: 'تقديم التوعية الصحية',
            subtitle: 'إرشادات صحية من خلال متطوعين مؤهلين',
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.teal),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () async {
          final HelpRequest? created = await Navigator.push<HelpRequest>(
            context,
            MaterialPageRoute(
              builder: (context) => RequestScreen(serviceTitle: title),
            ),
          );
          if (created != null) {
            onRequestCreated(created);
          }
        },
      ),
    );
  }
}
