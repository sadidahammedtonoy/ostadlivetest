import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ostadlivetest/App/urls.dart';
import 'package:ostadlivetest/UI/features/Model/product_model.dart';

class home_controller extends GetxController{

  var all_products = [].obs;
  Future<void> load_product() async {
    try {
      final response = await http.get(
        Uri.parse(urls.get_product)
      );
      if(response.statusCode == 200){
        final responseBody = jsonDecode(response.body);
        for(var product in responseBody['data']){
          all_products.add(product_model(ProductName: product['ProductName'], ProductCode: product['ProductCode'], img: product['Img'], Qty: product['Qty'], UnitPrice: product['UnitPrice'], TotalPrice: product['TotalPrice']));
        }
        print(all_products);
      }else{
        Get.snackbar("Error", "Something went wrong");
      }
    }catch(e){
      debugPrint(e.toString());
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    load_product();
  }

}