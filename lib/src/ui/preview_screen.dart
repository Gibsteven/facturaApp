
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../features/invoices/invoice_provider.dart';

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final invoiceProvider = Provider.of<InvoiceProvider>(context);
    final theme = Theme.of(context);

    double total = invoiceProvider.items.fold(0, (sum, item) => sum + (item.quantity * item.price));

    return Scaffold(
      appBar: AppBar(
        title: Text('Facture', style: theme.textTheme.titleLarge?.copyWith(color: theme.primaryColor)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: theme.primaryColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 10, offset: const Offset(0, 5))]
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Text('FACTURE', style: theme.textTheme.displayLarge?.copyWith(color: Colors.black, fontSize: 36))),
              const SizedBox(height: 32),
              _buildInfoRow(context, 'Client:', invoiceProvider.customerNameController.text),
              _buildInfoRow(context, 'Désignation:', invoiceProvider.customerDesignationController.text),
              _buildInfoRow(context, 'Date:', '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}'),
              const SizedBox(height: 24),
              _buildItemsTable(context, invoiceProvider.items),
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerRight,
                child: Text('Total: ${total.toStringAsFixed(2)} FCFA', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 32),
              if (invoiceProvider.signatureData != null)
                _buildSignatureDisplay(context, invoiceProvider.signatureData!),
              const SizedBox(height: 32),
              if (invoiceProvider.stampData != null)
                 _buildStampDisplay(context, invoiceProvider.stampData!),
            ],
          ),
        ),
      ),
       bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ElevatedButton.icon(
          icon: const Icon(Icons.share),
          label: const Text('Partager'),
          onPressed: () { 
            // TODO: Implement sharing functionality
          },
        ),
      ), 
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: RichText(
        text: TextSpan(
          style: theme.textTheme.bodyMedium,
          children: [
            TextSpan(text: '$label ', style: const TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: value),
          ]
        ),
      ),
    );
  }

  Widget _buildItemsTable(BuildContext context, List<dynamic> items) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.primaryColor.withOpacity(0.1),
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(8), topRight: Radius.circular(8)),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text('Désignation', style: TextStyle(fontWeight: FontWeight.bold))),
              Expanded(child: Text('Quantité', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold))),
              Expanded(child: Text('Prix unitaire', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold))),
              Expanded(child: Text('Total', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.bold))),
            ],
          ),
        ),
        ...items.map((item) => Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
             border: Border(bottom: BorderSide(color: Colors.grey[200]!))
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(item.name)),
              Expanded(child: Text(item.quantity.toString(), textAlign: TextAlign.center)),
              Expanded(child: Text(item.price.toStringAsFixed(2), textAlign: TextAlign.center)),
              Expanded(child: Text((item.quantity * item.price).toStringAsFixed(2), textAlign: TextAlign.right)),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildSignatureDisplay(BuildContext context, Uint8List signatureData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Signature:', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Image.memory(signatureData, height: 100),
        ),
      ],
    );
  }
  
    Widget _buildStampDisplay(BuildContext context, Uint8List stampData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Cachet:', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Image.memory(stampData, height: 100, width: 100, fit: BoxFit.contain),
        ),
      ],
    );
  }
}
