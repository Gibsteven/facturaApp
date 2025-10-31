
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../features/auth/auth_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final userName = authProvider.user?.displayName ?? "Guest";

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context, theme, userName),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildWelcomeCard(context, theme),
                  const SizedBox(height: 32),
                  Text("Recent Invoices", style: theme.textTheme.titleLarge?.copyWith(color: Colors.black87)),
                  const SizedBox(height: 16),
                  _buildRecentFile(context, theme, client: 'Estève Shogun', amount: '125000 XOF', status: 'Payé', date: '23 nov'),
                  _buildRecentFile(context, theme, client: 'Estève Shogun', amount: '125000 XOF', status: 'cours', date: '23 nov'),
                   _buildRecentFile(context, theme, client: 'Estève Shogun', amount: '125000 XOF', status: 'Payé', date: '23 nov'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ThemeData theme, String userName) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
      decoration: BoxDecoration(
        color: theme.primaryColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=a042581f4e29026704d'), // Placeholder image
                    radius: 24,
                  ),
                  const SizedBox(width: 12),
                  Text("Hello, $userName", style: theme.textTheme.titleLarge?.copyWith(color: Colors.white)),
                ],
              ),
              Row(
                children: [
                  IconButton(icon: const Icon(Icons.notifications_none_outlined, color: Colors.white), onPressed: () {}),
                  IconButton(icon: const Icon(Icons.settings_outlined, color: Colors.white), onPressed: () {}),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          TextField(
            decoration: InputDecoration(
              hintText: "Search",
              prefixIcon: const Icon(Icons.search, color: Colors.white54),
              filled: true,
              fillColor: Colors.white.withOpacity(0.2),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              hintStyle: const TextStyle(color: Colors.white54)
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeCard(BuildContext context, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 10, offset: const Offset(0, 5))]
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Welcome!", style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: theme.primaryColor)),
                const SizedBox(height: 8),
                const Text("Welcome to our invoice app. Here you can manage your invoices."),
              ],
            ),
          ),
          Image.network('https://storage.googleapis.com/pothera-dev.appspot.com/1716485834827.png', width: 80), // Placeholder image
        ],
      ),
    );
  }

  Widget _buildRecentFile(BuildContext context, ThemeData theme, {required String client, required String amount, required String status, required String date}) {
    Color statusColor;
    String statusText;

    switch (status) {
      case 'Payé':
        statusColor = Colors.green.shade100;
        statusText = "Paid";
        break;
      case 'cours':
        statusColor = Colors.orange.shade100;
        statusText = "In Progress";
        break;
      default:
        statusColor = Colors.grey.shade200;
        statusText = status;
    }

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(Icons.description_outlined, color: theme.primaryColor, size: 40),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Client: $client', style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text('Amount: $amount'),
                  Text('Date: $date'),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(statusText, style: TextStyle(color: status == 'Payé' ? Colors.green.shade800 : Colors.orange.shade800, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
