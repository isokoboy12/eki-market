import 'package:flutter/material.dart';
import 'package:ekiplatform/services/api_service.dart';
import 'package:ekiplatform/widgets/stat_card.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DashboardStats? _stats;
  bool _loading = true;
  List<SalesData> _salesData = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    // Simulate API call
    await Future.delayed(const Duration(seconds as 1));

    setState(() {
      _stats = DashboardStats(
        totalProducts: 10,
        lowStockCount: 2,
        pendingInvoices: 0,
        inventoryValue: 115.0,
        todaysSales: 39.60,
        monthlySales: 39.60,
      );

      _salesData = [
        SalesData('Mon', 1200),
        SalesData('Tue', 1900),
        SalesData('Wed', 1500),
        SalesData('Thu', 2100),
        SalesData('Fri', 1800),
        SalesData('Sat', 2400),
        SalesData('Sun', 1600),
      ];
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return RefreshIndicator(
      onRefresh: _loadData,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Stats Row
          Row(
            children: [
              Expanded(
                child: StatCard(
                  title: 'Total Products',
                  value: _stats!.totalProducts.toString(),
                  icon: Icons.inventory,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: StatCard(
                  title: 'Low Stock',
                  value: _stats!.lowStockCount.toString(),
                  icon: Icons.warning,
                  color: Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  title: 'Pending Invoices',
                  value: _stats!.pendingInvoices.toString(),
                  icon: Icons.receipt_long,
                  color: Colors.orange,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: StatCard(
                  title: 'Inventory Value',
                  value: '\$${_stats!.inventoryValue.toStringAsFixed(2)}',
                  icon: Icons.attach_money,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Sales Chart
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Sales Overview',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 200,
                    child: SfCircularChart(
                      series: [
                        PieSeries<SalesData, String>(
                          dataSource: _salesData,
                          xValueMapper: (data, _) => data.day,
                          yValueMapper: (data, _) => data.sales,
                          name: 'Sales',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SalesData {
  final String day;
  final double sales;

  SalesData(this.day, this.sales);
}