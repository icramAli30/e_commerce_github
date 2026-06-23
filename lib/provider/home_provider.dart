import 'package:http/http.dart' as http;

class Home_Provider {
  Future<http.Response> getAllProducts() async {
    String url = "https://fakestoreapi.com/products";
    Map<String, String> headers = {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };
    http.Response response = await http.get(Uri.parse(url), headers: headers);
    return response;
  }
}
