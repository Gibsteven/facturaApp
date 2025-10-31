import 'package:flutter/material.dart';
import '../../core/l10n/app_localizations.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          _buildNavItem(context, Icons.home, l10n.dashboard, 0),
          _buildNavItem(context, Icons.folder, l10n.invoices, 1),
          const SizedBox(width: 48), // The space for the FAB
          _buildNavItem(context, Icons.credit_card, l10n.subscription, 2),
          _buildNavItem(context, Icons.person, l10n.profile, 3),
        ],
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, IconData icon, String label, int index) {
    return InkWell(
      onTap: () => onItemTapped(index),
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: selectedIndex == index ? Theme.of(context).primaryColor : Colors.grey),
            Text(label, style: TextStyle(color: selectedIndex == index ? Theme.of(context).primaryColor : Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
