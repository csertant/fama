class RemoteDataServiceConfig {
  const RemoteDataServiceConfig({
    required this.recommendationsUrl,
    required this.requestTimeout,
    required this.schemaVersion,
  });

  static const defaults = RemoteDataServiceConfig(
    recommendationsUrl: 'https://csertant.github.io/fama-config/sources.json',
    requestTimeout: Duration(seconds: 15),
    schemaVersion: 1,
  );

  final String recommendationsUrl;
  final Duration requestTimeout;
  final int schemaVersion;
}
