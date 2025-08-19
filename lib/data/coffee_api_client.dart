import 'package:dio/dio.dart';

class CoffeeApiClient {
  CoffeeApiClient(this._dio);
  final Dio _dio;

  Future<String> getRandomCoffeeUrl() async {
    final res = await _dio.get('https://coffee.alexflipnote.dev/random.json');
    if (res.statusCode == 200 && res.data is Map && res.data['file'] is String) {
      return res.data['file'] as String;
    }
    throw Exception('Invalid response from Coffee API');
  }
}
