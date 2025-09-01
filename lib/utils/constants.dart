// utils/constants.dart
class AppConstants {
  // Nom de l’application
  static const String appName = "HadaraAccess";

  // API Keys (exemple, si tu utilises une API Maps ou autre)
  static const String googleMapsApiKey = "YOUR_API_KEY";

  // Messages standards
  static const String welcomeMessage = "Bienvenue dans HadaraAccess";
  static const String mosqueDescription =
      "Découvrez virtuellement les différents lieux de la Grande Mosquée de Tivaouane.";

  // Durées (par exemple pour audio, animations, etc.)
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);

  // URL backend (si tu as un serveur)
  static const String baseUrl = "https://api.hadaraaccess.sn";

  // Fichiers audio de base
  static const List<String> audioGuides = [
    "assets/audio/introduction.mp3",
    "assets/audio/salle_principale.mp3",
    "assets/audio/minaret.mp3",
  ];
}
