class RssServiceConfig {
  const RssServiceConfig({required this.requestTimeout});

  static const defaults = RssServiceConfig(
    requestTimeout: Duration(seconds: 15),
  );

  final Duration requestTimeout;
}
