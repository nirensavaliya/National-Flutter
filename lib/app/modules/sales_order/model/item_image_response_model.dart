class ItemImageResponse {
  List<ItemImageData>? data;
  int? statusCode;
  String? responseMsg;

  ItemImageResponse({this.data, this.statusCode, this.responseMsg});

  factory ItemImageResponse.fromJson(Map<String, dynamic> json) {
    return ItemImageResponse(
      data: json['data'] == null
          ? []
          : (json['data'] as List).map((e) => ItemImageData.fromJson(e)).toList(),
      statusCode: json['statusCode'],
      responseMsg: json['responseMsg'],
    );
  }
}

class ItemImageData {
  String? imageurl;
  String? color;

  ItemImageData({this.imageurl, this.color});

  factory ItemImageData.fromJson(Map<String, dynamic> json) =>
      ItemImageData(imageurl: json['imageurl'], color: json['color']);
}