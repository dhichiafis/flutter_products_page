import 'package:flutter/material.dart';
import 'package:prod/data/data.dart';
import 'package:prod/data/mytheme.dart';
import 'package:prod/widget/productcont.dart';

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {
  final List<String>myCategories=['first ','Second','thire','fouth','fifth','sixt','anonyours','thisi ','glory'];
  final List<Product>myProducts=[
    Product(title: 'Jacton akasa gold watch', image: 'images/john_watch.jpg.png', price: 234.7, description: "lorem inpus dolor sit ammet eap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum")
    ,Product(title: 'Jacton akasa gold watch', image: 'images/beef.jpeg', price: 234.7, description: "lorem inpus dolor sit ammet eap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum")
    ,Product(title: 'Jacton akasa gold watch', image: 'images/meet.jpeg', price: 234.7, description: "lorem inpus dolor sit ammet eap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum")
    ,Product(title: 'Jacton akasa gold watch', image: 'images/shawarma.jpeg', price: 234.7, description: "lorem inpus dolor sit ammet eap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum")
    ,Product(title: 'Jacton akasa gold watch', image: 'images/panckake.jpeg', price: 234.7, description: "lorem inpus dolor sit ammet eap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum")
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(      backgroundColor: AppTheme.secondaryBackground,
      appBar: AppBar(
        backgroundColor: AppTheme.secondaryBackground,
        actions: [
          IconButton(
            onPressed: (){}, 
          icon: Icon(Icons.filter,color:AppTheme.primaryColor))
        ],
        title: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 12
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: AppTheme.backgroundColor
          ),
          child: TextField(
            style: AppTheme.smallText,
            decoration: InputDecoration(
              border: UnderlineInputBorder(
                borderSide: BorderSide.none
              )
            ),
            
          ),
        ),
        leading: Builder(builder: (context){
          return IconButton(
            onPressed: (){
              Scaffold.of(context).openDrawer();
            }, 
            icon: Icon(Icons.menu));
        }),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
        child: ListView(
          scrollDirection: Axis.vertical,
          children: [
            SizedBox(height: 16,),
            Container(
              height: 90,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: myCategories.length,
                itemBuilder: (context, int index){
                return Container(
                  margin: EdgeInsets.only(right: 8),
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppTheme.backgroundColor
                  ),
                  child: Center(
                    child: Row(
                      children: [
                        Icon(Icons.home_repair_service_rounded),
                        Text(myCategories[index],style: AppTheme.largeText,)
                      ],
                                    ),
                  )
                );
              }),
              
              ),
              SizedBox(height: 20,),
              Row(
                children: [
                  Text('My Products',style:AppTheme.largeText,),
                  Spacer(),
                  InkWell(
                    onTap: (){},
                    child: Text('Show all',style:AppTheme.largeText),
                  )
                ],
              ),
              SizedBox(
                height: 8,
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: myProducts.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.65,
                  crossAxisCount: 2),
                itemBuilder: (context,int index){
                  return ProductCont(myproduct: myProducts[index]);
                }),
                SizedBox(height: 80,)
          ],
        ),),
    );
  }
}