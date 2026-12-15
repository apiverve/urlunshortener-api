/// URL Unshortener API client for Dart/Flutter
///
/// URL Unshortener expands shortened links to reveal their final destination URL and destination domain. Send any short link to inspect the resolved address, redirect count, final HTTP status and whether the link's own domain is a known URL shortener; paid plans add the full redirect chain with each hop's status, a phishing check on the destination, and loop and HTTPS-downgrade flags.
///
/// For more information, visit: https://apiverve.com/marketplace/urlunshortener?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_urlunshortener;

export 'src/client.dart';
export 'src/models.dart';
