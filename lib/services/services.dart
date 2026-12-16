import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'request.dart';

class Services {
  static final Services _singleton = Services._internal();

  factory Services() => _singleton;

  Services._internal();

  Future<http.Response?> get({
    required String host,
    required String path,
  }) async {
    String Url = "$host$path";
    final request = RequestModel(baseUrl: Url);

    // request.url = "${request.url}$path";

    try {
      final url = Uri.parse(request.url);

      return await http // forgot to add return in session
          .get(url, headers: request.headers)
          .timeout(Duration(seconds: 15));
    } catch (e) {
      debugPrint("Request Error: $e");
      return null;
    }
  }
}
