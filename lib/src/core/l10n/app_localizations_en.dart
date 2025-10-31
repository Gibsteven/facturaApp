// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Facture Pro';

  @override
  String get login => 'Login';

  @override
  String get signup => 'Sign Up';

  @override
  String get email => 'Email';

  @override
  String get enterValidEmail => 'Please enter a valid email';

  @override
  String get password => 'Password';

  @override
  String get passwordMinLength => 'Password must be at least 6 characters long';

  @override
  String get loginButton => 'Login';

  @override
  String get signupButton => 'Sign Up';

  @override
  String get createAccount => 'Create an account';

  @override
  String get alreadyHaveAccount => 'I already have an account';

  @override
  String get subscription => 'Subscription';

  @override
  String get subscribedMessage =>
      'You are subscribed! Enjoy all Firebase features.';

  @override
  String get subscribePrompt =>
      'Subscribe to unlock Firebase features, including online backup for your invoices.';

  @override
  String get subscribeNow => 'Subscribe Now';

  @override
  String get profile => 'Profile';

  @override
  String get guestUser => 'Guest User';

  @override
  String get logout => 'Log Out';

  @override
  String get home => 'Home';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get invoices => 'Invoices';

  @override
  String get noInvoices =>
      'No invoices yet. Create one by clicking the + button!';

  @override
  String get quantity => 'Quantity';

  @override
  String get price => 'Price';

  @override
  String get customerName => 'Customer Name';

  @override
  String get customerDesignation => 'Customer Designation';

  @override
  String get deliveryLocation => 'Delivery Location';

  @override
  String get addItem => 'Add Item';

  @override
  String get itemName => 'Item Name';

  @override
  String get save => 'Save';

  @override
  String get signature => 'Signature';

  @override
  String get stamp => 'Stamp';

  @override
  String get clear => 'Clear';

  @override
  String get newInvoice => 'New Invoice';
}
