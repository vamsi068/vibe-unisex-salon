class SupabaseConfig {
  SupabaseConfig._();

  static const String restBaseUrl = String.fromEnvironment(
    'SUPABASE_REST_URL',
    defaultValue: 'https://uqsiiyswydlqckoyzcik.supabase.co/rest/v1',
  );

  static const String publishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
    defaultValue: 'sb_publishable_VzCx2SXu-Aey_CTKgzIOPQ_5fVZ6dMZ',
  );

  /// Headers for Supabase Data API with the modern `sb_publishable_...` key.
  /// Publishable keys are opaque strings (not JWTs), so they are passed in
  /// `apikey` only (never in `Authorization: Bearer`).
  static Map<String, String> get headers => const {
        'apikey': publishableKey,
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      };
}
