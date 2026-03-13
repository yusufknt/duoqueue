/// API & external service constants
class ApiConstants {
  ApiConstants._();

  // Supabase - set via environment / .env
  static const String supabaseUrl = '';
  static const String supabaseAnonKey = '';

  // Riot API (used via Supabase Edge Function proxy)
  static const String riotApiBaseUrl = 'https://tr1.api.riotgames.com';
}
