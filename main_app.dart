import 'package:flutter/material.dart';
import 'package:ekiplatform/ui/screens/login_screen.dart';
import 'package:ekiplatform/ui/screens/dashboard_screen.dart';
import 'package:ekiplatform/ui/screens/products_screen.dart';
import 'package:ekiplatform/ui/screens/inventory_screen.dart';
import 'package:ekiplatform/ui/screens/sales_screen.dart';
import 'package:ekiplatform/ui/screens/accounting_screen.dart';
import 'package:ekiplatform/ui/screens/audit_screen.dart';
import 'package:ekiplatform/ui/widgets/bottom_nav.dart';
import 'package:ekiplatform/theme/app_theme.dart';

void main() {
  runApp(const EkiApp());
}

class EkiApp extends StatelessWidget {
  const EkiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Eki - Inventory Manager',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      home: const AuthWrapper(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/products': (context) => const ProductsScreen(),
        '/inventory': (context) => const InventoryScreen(),
        '/sales': (context) => const SalesScreen(),
        '/accounting': (context) => const AccountingScreen(),
        '/audit': (context) => const AuditScreen(),
      },
    );
  }
}

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool _isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    // Simulate auth check
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _isLoggedIn = true; // For demo
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoggedIn) {
      return const MainScaffold();
    }
    return const LoginScreen();
  }
}

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    DashboardScreen(),
    ProductsScreen(),
    InventoryScreen(),
    SalesScreen(),
    AccountingScreen(),
  ];

  void _onItemTapped(int index) {
    // Audit screen doesn't need navigation
    if (index == 5) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => const AuditScreen()),
      );
      return;
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ResponsiveBuilder(
          builder: (context, constraints, localConstraints) {
            if (constraints.maxWidth >= 1024) {
              // Desktop layout
              return _buildDesktopLayout();
            } else {
              // Mobile/tablet layout
              return _buildMobileLayout();
            }
          },
        ),
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        const NavigationRail(),
        Expanded(
          child: _widgetOptions[_selectedIndex],
        ),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return IndexedStack(
      index: _selectedIndex,
      children: _widgetOptions,
    );
  }
}

class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext, BoxConstraints, BoxConstraints) builder;

  const ResponsiveBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final mediaQueryConstraints = MediaQuery.of(context).size;
        final localConstraints = BoxConstraints(
          maxWidth: constraints.maxWidth,
          maxHeight: constraints.maxHeight,
        );
        return builder(context, constraints, localConstraints);
      },
    );
  }
}