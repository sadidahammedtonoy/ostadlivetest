import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ostadlivetest/UI/features/Model/product_model.dart';
import '../Controller/controller.dart';

class home extends StatelessWidget {
  home({super.key});
  final controller = Get.put(home_controller());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product List"),
        centerTitle: true,
      ),
      body: SafeArea(child: Obx(() => ListView.separated(itemBuilder: (context, index){
        product_model product = controller.all_products[index];
        return controller.all_products.isEmpty ? Center(child: Text("No products available."),) : Padding(
          padding: const EdgeInsets.all(15.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey,
              ),
              child: Column(
                children: [
                  product.img.isNotEmpty ? Image.network("${product.img}") : SizedBox(height: 150, width: double.infinity, child: Placeholder(),),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text("${product.ProductName}", maxLines:1 , style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),)),
                        Expanded(child: Text("Product Code: ${product.ProductCode}", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),)),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Price: ${product.UnitPrice}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),),
                        Text("Available units: ${product.Qty}", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),),
                      ],
                    ),
                  ),
                  Text("Total in stock: ${product.TotalPrice}", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),),



                ],
              ),
            ),
          ),
        );
      }, separatorBuilder: (context, index) => const SizedBox(height: 10,), itemCount: controller.all_products.length))),
    );
  }
}
