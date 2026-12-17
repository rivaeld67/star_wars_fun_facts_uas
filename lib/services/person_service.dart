import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/person.dart';

class PersonService {
  /// Mengambil data semua tokoh sekaligus. Seluruh permintaan dikirim
  /// bersamaan, lalu Future.wait menunggu sampai semuanya selesai.
  /// Jika satu permintaan gagal, seluruh proses dianggap gagal.
  Future<List<Person>> fetchResidents(List<String> urls) {
    return Future.wait(urls.map(_fetchOne));
  }

  Future<Person> _fetchOne(String url) async {
    final res =
        await http.get(Uri.parse(url)).timeout(const Duration(seconds: 15));
    if (res.statusCode != 200) {
      throw Exception('Gagal memuat $url (HTTP ${res.statusCode})');
    }
    return Person.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }
}
