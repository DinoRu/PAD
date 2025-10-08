// ========================================
// FICHIER: lib/core/constants/app_constants.dart
// ========================================

import 'package:flutter/material.dart';

class AppConstants {
  // Informations de l'application
  static const String appName = 'HouseHunt';
  static const String appSlogan = 'Trouvez votre chez-vous';
  static const String appVersion = '1.0.0';
  static const String appDescription =
      'Application de recherche immobilière en Côte d\'Ivoire';

  // URLs et APIs
  static const String baseUrl = 'https://api.househunt.ci';
  static const String imageBaseUrl = 'https://images.househunt.ci';
  static const String termsUrl = 'https://househunt.ci/terms';
  static const String privacyUrl = 'https://househunt.ci/privacy';
  static const String supportEmail = 'support@househunt.ci';
  static const String contactPhone = '+225 07 12 34 56 78';

  // Configuration de pagination
  static const int pageSize = 20;
  static const int maxSearchResults = 100;

  // Durées d'animation
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration fastAnimationDuration = Duration(milliseconds: 150);
  static const Duration slowAnimationDuration = Duration(milliseconds: 500);

  // Dimensions
  static const double borderRadius = 12.0;
  static const double cardBorderRadius = 16.0;
  static const double buttonBorderRadius = 12.0;
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;

  // Tailles d'images
  static const double propertyCardImageHeight = 200.0;
  static const double profileImageSize = 100.0;
  static const double thumbnailImageSize = 60.0;

  // Limites de prix (en FCFA)
  static const double minPrice = 50000;
  static const double maxPrice = 10000000;
  static const List<String> priceRanges = [
    'Tous',
    '50K - 200K',
    '200K - 500K',
    '500K - 1M',
    '1M - 5M',
    '5M+',
  ];

  // Types de propriétés
  static const List<String> propertyTypes = [
    'Tous',
    'Maison',
    'Appartement',
    'Villa',
    'Studio',
    'Penthouse',
    'Loft',
    'Duplex',
    'Chambre',
  ];

  // Localisations populaires en Côte d'Ivoire
  static const List<String> popularLocations = [
    'Toutes',
    'Cocody',
    'Marcory',
    'Plateau',
    'Riviera',
    'Yopougon',
    'Adjamé',
    'Treichville',
    'Koumassi',
    'Port-Bouët',
    'Bingerville',
    'Anyama',
  ];

  // Commodités disponibles
  static const List<String> amenities = [
    'Piscine',
    'Parking',
    'Jardin',
    'Climatisation',
    'Internet',
    'Sécurité 24h',
    'Ascenseur',
    'Balcon',
    'Terrasse',
    'Buanderie',
    'Garage',
    'Cuisine équipée',
  ];

  // Messages d'erreur
  static const String networkErrorMessage =
      'Erreur de connexion. Vérifiez votre connexion internet.';
  static const String serverErrorMessage =
      'Erreur du serveur. Veuillez réessayer plus tard.';
  static const String notFoundMessage = 'Aucun résultat trouvé.';
  static const String unauthorizedMessage =
      'Session expirée. Veuillez vous reconnecter.';
  static const String validationErrorMessage =
      'Veuillez vérifier les informations saisies.';

  // Messages de succès
  static const String loginSuccessMessage = 'Connexion réussie !';
  static const String registerSuccessMessage = 'Compte créé avec succès !';
  static const String profileUpdatedMessage = 'Profil mis à jour avec succès !';
  static const String favoriteAddedMessage = 'Ajouté aux favoris';
  static const String favoriteRemovedMessage = 'Retiré des favoris';

  // Expressions régulières
  static const String emailRegex =
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  static const String phoneRegex = r'^\+?[0-9]{8,15}$';
  static const String passwordRegex =
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[a-zA-Z\d@$!%*?&]{8,}$';

  // Clés de stockage local
  static const String userTokenKey = 'user_token';
  static const String userDataKey = 'user_data';
  static const String favoritesKey = 'favorites';
  static const String searchHistoryKey = 'search_history';
  static const String settingsKey = 'app_settings';
  static const String onboardingSeenKey = 'onboarding_seen';

  // Configuration de cache
  static const Duration cacheExpiration = Duration(hours: 24);
  static const int maxCacheSize = 100; // en MB

  // Valeurs par défaut
  static const int defaultBedroomCount = 1;
  static const int defaultBathroomCount = 1;
  static const double defaultRating = 0.0;
  static const String defaultCurrency = 'FCFA';
  static const String defaultLanguage = 'fr';
  static const String defaultCountry = 'CI'; // Côte d'Ivoire

  // Configuration des notifications
  static const String fcmTopicNews = 'news';
  static const String fcmTopicPromotions = 'promotions';
  static const String fcmTopicPriceAlerts = 'price_alerts';

  // Formats de date
  static const String dateFormat = 'dd/MM/yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';

  // Configuration des cartes
  static const double defaultLatitude = 5.345317; // Abidjan
  static const double defaultLongitude = -4.024429;
  static const double defaultZoom = 12.0;
  static const double maxZoom = 18.0;
  static const double minZoom = 8.0;
}

class AppImages {
  // Chemin vers les assets d'images
  static const String _basePath = 'assets/images/';

  // Logo et icônes
  static const String logo = '${_basePath}logo.png';
  static const String logoWhite = '${_basePath}logo_white.png';
  static const String appIcon = '${_basePath}app_icon.png';

  // Illustrations
  static const String onboarding1 = '${_basePath}onboarding_1.png';
  static const String onboarding2 = '${_basePath}onboarding_2.png';
  static const String onboarding3 = '${_basePath}onboarding_3.png';
  static const String emptyFavorites = '${_basePath}empty_favorites.png';
  static const String emptySearch = '${_basePath}empty_search.png';
  static const String noInternet = '${_basePath}no_internet.png';
  static const String errorImage = '${_basePath}error.png';

  // Placeholders
  static const String propertyPlaceholder =
      '${_basePath}property_placeholder.png';
  static const String userPlaceholder = '${_basePath}user_placeholder.png';
}

class AppIcons {
  // Chemin vers les assets d'icônes
  static const String _basePath = 'assets/icons/';

  // Icônes spécifiques à l'app
  static const String house = '${_basePath}house.svg';
  static const String apartment = '${_basePath}apartment.svg';
  static const String villa = '${_basePath}villa.svg';
  static const String studio = '${_basePath}studio.svg';
  static const String penthouse = '${_basePath}penthouse.svg';
  static const String loft = '${_basePath}loft.svg';
}

class AppColors {
  // Couleurs principales
  static const Color primary = Color(0xFF2E3E5C);
  static const Color secondary = Color(0xFF4A90E2);
  static const Color accent = Color(0xFFFF5252);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFB800);
  static const Color error = Color(0xFFFF5252);
  static const Color info = Color(0xFF2196F3);

  // Couleurs neutres
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color lightGrey = Color(0xFFF5F5F5);
  static const Color darkGrey = Color(0xFF424242);

  // Couleurs de background
  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBackground = Color(0xFFFFFFFF);

  // Couleurs de texte
  static const Color textPrimary = Color(0xFF2E3E5C);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textDisabled = Color(0xFFBDBDBD);

  // Couleurs d'état
  static const Color online = Color(0xFF4CAF50);
  static const Color offline = Color(0xFF9E9E9E);
  static const Color premium = Color(0xFFFFD700);
}

class AppTextStyles {
  // Styles de titre
  static const TextStyle h1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle h2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle h3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle h4 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // Styles de corps de texte
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  );

  // Styles de bouton
  static const TextStyle buttonLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static const TextStyle buttonMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  // Styles spéciaux
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  );

  static const TextStyle overline = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    letterSpacing: 1.5,
  );
}
