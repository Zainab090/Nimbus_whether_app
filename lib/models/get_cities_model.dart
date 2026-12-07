// To parse this JSON data, do
//
//     final getCitiesModel = getCitiesModelFromJson(jsonString);

import 'dart:convert';

GetCitiesModel getCitiesModelFromJson(String str) => GetCitiesModel.fromJson(json.decode(str));

String getCitiesModelToJson(GetCitiesModel data) => json.encode(data.toJson());

class GetCitiesModel {
  final List<Cities>? data;
  final Meta? meta;

  GetCitiesModel({
    this.data,
    this.meta,
  });

  factory GetCitiesModel.fromJson(Map<String, dynamic> json) => GetCitiesModel(
    data: json["data"] == null ? [] : List<Cities>.from(json["data"]!.map((x) => Cities.fromJson(x))),
    meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
  );

  Map<String, dynamic> toJson() => {
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "meta": meta?.toJson(),
  };
}

class Cities {
  final String? id;
  final String? name;
  final String? country;
  final String? region;
  final String? tagline;
  final int? population;
  final Weather? weather;

  Cities({
    this.id,
    this.name,
    this.country,
    this.region,
    this.tagline,
    this.population,
    this.weather,
  });

  factory Cities.fromJson(Map<String, dynamic> json) => Cities(
    id: json["id"],
    name: json["name"],
    country: json["country"],
    region: json["region"],
    tagline: json["tagline"],
    population: json["population"],
    weather: json["weather"] == null ? null : Weather.fromJson(json["weather"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "country": country,
    "region": region,
    "tagline": tagline,
    "population": population,
    "weather": weather?.toJson(),
  };
}

class Weather {
  final double? temperatureC;
  final Condition? condition;

  Weather({
    this.temperatureC,
    this.condition,
  });

  factory Weather.fromJson(Map<String, dynamic> json) => Weather(
    temperatureC: json["temperatureC"]?.toDouble(),
    condition: json["condition"] == null ? null : Condition.fromJson(json["condition"]),
  );

  Map<String, dynamic> toJson() => {
    "temperatureC": temperatureC,
    "condition": condition?.toJson(),
  };
}

class Condition {
  final String? code;
  final String? label;
  final String? icon;

  Condition({
    this.code,
    this.label,
    this.icon,
  });

  factory Condition.fromJson(Map<String, dynamic> json) => Condition(
    code: json["code"],
    label: json["label"],
    icon: json["icon"],
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "label": label,
    "icon": icon,
  };
}

class Meta {
  final int? page;
  final int? limit;
  final int? total;
  final int? totalPages;
  final bool? hasNext;
  final bool? hasPrev;

  Meta({
    this.page,
    this.limit,
    this.total,
    this.totalPages,
    this.hasNext,
    this.hasPrev,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    page: json["page"],
    limit: json["limit"],
    total: json["total"],
    totalPages: json["totalPages"],
    hasNext: json["hasNext"],
    hasPrev: json["hasPrev"],
  );

  Map<String, dynamic> toJson() => {
    "page": page,
    "limit": limit,
    "total": total,
    "totalPages": totalPages,
    "hasNext": hasNext,
    "hasPrev": hasPrev,
  };
}

class RegionModel {
  final String name;
  final int count;

  RegionModel({
    required this.name,
    required this.count,
  });

  factory RegionModel.fromJson(Map<String, dynamic> json) {
    return RegionModel(
      name: json['name'] ?? '',
      count: json['count'] ?? 0,
    );
  }
}
