
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:signature/signature.dart';
import '../../core/l10n/app_localizations.dart';
import 'invoice_provider.dart';
import 'invoice_model.dart';
import '../../ui/preview_screen.dart';

class InvoiceFormScreen extends StatefulWidget {
  const InvoiceFormScreen({super.key});

  @override
  State<InvoiceFormScreen> createState() => _InvoiceFormScreenState();
}

class _InvoiceFormScreenState extends State<InvoiceFormScreen> {
  final SignatureController _signatureController = SignatureController(
    penStrokeWidth: 3,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );

  @override
  Widget build(BuildContext context) {
    final invoiceProvider = Provider.of<InvoiceProvider>(context);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.newInvoice, style: theme.textTheme.titleLarge?.copyWith(color: theme.primaryColor)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: theme.primaryColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: invoiceProvider.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildTextField(invoiceProvider.customerNameController, l10n.customerName),
              const SizedBox(height: 16),
              _buildTextField(invoiceProvider.customerDesignationController, l10n.customerDesignation),
              const SizedBox(height: 16),
              _buildTextField(invoiceProvider.deliveryLocationController, l10n.deliveryLocation),
              const SizedBox(height: 24),
              Text(l10n.invoices, style: theme.textTheme.titleLarge?.copyWith(color: theme.primaryColor)),
              const SizedBox(height: 16),
              ...invoiceProvider.items.asMap().entries.map((entry) {
                int index = entry.key;
                InvoiceItem item = entry.value;
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 8.0),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    title: Text(item.name, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
                    subtitle: Text('${l10n.quantity}: ${item.quantity} | ${l10n.price}: ${item.price} FCFA', style: theme.textTheme.bodyMedium),
                    trailing: IconButton(
                      icon: Icon(Icons.delete_outline, color: theme.colorScheme.error),
                      onPressed: () {
                        invoiceProvider.removeItem(index);
                      },
                    ),
                  ),
                );
              }),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                icon: const Icon(Icons.add),
                label: Text(l10n.addItem),
                onPressed: () => _showAddItemDialog(context, invoiceProvider, l10n),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: theme.primaryColor),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 24),
              _buildSectionTitle(context, l10n.signature),
              const SizedBox(height: 16),
              _buildSignaturePad(context, invoiceProvider, l10n),
              const SizedBox(height: 24),
              _buildSectionTitle(context, l10n.stamp),
              const SizedBox(height: 16),
              _buildStampPicker(context, invoiceProvider, l10n),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  if (invoiceProvider.formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PreviewScreen(),
                      ),
                    );
                  }
                },
                child: Text(l10n.save),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please fill this field';
        }
        return null;
      },
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Theme.of(context).primaryColor));
  }

  Widget _buildSignaturePad(BuildContext context, InvoiceProvider invoiceProvider, AppLocalizations l10n) {
    Theme.of(context);
    return Column(
      children: [
        Container(
          height: 150,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Signature(
            controller: _signatureController,
            backgroundColor: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () {
                _signatureController.clear();
                invoiceProvider.setSignature(null);
              },
              child: const Text("Clear"),
            ),
            ElevatedButton(
              onPressed: () async {
                final signature = await _signatureController.toPngBytes();
                invoiceProvider.setSignature(signature);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Signature saved!'), backgroundColor: Colors.green),
                );
              },
              child: Text(l10n.save),
            ),
          ],
        )
      ],
    );
  }

  Widget _buildStampPicker(BuildContext context, InvoiceProvider invoiceProvider, AppLocalizations l10n) {
    final theme = Theme.of(context);
    return invoiceProvider.stampData == null
        ? OutlinedButton.icon(
            onPressed: () async {
              final picker = ImagePicker();
              final pickedFile = await picker.pickImage(source: ImageSource.gallery);
              if (pickedFile != null) {
                final bytes = await pickedFile.readAsBytes();
                invoiceProvider.setStamp(bytes);
              }
            },
            icon: const Icon(Icons.add_photo_alternate_outlined),
            label: Text(l10n.stamp),
            style: OutlinedButton.styleFrom(
                  side: BorderSide(color: theme.primaryColor),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
          )
        : Column(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                   border: Border.all(color: Colors.grey[300]!),
                ),
                child: Image.memory(invoiceProvider.stampData!, height: 100, width: 100, fit: BoxFit.contain),
              ),
               const SizedBox(height: 8),
              TextButton(
                onPressed: () => invoiceProvider.setStamp(null),
                child: const Text('Remove stamp'),
              ),
            ],
          );
  }



  void _showAddItemDialog(BuildContext context, InvoiceProvider invoiceProvider, AppLocalizations l10n) {
    final nameController = TextEditingController();
    final quantityController = TextEditingController();
    final priceController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(l10n.addItem),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDialogTextField(nameController, l10n.itemName),
              const SizedBox(height: 8),
              _buildDialogTextField(quantityController, l10n.quantity, keyboardType: TextInputType.number),
              const SizedBox(height: 8),
              _buildDialogTextField(priceController, l10n.price, keyboardType: const TextInputType.numberWithOptions(decimal: true)),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final newItem = InvoiceItem(
                  name: nameController.text,
                  quantity: int.tryParse(quantityController.text) ?? 0,
                  price: double.tryParse(priceController.text) ?? 0.0,
                );
                invoiceProvider.addItem(newItem);
                Navigator.of(context).pop();
              },
              child: Text(l10n.addItem),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDialogTextField(TextEditingController controller, String label, {TextInputType? keyboardType}){
      return TextField(
                controller: controller,
                decoration: InputDecoration(labelText: label),
                keyboardType: keyboardType,
              );
  }
}
