import 'dart:convert';

import 'package:e_commerce/models/product_Model.dart';
import 'package:e_commerce/provider/home_provider.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Home_Controllers extends GetxController {
  List<productModels> allproducts = [];
  Home_Provider home_provider = Home_Provider();

  @override
  void onInit() {
    getAllProducts();
    super.onInit();
  }

  void getAllProducts() async {
    try {
      http.Response response = await home_provider.getAllProducts();
      print('code' + response.statusCode.toString());
      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);
        for (var item in data) {
          allproducts.add(productModels.fromJson(item));
        }
      }
      print(allproducts);
      update();
    } catch (e) {
      print(e);
    }
  }
}
