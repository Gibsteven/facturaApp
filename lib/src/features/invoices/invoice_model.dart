class Invoice {
  final String customerName;
  final String customerDesignation;
  final List<InvoiceItem> items;
  final String deliveryLocation;
  final String? signatureData;
  final String? stampData;

  Invoice({
    required this.customerName,
    required this.customerDesignation,
    required this.items,
    required this.deliveryLocation,
    this.signatureData,
    this.stampData,
  });
}

class InvoiceItem {
  final String name;
  final int quantity;
  final double price;

  InvoiceItem({
    required this.name,
    required this.quantity,
    required this.price,
  });
}
