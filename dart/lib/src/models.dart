/// Response models for the Website Images Scraper API.

/// API Response wrapper.
class WebimagescraperResponse {
  final String status;
  final dynamic error;
  final WebimagescraperData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WebimagescraperResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WebimagescraperResponse.fromJson(Map<String, dynamic> json) => WebimagescraperResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WebimagescraperData.fromJson(json['data']) : null,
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

/// Response data for the Website Images Scraper API.

class WebimagescraperData {
  String? url;
  num? imageCount;
  num? externalImageCount;
  num? internalImageCount;
  List<WebimagescraperDataImagesItem>? images;
  List<dynamic>? uniqueDomains;
  bool? maxLinksReached;

  WebimagescraperData({
    this.url,
    this.imageCount,
    this.externalImageCount,
    this.internalImageCount,
    this.images,
    this.uniqueDomains,
    this.maxLinksReached,
  });

  factory WebimagescraperData.fromJson(Map<String, dynamic> json) => WebimagescraperData(
      url: json['url'],
      imageCount: json['imageCount'],
      externalImageCount: json['externalImageCount'],
      internalImageCount: json['internalImageCount'],
      images: (json['images'] as List?)?.map((e) => WebimagescraperDataImagesItem.fromJson(e)).toList(),
      uniqueDomains: (json['uniqueDomains'] as List?)?.cast<dynamic>(),
      maxLinksReached: json['maxLinksReached'],
    );
}

class WebimagescraperDataImagesItem {
  String? src;
  bool? external;

  WebimagescraperDataImagesItem({
    this.src,
    this.external,
  });

  factory WebimagescraperDataImagesItem.fromJson(Map<String, dynamic> json) => WebimagescraperDataImagesItem(
      src: json['src'],
      external: json['external'],
    );
}

class WebimagescraperRequest {
  String url;

  WebimagescraperRequest({
    required this.url,
  });

  Map<String, dynamic> toJson() => {
      'url': url,
    };
}
