import 'package:flutter/material.dart';
import 'package:prod/data/data.dart';
import 'package:prod/data/mytheme.dart';
class ProductCont extends StatelessWidget {
  const ProductCont({super.key,required this.myproduct});
  final Product myproduct;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: BorderRadius.circular(20)
      ),
      width: double.infinity,height: double.infinity,
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(myproduct.image,width: double.infinity,fit:BoxFit.cover)),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                 Text(myproduct.title,style: AppTheme.largeText,),
            SizedBox(height: 4,),
            Row(
              children: [
                Text('${myproduct.price}',style:AppTheme.largeText ,),
                Spacer(),
                IconButton(onPressed: ()=>print('add to cart'), icon: Icon(Icons.shopping_cart,size: 30,color: AppTheme.primaryColor,))
              ],
            )
              ],
            ),
          )
        ],
      ),
    );
  }
}