// To parse this JSON data, do
//
//     final getRegions = getRegionsFromJson(jsonString);

import 'dart:convert';

GetRegions getRegionsFromJson(String str) => GetRegions.fromJson(json.decode(str));

String getRegionsToJson(GetRegions data) => json.encode(data.toJson());

class GetRegions {
  final List<Regions>? data;

  GetRegions({
    this.data,
  });

  factory GetRegions.fromJson(Map<String, dynamic> json) => GetRegions(
    data: json["data"] == null ? [] : List<Regions>.from(json["data"]!.map((x) => Regions.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Regions {
  final String? name;
  final int? count;

  Regions({
    this.name,
    this.count,
  });

  factory Regions.fromJson(Map<String, dynamic> json) => Regions(
    name: json["name"],
    count: json["count"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "count": count,
  };
}
