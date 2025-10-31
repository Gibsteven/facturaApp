// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Facture Pro';

  @override
  String get login => 'Connexion';

  @override
  String get signup => 'Inscription';

  @override
  String get email => 'Email';

  @override
  String get enterValidEmail => 'Veuillez entrer un email valide';

  @override
  String get password => 'Mot de passe';

  @override
  String get passwordMinLength =>
      'Le mot de passe doit contenir au moins 6 caractères';

  @override
  String get loginButton => 'Se connecter';

  @override
  String get signupButton => 'S\'inscrire';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get alreadyHaveAccount => 'J\'ai déjà un compte';

  @override
  String get subscription => 'Abonnement';

  @override
  String get subscribedMessage =>
      'Vous êtes abonné ! Profitez de toutes les fonctionnalités de Firebase.';

  @override
  String get subscribePrompt =>
      'Abonnez-vous pour débloquer les fonctionnalités de Firebase, y compris la sauvegarde en ligne de vos factures.';

  @override
  String get subscribeNow => 'S\'abonner maintenant';

  @override
  String get profile => 'Profil';

  @override
  String get guestUser => 'Utilisateur invité';

  @override
  String get logout => 'Se déconnecter';

  @override
  String get home => 'Accueil';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get invoices => 'Factures';

  @override
  String get noInvoices =>
      'Aucune facture pour le moment. Créez-en une en cliquant sur le bouton + !';

  @override
  String get quantity => 'Quantité';

  @override
  String get price => 'Prix';

  @override
  String get customerName => 'Nom du client';

  @override
  String get customerDesignation => 'Désignation du client';

  @override
  String get deliveryLocation => 'Lieu de livraison';

  @override
  String get addItem => 'Ajouter un article';

  @override
  String get itemName => 'Nom de l\'article';

  @override
  String get save => 'Save';

  @override
  String get signature => 'Signature';

  @override
  String get stamp => 'Cachet';

  @override
  String get clear => 'Effacer';

  @override
  String get newInvoice => 'Nouvelle facture';
}
