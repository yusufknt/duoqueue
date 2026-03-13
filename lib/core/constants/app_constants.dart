/// App-wide constants (Phase 1)
class AppConstants {
  AppConstants._();

  static const String appName = 'DuoQueue';

  // Server options (doc.md: TR, EUW, NA)
  static const List<String> servers = ['TR', 'EUW', 'NA', 'EUNE'];

  // Lane options
  static const List<String> lanes = [
    'top',
    'jungle',
    'mid',
    'adc',
    'support',
  ];

  // Playstyle (doc.md: Tryhard, Chill, Fun)
  static const List<String> playstyles = ['tryhard', 'chill', 'fun'];
}
