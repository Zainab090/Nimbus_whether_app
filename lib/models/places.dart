// To parse this JSON data, do
//
//     final pLaces = pLacesFromJson(jsonString);

import 'dart:convert';

PLaces pLacesFromJson(String str) => PLaces.fromJson(json.decode(str));

String pLacesToJson(PLaces data) => json.encode(data.toJson());

class PLaces {
  final List<Places>? data;

  PLaces({
    this.data,
  });

  factory PLaces.fromJson(Map<String, dynamic> json) => PLaces(
    data: json["data"] == null ? [] : List<Places>.from(json["data"]!.map((x) => Places.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Places {
  final String? id;
  final String? name;
  final String? type;

  Places({
    this.id,
    this.name,
    this.type,
  });

  factory Places.fromJson(Map<String, dynamic> json) => Places(
    id: json["id"],
    name: json["name"],
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "type": type,
  };
}
