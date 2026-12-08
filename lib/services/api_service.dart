import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart' show debugPrint;

class ApiService {
  final String baseUrl;
  final String? token;

  ApiService({required this.baseUrl, this.token});

  ApiService copyWith({String? baseUrl, String? token}) {
    return ApiService(baseUrl: baseUrl ?? this.baseUrl, token: token ?? this.token);
  }

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

  Future<T?> get<T>(String endpoint, T Function(String)? parser) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl$endpoint'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        debugPrint('GET $endpoint: ${jsonEncode(data).replaceAll('\n', '')}');
        return parser?.call(jsonEncode(data));
      }
      debugPrint('GET $endpoint failed: ${response.statusCode}');
      return null;
    } catch (e) {
      debugPrint('GET $endpoint error: $e');
      return null;
    }
  }

  Future<T?> post<T>(String endpoint, dynamic body, T Function(String)? parser) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl$endpoint'),
        headers: _headers,
        body: jsonEncode(body),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        debugPrint('POST $endpoint: ${jsonEncode(data).replaceAll('\n', '')}');
        return parser?.call(jsonEncode(data));
      }
      debugPrint('POST $endpoint failed: ${response.statusCode} ${response.body}');
      return null;
    } catch (e) {
      debugPrint('POST $endpoint error: $e');
      return null;
    }
  }

  Future<T?> put<T>(String endpoint, dynamic body, T Function(String)? parser) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl$endpoint'),
        headers: _headers,
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        debugPrint('PUT $endpoint: ${jsonEncode(data).replaceAll('\n', '')}');
        return parser?.call(jsonEncode(data));
      }
      debugPrint('PUT $endpoint failed: ${response.statusCode}');
      return null;
    } catch (e) {
      debugPrint('PUT $endpoint error: $e');
      return null;
    }
  }

  Future<T?> delete<T>(String endpoint, T Function(String)? parser) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl$endpoint'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        debugPrint('DELETE $endpoint: ${jsonEncode(data).replaceAll('\n', '')}');
        return parser?.call(jsonEncode(data));
      }
      debugPrint('DELETE $endpoint failed: ${response.statusCode}');
      return null;
    } catch (e) {
      debugPrint('DELETE $endpoint error: $e');
      return null;
    }
  }
}

// Model classes for Eki
class Product {
  final int id;
  final String sku;
  final String name;
  final String? description;
  final int? categoryId;
  final String? categoryName;
  final int? supplierId;
  final String? supplierName;
  final double costPrice;
  final double sellingPrice;
  final double taxRate;
  final String unit;
  final int reorderLevel;
  final String? barcode;
  final bool isActive;
  final int currentStock;

  Product({
    required this.id,
    required this.sku,
    required this.name,
    this.description,
    this.categoryId,
    this.categoryName,
    this.supplierId,
    this.supplierName,
    required this.costPrice,
    required this.sellingPrice,
    required this.taxRate,
    required this.unit,
    required this.reorderLevel,
    this.barcode,
    required this.isActive,
    required this.currentStock,
  });

  factory Product.fromJson(String jsonStr) {
    final json = jsonDecode(jsonStr);
    return Product(
      id: json['id'] as int,
      sku: json['sku'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      categoryId: json['category_id'] as int?,
      categoryName: json['category_name'] as String?,
      supplierId: json['supplier_id'] as int?,
      supplierName: json['supplier_name'] as String?,
      costPrice: (json['cost_price'] as num?)?.toDouble() ?? 0,
      sellingPrice: (json['selling_price'] as num?)?.toDouble() ?? 0,
      taxRate: (json['tax_rate'] as num?)?.toDouble() ?? 0,
      unit: json['unit'] as String? ?? 'pcs',
      reorderLevel: json['reorder_level'] as int? ?? 10,
      barcode: json['barcode'] as String?,
      isActive: (json['is_active'] as bool?) ?? true,
      currentStock: (json['current_stock'] as int?) ?? 0,
    );
  }
}

class Invoice {
  final int id;
  final String invoiceNumber;
  final int? customerId;
  final String? customerName;
  final double subtotal;
  final double taxAmount;
  final double total;
  final String paymentStatus;
  final String? paymentMethod;
  final String createdAt;

  Invoice({
    required this.id,
    required this.invoiceNumber,
    this.customerId,
    this.customerName,
    required this.subtotal,
    required this.taxAmount,
    required this.total,
    required this.paymentStatus,
    this.paymentMethod,
    required this.createdAt,
  });

  factory Invoice.fromJson(String jsonStr) {
    final json = jsonDecode(jsonStr);
    return Invoice(
      id: json['id'] as int,
      invoiceNumber: json['invoice_number'] as String,
      customerId: json['customer_id'] as int?,
      customerName: json['customer_name'] as String?,
      subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0,
      taxAmount: (json['tax_amount'] as num?)?.toDouble() ?? 0,
      total: (json['total'] as num?)?.toDouble() ?? 0,
      paymentStatus: json['payment_status'] as String? ?? 'pending',
      paymentMethod: json['payment_method'] as String?,
      createdAt: json['created_at'] as String? ?? '',
    );
  }
}

class Account {
  final int id;
  final String code;
  final String name;
  final String accountType;
  final String? description;
  final double balance;

  Account({
    required this.id,
    required this.code,
    required this.name,
    required this.accountType,
    this.description,
    required this.balance,
  });

  factory Account.fromJson(String jsonStr) {
    final json = jsonDecode(jsonStr);
    return Account(
      id: json['id'] as int,
      code: json['code'] as String,
      name: json['name'] as String,
      accountType: json['account_type'] as String,
      description: json['description'] as String?,
      balance: (json['balance'] as num?)?.toDouble() ?? 0,
    );
  }
}

class DashboardStats {
  final int totalProducts;
  final int lowStockCount;
  final int pendingInvoices;
  final double inventoryValue;
  final double todaysSales;
  final double monthlySales;

  DashboardStats({
    required this.totalProducts,
    required this.lowStockCount,
    required this.pendingInvoices,
    required this.inventoryValue,
    required this.todaysSales,
    required this.monthlySales,
  });

  factory DashboardStats.fromJson(String jsonStr) {
    final json = jsonDecode(jsonStr);
    return DashboardStats(
      totalProducts: json['total_products'] as int? ?? 0,
      lowStockCount: json['low_stock_count'] as int? ?? 0,
      pendingInvoices: json['pending_invoices'] as int? ?? 0,
      inventoryValue: (json['inventory_value'] as num?)?.toDouble() ?? 0,
      todaysSales: (json['todays_sales'] as num?)?.toDouble() ?? 0,
      monthlySales: (json['monthly_sales'] as num?)?.toDouble() ?? 0,
    );
  }
}