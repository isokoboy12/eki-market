import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget implements PreferredSizeWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.dashboard_outlined),
          selectedIcon: Icon(Icons.dashboard),
          label: 'Dashboard',
        ),
        NavigationDestination(
          icon: Icon(Icons.inventory_outlined),
          selectedIcon: Icon(Icons.inventory),
          label: 'Products',
        ),
        NavigationDestination(
          icon: Icon(Icons.store_outlined),
          selectedIcon: Icon(Icons.store),
          label: 'Inventory',
        ),
        NavigationDestination(
          icon: Icon(Icons.point_of_sale_outlined),
          selectedIcon: Icon(Icons.point_of_sale),
          label: 'Sales',
        ),
        NavigationDestination(
          icon: Icon(Icons.account_balance_outlined),
          selectedIcon: Icon(Icons.account_balance),
          label: 'Accounting',
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class NavigationRail extends StatelessWidget {
  final int currentIndex;
  final Function(int) onDestinationSelected;

  const NavigationRail({
    super.key,
    required this.currentIndex,
    required this.onDestinationSelected,
  });

  static const List<_NavigationDestination> destinations = [
    _NavigationDestination('Dashboard', Icons.dashboard, 0),
    _NavigationDestination('Products', Icons.inventory, 1),
    _NavigationDestination('Inventory', Icons.store, 2),
    _NavigationDestination('Sales', Icons.point_of_sale, 3),
    _NavigationDestination('Accounting', Icons.account_balance, 4),
  ];

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      selectedIndex: currentIndex,
      onDestinationSelected: onDestinationSelected,
      labelType: NavigationRailLabelType.all,
      stopsAtEdge: true,
      destinations: destinations
          .map((d) => NavigationRailDestination(
                icon: Icon(d.icon),
                label: Text(d.label),
              ))
          .toList(),
    );
  }
}

class _NavigationDestination {
  final String label;
  final IconData icon;
  final int index;

  const _NavigationDestination(this.label, this.icon, this.index);
}