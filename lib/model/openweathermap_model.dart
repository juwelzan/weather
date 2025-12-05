class OpenweathermapModel {
  final double temp;
  final int humidity;
  final int visibility;
  final double windSpeed;
  final String weather;

  OpenweathermapModel({
    required this.temp,
    required this.humidity,
    required this.visibility,
    required this.windSpeed,
    required this.weather,
  });

  factory OpenweathermapModel.fromJson(Map<String, dynamic> json) {
    return OpenweathermapModel(
      temp: json["main"]["temp"],
      humidity: json["main"]["humidity"],
      visibility: json["visibility"],
      windSpeed: json["wind"]["speed"],
      weather: json["weather"][0]["description"],
    );
  }
}
