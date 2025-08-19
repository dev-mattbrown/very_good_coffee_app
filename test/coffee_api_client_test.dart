// test/coffee_api_client_test.dart
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:very_good_coffee_app/data/coffee_api_client.dart';

class _MockDio extends Mock implements Dio {}

void main() {
  test('parses url from random.json', () async {
    final dio = _MockDio();
    when(() => dio.get(any())).thenAnswer(
      (_) async => Response(requestOptions: RequestOptions(), statusCode: 200, data: {'file': 'https://x/y.jpg'}),
    );
    final client = CoffeeApiClient(dio);
    expect(await client.getRandomCoffeeUrl(), 'https://x/y.jpg');
  });

  test('throws on bad payload', () async {
    final dio = _MockDio();
    when(
      () => dio.get(any()),
    ).thenAnswer((_) async => Response(requestOptions: RequestOptions(), statusCode: 200, data: {}));
    final client = CoffeeApiClient(dio);
    expect(() => client.getRandomCoffeeUrl(), throwsA(isA<Exception>()));
  });
}
