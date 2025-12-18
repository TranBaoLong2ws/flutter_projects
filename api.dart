import 'package:dio/dio.dart';
import 'package:flutter_nhom3/model/product.dart';

class Api {
  Future<List<Product>> getAllproduct() async {
    var dio = Dio();
    var response = await dio.request("https://fakestoreapi.com/products");
    List<Product> lsProduct = [];
    if (response.statusCode == 200) {
      print(response.data);
      List data = response.data;
      lsProduct = data.map((x) => Product.fromJson(x)).toList();
    } else {
      print(response.statusMessage);
    }

    return lsProduct;
  }
}

var test_api = Api();
