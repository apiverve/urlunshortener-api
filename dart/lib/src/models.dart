/// Response models for the URL Unshortener API.

/// API Response wrapper.
class UrlunshortenerResponse {
  final String status;
  final dynamic error;
  final UrlunshortenerData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UrlunshortenerResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UrlunshortenerResponse.fromJson(Map<String, dynamic> json) => UrlunshortenerResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UrlunshortenerData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the URL Unshortener API.

class UrlunshortenerData {
  String? source;
  String? destination;
  bool? unshortened;
  num? redirectCount;
  String? destinationDomain;
  List<String>? redirectChain;
  num? finalStatusCode;
  bool? isShortener;
  List<UrlunshortenerDataHopsItem>? hops;
  bool? loopDetected;
  bool? httpsDowngrade;
  bool? destinationPhishing;

  UrlunshortenerData({
    this.source,
    this.destination,
    this.unshortened,
    this.redirectCount,
    this.destinationDomain,
    this.redirectChain,
    this.finalStatusCode,
    this.isShortener,
    this.hops,
    this.loopDetected,
    this.httpsDowngrade,
    this.destinationPhishing,
  });

  factory UrlunshortenerData.fromJson(Map<String, dynamic> json) => UrlunshortenerData(
      source: json['source'],
      destination: json['destination'],
      unshortened: json['unshortened'],
      redirectCount: json['redirectCount'],
      destinationDomain: json['destinationDomain'],
      redirectChain: (json['redirectChain'] as List?)?.cast<String>(),
      finalStatusCode: json['finalStatusCode'],
      isShortener: json['isShortener'],
      hops: (json['hops'] as List?)?.map((e) => UrlunshortenerDataHopsItem.fromJson(e)).toList(),
      loopDetected: json['loopDetected'],
      httpsDowngrade: json['httpsDowngrade'],
      destinationPhishing: json['destinationPhishing'],
    );
}

class UrlunshortenerDataHopsItem {
  String? url;
  num? status;

  UrlunshortenerDataHopsItem({
    this.url,
    this.status,
  });

  factory UrlunshortenerDataHopsItem.fromJson(Map<String, dynamic> json) => UrlunshortenerDataHopsItem(
      url: json['url'],
      status: json['status'],
    );
}

class UrlunshortenerRequest {
  String url;

  UrlunshortenerRequest({
    required this.url,
  });

  Map<String, dynamic> toJson() => {
      'url': url,
    };
}
