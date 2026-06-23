import 'package:e_commerce/provider/auth_providers.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Auth_Controllers extends GetxController {
  Auth_Providers auth_providers = Auth_Providers();
  bool isLoading = false;
  createUser(String email, String password) async {
    try {
      isLoading = true;
      update();
      http.Response response = await auth_providers.UserCrate(email, password);
      print(response.body);
      print(response.statusCode);
    } catch (e) {
      print(e);
    }
  }

  loginUser(String email, String password) async {
    try {
      isLoading = true;
      update();
      http.Response response = await auth_providers.UserLogin(email, password);

      print(response.statusCode);
      isLoading = false;
      update();
    } catch (e) {
      print(e);
    }
  }
}
