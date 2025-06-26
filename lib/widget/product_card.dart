import 'package:api_call2/models/product_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:api_call2/models/product_model.dart';

class ProductCard extends StatelessWidget {

  final Data product;
   final VoidCallback onDelete;
   final VoidCallback onEdit;
  const ProductCard({
    super.key,
    required this.product,
    required this.onDelete,
    required this.onEdit

  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(


          children: [


          Expanded(flex:4,
              child: ClipRRect(
                borderRadius: BorderRadius.only(topLeft: Radius.circular(12),topRight: Radius.circular(12)),
                child: Image.network(product.img ?? "",fit: BoxFit.cover,width: double.infinity,),

              )),

            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                 mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Text(product.productName?? "",style: TextStyle(fontSize: 16,overflow: TextOverflow.ellipsis
                    ),maxLines:1,textAlign: TextAlign.center,),
                    Flexible(child: Text("price: ${product.unitPrice} | QTY : ${product.qty}",style: TextStyle(fontSize: 11),overflow: TextOverflow.ellipsis,maxLines: 2,),)
                  ],
                ),
              ),
            ),


            Expanded(
              flex: 1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  IconButton(onPressed: onEdit,
                      icon:Icon(Icons.edit,color:Colors.orange,)
                  ),

                  SizedBox(width: 20,),

                  IconButton(onPressed:onDelete,
                      icon: Icon(Icons.delete,color: Colors.red,)
                  )



                ],
              ),
            ),
            SizedBox(height: 10,)




          ],

        ),
      ),
    );
  }
}