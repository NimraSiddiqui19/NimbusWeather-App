// To parse this JSON data, do
//
//     final getFavModel = getFavModelFromJson(jsonString);

import 'dart:convert';

GetFavModel getFavModelFromJson(String str) => GetFavModel.fromJson(json.decode(str));

String getFavModelToJson(GetFavModel data) => json.encode(data.toJson());

class GetFavModel {
  final List<Favorites>? data;
  final Meta? meta;

  GetFavModel({
    this.data,
    this.meta,
  });

  factory GetFavModel.fromJson(Map<String, dynamic> json) => GetFavModel(
    data: json["data"] == null ? [] : List<Favorites>.from(json["data"]!.map((x) => Favorites.fromJson(x))),
    meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
  );

  Map<String, dynamic> toJson() => {
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "meta": meta?.toJson(),
  };
}

class Favorites {
  final int? id;
   String? note;
  final DateTime? createdAt;
  final City? city;

  Favorites({
    this.id,
    this.note,
    this.createdAt,
    this.city,
  });

  factory Favorites.fromJson(Map<String, dynamic> json) => Favorites(
    id: json["id"],
    note: json["note"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    city: json["city"] == null ? null : City.fromJson(json["city"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "note": note,
    "createdAt": createdAt?.toIso8601String(),
    "city": city?.toJson(),
  };
}

class City {
  final String? id;
  final String? name;
  final String? country;
  final Weather? weather;

  City({
    this.id,
    this.name,
    this.country,
    this.weather,
  });

  factory City.fromJson(Map<String, dynamic> json) => City(
    id: json["id"],
    name: json["name"],
    country: json["country"],
    weather: json["weather"] == null ? null : Weather.fromJson(json["weather"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "country": country,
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
  final int? total;

  Meta({
    this.total,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    total: json["total"],
  );

  Map<String, dynamic> toJson() => {
    "total": total,
  };
}
