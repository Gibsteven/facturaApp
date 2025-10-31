
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'invoice_model.dart';

class InvoiceProvider with ChangeNotifier {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController customerNameController = TextEditingController();
  final TextEditingController customerDesignationController = TextEditingController();
  final TextEditingController deliveryLocationController = TextEditingController();

  final List<Invoice> _invoices = [];
  List<InvoiceItem> _items = [];
  Uint8List? _signatureData;
  Uint8List? _stampData;

  List<Invoice> get invoices => _invoices;
  List<InvoiceItem> get items => _items;
  Uint8List? get signatureData => _signatureData;
  Uint8List? get stampData => _stampData;

  void addInvoice(Invoice invoice) {
    _invoices.add(invoice);
    notifyListeners();
  }

  void deleteInvoice(int index) {
    _invoices.removeAt(index);
    notifyListeners();
  }

  void addItem(InvoiceItem item) {
    _items.add(item);
    notifyListeners();
  }

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void setSignature(Uint8List? signature) {
    _signatureData = signature;
    notifyListeners();
  }

  void setStamp(Uint8List? stamp) {
    _stampData = stamp;
    notifyListeners();
  }

  void clear() {
    customerNameController.clear();
    customerDesignationController.clear();
    deliveryLocationController.clear();
    _items = [];
    _signatureData = null;
    _stampData = null;
    notifyListeners();
  }
}
