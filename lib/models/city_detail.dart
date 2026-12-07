// To parse this JSON data, do
//
//     final city = cityFromJson(jsonString);

import 'dart:convert';

City cityFromJson(String str) => City.fromJson(json.decode(str));

String cityToJson(City data) => json.encode(data.toJson());

class City {
  final GetCityDetail? data;

  City({
    this.data,
  });

  factory City.fromJson(Map<String, dynamic> json) => City(
    data: json["data"] == null ? null : GetCityDetail.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "data": data?.toJson(),
  };
}

class GetCityDetail {
  final String? id;
  final String? name;
  final String? country;
  final String? region;
  final String? tagline;
  final int? population;
  final Coordinates? coordinates;
  final String? timezone;

  GetCityDetail({
    this.id,
    this.name,
    this.country,
    this.region,
    this.tagline,
    this.population,
    this.coordinates,
    this.timezone,
  });

  factory GetCityDetail.fromJson(Map<String, dynamic> json) => GetCityDetail(
    id: json["id"],
    name: json["name"],
    country: json["country"],
    region: json["region"],
    tagline: json["tagline"],
    population: json["population"],
    coordinates: json["coordinates"] == null ? null : Coordinates.fromJson(json["coordinates"]),
    timezone: json["timezone"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "country": country,
    "region": region,
    "tagline": tagline,
    "population": population,
    "coordinates": coordinates?.toJson(),
    "timezone": timezone,
  };
}

class Coordinates {
  final double? lat;
  final double? lon;

  Coordinates({
    this.lat,
    this.lon,
  });

  factory Coordinates.fromJson(Map<String, dynamic> json) => Coordinates(
    lat: json["lat"]?.toDouble(),
    lon: json["lon"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "lat": lat,
    "lon": lon,
  };
}
