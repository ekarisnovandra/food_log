import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:foodlog/services/food_api_service.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('Filter Indonesia dikirim ke server serta bahasa id digunakan', () async {
    late Uri requested;
    final client = MockClient((request) async {
      requested = request.url;
      return http.Response(jsonEncode({
        'products': [
          {
            'code': '123',
            'product_name_id': 'Mi Instan',
            'product_name': 'Instant Noodles',
            'brands': 'Contoh',
            'nutriments': {'energy-kcal_100g': 440, 'proteins_100g': 9},
          }
        ]
      }), 200);
    });
    final service = FoodApiService(client: client);
    final results = await service.searchFoods('mi', indonesiaOnly: true);
    expect(requested.queryParameters['tagtype_0'], 'countries');
    expect(requested.queryParameters['tag_0'], 'Indonesia');
    expect(requested.queryParameters['lc'], 'id');
    expect(results.single.name, 'Mi Instan');
    client.close();
  });

  test('Pencarian global tidak mengirim filter negara', () async {
    late Uri requested;
    final client = MockClient((request) async {
      requested = request.url;
      return http.Response('{"products":[]}', 200);
    });
    final service = FoodApiService(client: client);
    expect(await service.searchFoods('oatmeal', indonesiaOnly: false), isEmpty);
    expect(requested.queryParameters.containsKey('tagtype_0'), isFalse);
    client.close();
  });

  test('Server limit dilaporkan sebagai pesan pengguna', () async {
    final client = MockClient((request) async => http.Response('busy', 429));
    final service = FoodApiService(client: client);
    await expectLater(service.searchFoods('susu'),
        throwsA(isA<FoodApiException>()));
    client.close();
  });
}
