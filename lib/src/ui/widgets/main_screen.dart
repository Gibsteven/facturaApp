import 'package:flutter/material.dart';
import '../../core/l10n/app_localizations.dart';
import '../../features/invoices/invoices_screen.dart';
import '../home_screen.dart';
import '../profile_screen.dart';
import '../subscription_screen.dart';
import '../../features/invoices/invoice_form_screen.dart';
import 'custom_bottom_nav_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    InvoicesScreen(),
    SubscriptionScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: Center(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 600) {
              return Row(
                children: [
                  NavigationRail(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: _onItemTapped,
                    labelType: NavigationRailLabelType.all,
                    destinations: [
                      NavigationRailDestination(icon: const Icon(Icons.home), label: Text(l10n.dashboard)),
                      NavigationRailDestination(icon: const Icon(Icons.folder), label: Text(l10n.invoices)),
                      NavigationRailDestination(icon: const Icon(Icons.credit_card), label: Text(l10n.subscription)),
                      NavigationRailDestination(icon: const Icon(Icons.person), label: Text(l10n.profile)),
                    ],
                  ),
                  Expanded(child: _widgetOptions.elementAt(_selectedIndex))
                ],
              );
            } else {
              return Scaffold(
                body: _widgetOptions.elementAt(_selectedIndex),
                bottomNavigationBar: CustomBottomNavBar(
                  selectedIndex: _selectedIndex,
                  onItemTapped: _onItemTapped,
                ),
                 floatingActionButton: FloatingActionButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const InvoiceFormScreen()));
                  },
                  backgroundColor: Theme.of(context).primaryColor,
                  child: const Icon(Icons.add, color: Colors.white),
                ),
                floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
              );
            }
          },
        ),
      ),
    );
  }
}
