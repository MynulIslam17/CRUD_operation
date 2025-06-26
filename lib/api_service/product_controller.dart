import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';
import '../utils/urls.dart';

class ApiController{

  List<Data> products=[];

  Future<void> fetchProducts() async{

   try{
     final uri=Uri.parse(ApiUrls.readProductsUrl);
     final response=await http.get(uri);

     if(response.statusCode==200){

       final jsonObject=jsonDecode(response.body);
       ProductModel model=ProductModel.fromJson(jsonObject);
       products=model.data ?? [];


     }else{
       throw Exception("Failed to fetch products. Status code: ${response.statusCode}");
     }


   }catch (e){
     rethrow;

   }


  }

  Future<bool> deleteData(String id) async{

   String dltUrl=ApiUrls.deleteProductByIdUrl(id);

   try{

     final uri=Uri.parse(dltUrl);
     final  deleteResponse=await http.get(uri);

     if(deleteResponse.statusCode==200){
        fetchProducts();
       return true;
     }else{
       return false;
     }

   }catch (e){
    rethrow;
   }


  }

  Future<bool> createData(Data product) async{

    final uri=Uri.parse(ApiUrls.createProductUrl);

    try{
      final response= await http.post(uri,
       headers: {
         "Content-Type": "application/json",

       },
        body: jsonEncode(product.toJson())
      );

      if(response.statusCode==200){
        fetchProducts();
        return true;
      }else{
        return false;
      }

    }catch (e){
      rethrow;
    }

  }


  Future<bool> updateData(Data product) async{

    final uri=Uri.parse(ApiUrls.updateProductById(product.sId!));
     final response= await http.post(uri,
       headers: {
         "Content-Type": "application/json",
       },
       body:jsonEncode(product.toJson())
     );

   if(response.statusCode==200){
     fetchProducts();
     return true;
   }else{
     return false;
   }



  }



}
