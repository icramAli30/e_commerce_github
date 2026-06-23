import 'dart:convert';

import 'package:http/http.dart' as http;

class Auth_Providers {
  Future<http.Response> UserCrate(String email, String password) async {
    String url = "https://fakestoreapi.com/users";
    Map<String, String> headers = {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };
    Map<String, dynamic> body = {'email': email, 'password': password};
    http.Response response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: json.encode(body),
    );
    return response;
  }

  Future<http.Response> UserLogin(String email, String password) async {
    String url = "https://fakestoreapi.com/users";
    Map<String, String> headers = {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };
    Map<String, dynamic> body = {'email': email, 'password': password};
    http.Response response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: json.encode(body),
    );
    return response;
  }
}
