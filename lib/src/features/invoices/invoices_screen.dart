
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/l10n/app_localizations.dart';
import 'invoice_provider.dart';
import 'invoice_model.dart';

class InvoicesScreen extends StatelessWidget {
  const InvoicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final invoiceProvider = Provider.of<InvoiceProvider>(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.invoices),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (invoiceProvider.invoices.isEmpty) {
            return Center(
              child: Text(
                l10n.noInvoices,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }
          if (constraints.maxWidth > 600) {
            return _buildGridView(invoiceProvider.invoices, l10n);
          } else {
            return _buildListView(invoiceProvider.invoices, l10n);
          }
        },
      ),
    );
  }

  Widget _buildListView(List<Invoice> invoices, AppLocalizations l10n) {
    return ListView.builder(
      itemCount: invoices.length,
      itemBuilder: (context, index) {
        final invoice = invoices[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            title: Text(invoice.customerName),
            subtitle: Text('${l10n.deliveryLocation}: ${invoice.deliveryLocation}'),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                Provider.of<InvoiceProvider>(context, listen: false).deleteInvoice(index);
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildGridView(List<Invoice> invoices, AppLocalizations l10n) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3,
      ),
      itemCount: invoices.length,
      itemBuilder: (context, index) {
        final invoice = invoices[index];
        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            title: Text(invoice.customerName),
            subtitle: Text('${l10n.deliveryLocation}: ${invoice.deliveryLocation}'),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                Provider.of<InvoiceProvider>(context, listen: false).deleteInvoice(index);
              },
            ),
          ),
        );
      },
    );
  }
}
