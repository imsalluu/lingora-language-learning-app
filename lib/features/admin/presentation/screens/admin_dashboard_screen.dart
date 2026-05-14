import 'package:flutter/material.dart';
import '../../../../core/constants/lingoflow_colors.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LingoFlowColors.background,
      appBar: AppBar(
        title: const Text("Admin Dashboard", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildStatGrid(),
            const SizedBox(height: 32),
            _buildManagementCard(context, "Manage Lessons", Icons.book),
            const SizedBox(height: 16),
            _buildManagementCard(context, "Quiz Management", Icons.quiz),
            const SizedBox(height: 16),
            _buildManagementCard(context, "User Analytics", Icons.analytics),
            const SizedBox(height: 16),
            _buildManagementCard(context, "Subscriptions", Icons.payment),
          ],
        ),
      ),
    );
  }

  Widget _buildStatGrid() {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard("Total Users", "1.2k", Colors.blue),
        _buildStatCard("Active Today", "450", Colors.green),
        _buildStatCard("Revenue", "\$4.5k", Colors.orange),
        _buildStatCard("Avg Score", "82%", Colors.purple),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: LingoFlowColors.textSecondary)),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  Widget _buildManagementCard(BuildContext context, String title, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Icon(icon, color: LingoFlowColors.primaryBlue),
          const SizedBox(width: 16),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: LingoFlowColors.textSecondary),
        ],
      ),
    );
  }
}
