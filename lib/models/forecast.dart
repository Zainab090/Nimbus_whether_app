// To parse this JSON data, do
//
//     final forecast = forecastFromJson(jsonString);

import 'dart:convert';

Forecast forecastFromJson(String str) => Forecast.fromJson(json.decode(str));

String forecastToJson(Forecast data) => json.encode(data.toJson());

class Forecast {
  final List<GetForecast>? data;
  final Meta? meta;

  Forecast({
    this.data,
    this.meta,
  });

  factory Forecast.fromJson(Map<String, dynamic> json) => Forecast(
    data: json["data"] == null ? [] : List<GetForecast>.from(json["data"]!.map((x) => GetForecast.fromJson(x))),
    meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
  );

  Map<String, dynamic> toJson() => {
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "meta": meta?.toJson(),
  };
}

class GetForecast {
  final DateTime? date;
  final String? weekday;
  final double? highC;
  final double? lowC;
  final int? rainChance;
  final Condition? condition;

  GetForecast({
    this.date,
    this.weekday,
    this.highC,
    this.lowC,
    this.rainChance,
    this.condition,
  });

  factory GetForecast.fromJson(Map<String, dynamic> json) => GetForecast(
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
    weekday: json["weekday"],
    highC: json["highC"]?.toDouble(),
    lowC: json["lowC"]?.toDouble(),
    rainChance: json["rainChance"],
    condition: json["condition"] == null ? null : Condition.fromJson(json["condition"]),
  );

  Map<String, dynamic> toJson() => {
    "date": date == null ? null : "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
    "weekday": weekday,
    "highC": highC,
    "lowC": lowC,
    "rainChance": rainChance,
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
  final int? days;

  Meta({
    this.days,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    days: json["days"],
  );

  Map<String, dynamic> toJson() => {
    "days": days,
  };
}
