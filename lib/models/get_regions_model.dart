// To parse this JSON data, do
//
//     final getRegions = getRegionsFromJson(jsonString);

import 'dart:convert';

GetRegions getRegionsFromJson(String str) => GetRegions.fromJson(json.decode(str));

String getRegionsToJson(GetRegions data) => json.encode(data.toJson());

class GetRegions {

  final List<Region>? data;

  GetRegions({
    this.data,
  });

  factory GetRegions.fromJson(Map<String, dynamic> json) => GetRegions(
    data: json["data"] == null ? [] : List<Region>.from(json["data"]!.map((x) => Region.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Region {
  final String? name;
  final int? count;
   bool isSelected;

  Region({
    this.name,
    this.count,
    this.isSelected=false,
  });

  factory Region.fromJson(Map<String, dynamic> json) => Region(
    name: json["name"],
    count: json["count"],
    isSelected: json["isSelected"] ??false
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "count": count,
    "isSelected": isSelected,
  };
}
