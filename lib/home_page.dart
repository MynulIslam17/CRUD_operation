
import 'dart:convert';


import 'package:api_call2/api_service/product_controller.dart';
import 'package:api_call2/models/product_model.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'widget/product_card.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  ApiController controller=ApiController(); // create obbject of apicontrollerr class
  bool isLoaded=false;


    Future<void>fetchData() async{
      try{
        await controller.fetchProducts();
      }catch(e){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));


      }finally{
        setState(() {
          isLoaded=true;
        });

      }

    }

    @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchData();
  }

  void productDialog({Data ? product}){

    final TextEditingController productNameController=TextEditingController(
    text: product?.productName ?? ""
    );
    final TextEditingController productImageController=TextEditingController(
      text: product?.img ?? ""
    );
    final TextEditingController quantityController=TextEditingController(
      text: product?.qty.toString() ?? ""
    );
    final TextEditingController unitPriceController=TextEditingController(
      text: product?.unitPrice.toString() ?? ""
    );
    final TextEditingController totalPriceController=TextEditingController(
      text: product?.totalPrice.toString() ?? ""
    );


     showDialog(context: context, builder: (context){

       return AlertDialog(
         title: Text(product!=null ? "Edit data" : "Add new data"),
         backgroundColor: Colors.red.shade100,
         content:Container(
            width: MediaQuery.of(context).size.width*0.6,

           child: Column(
             mainAxisSize:MainAxisSize.min,
             children: [
               TextField(
                 controller: productNameController,
                 keyboardType: TextInputType.name,
                 decoration: InputDecoration(
                   hintText:"Product name"
                 ),
               ),
               TextField(
                 controller: productImageController,
                maxLines: 3,
                 keyboardType: TextInputType.url,
                 decoration: InputDecoration(
                   hintText: "ImageUrl"
                 ),
               ),
               TextField(
                 controller: quantityController,
                 keyboardType: TextInputType.number,
                 decoration: InputDecoration(
                   hintText: "Quantity"
                 ),
               ),
               TextField(
                 controller: unitPriceController,
                 keyboardType: TextInputType.number,
                 decoration:InputDecoration(
                   hintText: "Unit price"
                 ),
               ),
               TextField(
                 controller: totalPriceController,
                 keyboardType: TextInputType.number,
                 decoration: InputDecoration(
                   hintText: "Total Price"
                 ),
               ),
               SizedBox(
                 height:20,
               ),

               ElevatedButton(
                 onPressed: () async {

                     // 1. Collect input values
                     String pName=productNameController.text.trim();
                     String pImage=productImageController.text.trim();
                     String squantity=quantityController.text.trim();
                     String sunitPrice=unitPriceController.text.trim();
                     String stotalPrice=totalPriceController.text.trim();

                     // 2. Validate fields
                     if(pName.isEmpty || pImage.isEmpty || squantity.isEmpty || sunitPrice.isEmpty || stotalPrice.isEmpty){

                       ScaffoldMessenger.of(context).showSnackBar(
                           SnackBar(content: Text("All field must be field"),
                           )
                       );

                       return; // if empty then program can't go below

                     }

                     // 3. Convert to int
                     int quantity= int.tryParse(squantity) ?? 0;
                     int unitPrice=int.tryParse(sunitPrice) ?? 0;
                     int totalPrice=int.tryParse(stotalPrice) ?? 0;


                     // 4. Create new product object
                     Data newData=Data(
                         productName: pName,
                         productCode: DateTime.now().microsecondsSinceEpoch,
                         img: pImage,
                         qty: quantity,
                         unitPrice: unitPrice,
                         totalPrice: totalPrice
                     );

                   if(product!=null){
                     newData.sId=product.sId;
                   }
                     bool success;

                     // 5. Send to API
                     try{

                       if(product!=null){ // if product available then edit
                         success=await controller.updateData(newData);
                       }else{ // otherwise create new product
                         success=await controller.createData(newData);
                       }

                       // 6. Handle response
                       if(success){
                         await controller.fetchProducts();
                         setState(() {

                         });
                         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(product!=null ? "Product updated" :"Created new product")));

                         // 7. Clear inputs and close dialog
                         productNameController.clear();
                         productImageController.clear();
                         quantityController.clear();
                         unitPriceController.clear();
                         totalPriceController.clear();
                         Navigator.pop(context); // close the dialog

                       }else{
                         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Failed to create product")));
                       }

                     }catch (e){
                       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Failed to create product")));  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Something went wrong: $e")));
                     }

                   }

                 ,
                   child: Text(product==null ?"save": "update"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white
                  ),
               )
             ],
           ),
         ),


       );

     }
     );


  }




  @override
  Widget build(BuildContext context) {

    Size size=MediaQuery.of(context).size;
    double width=size.width;
    double height=size.height;

   return Scaffold(
     appBar: AppBar(
       title: Text("Api Practice",style: TextStyle(color: Colors.white
       ),),
       backgroundColor: Colors.red,
     ),

     body:!isLoaded ?
     Center(child: CircularProgressIndicator())
         : controller.products.isEmpty ?Center(child: Text("No Products Found"),)
         :GridView.builder(
         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
             crossAxisCount: width<600 ? 2 : 4,
           childAspectRatio:0.7,
         ),
         itemBuilder: (context,index){
           final  product=controller.products[index];

          return ProductCard(product: product,
              onDelete: () {


                controller.deleteData(product.sId.toString()).then((value) async {


                   if(value){
                     await controller.fetchProducts();
                     setState(() {
                     });

                     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("deleted")));
                   }
                   else{
                     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("can't delete")));
                   }



                });


              },
              onEdit: (){
                productDialog(product: product);
              },



          );
         },
       itemCount:controller.products.length


     ),


     floatingActionButton: FloatingActionButton(
         onPressed: productDialog,
         child: Icon(Icons.add,color: Colors.white,),
        backgroundColor: Colors.red,

      ),
     
     


     



   );
  }
}


