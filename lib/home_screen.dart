import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool searchPresses = false;
  List<String> imgList = [
    'https://images.unsplash.com/photo-1520342868574-5fa3804e551c?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=6ff92caffcdd63681a35134a6770ed3b&auto=format&fit=crop&w=1951&q=80',
    'https://images.unsplash.com/photo-1522205408450-add114ad53fe?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=368f45b0888aeb0b7b08e3a1084d3ede&auto=format&fit=crop&w=1950&q=80',
    'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=94a1e718d89ca60a6337a6008341ca50&auto=format&fit=crop&w=1950&q=80',
    'https://images.unsplash.com/photo-1523205771623-e0faa4d2813d?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=89719a0d55dd05e2deae4120227e6efc&auto=format&fit=crop&w=1953&q=80',
    'https://images.unsplash.com/photo-1508704019882-f9cf40e475b4?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=8c6e5e3aba713b17aa1fe71ab4f0ae5b&auto=format&fit=crop&w=1352&q=80',
    'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=a0c8d632e977f94e5d312d9893258f59&auto=format&fit=crop&w=1355&q=80',
  ];
  @override
  Widget build(BuildContext context) {
    return (Scaffold(
      appBar: AppBar(
        title: searchPresses == true
            ? TextFormField(
                onFieldSubmitted: (value) {
                  setState(() {
                    searchPresses = !searchPresses;
                  });
                },
              )
            : Text('Hello'),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                searchPresses = !searchPresses;
              });
            },
            icon: Icon(Icons.search),
          ),
        ],

        // : IconButton(
        //     onPressed: () {
        //       setState(() {
        //         searchPresses = !searchPresses;
        //       });
        //     },
        //     icon: Icon(Icons.search),
        //   ),
        //  Row(
        //   children: [
        //     IconButton(
        //       onPressed: () {
        //         setState((bool? value) {
        //           searchPresses = value!;
        //         });
        //       },
        //       icon: Icon(Icons.search),
        //     ),
        //     Expanded(child: TextFormField()),
        //   ],
        // ),
      ),

      body: Column(
        children: [
          CarouselSlider(
            items: imgList.map((String values) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: (Image.network(values, fit: BoxFit.fill)),
              );
            }).toList(),
            options: CarouselOptions(
              height:
                  400, //بيكون الاساس وبيهمل الريشيو فلو عايزه ياخد مساحة كل تليفون حطي ريشيو افضل
              aspectRatio: 16 / 9,
              viewportFraction: 0.8, //الصورة بتاخد كام من عرض الشاشه
              initialPage: 6,
              enableInfiniteScroll:
                  true, //بيخليهم يلفو بعد ميخلص اخر صورة وكانها حلقة
              reverse: false, //من الاخر للاول
              autoPlay: false, //ميخليهاش تتحرك لواحدها
              autoPlayInterval: Duration(seconds: 3),
              autoPlayAnimationDuration: Duration(
                milliseconds: 800,
              ), //يخليها تتحرك ابطا كل منكبر الرقم
              autoPlayCurve: Curves.fastOutSlowIn,
              enlargeCenterPage:
                  true, //الصورة اللي ف النص تكبر عن الصور اللي ع الجناب
              enlargeFactor: 0.3, // مقدار التكبير
              scrollDirection: Axis.horizontal,
            ),
          ),
        ],
      ),
    ));
  }
}
      // Row(
      //   children: [
      //     Container(
      //       color: Colors.amber,
      //       width: MediaQuery.of(context).size.width * 0.2,
      //       height: 100,
      //     ),
      //     Expanded(child: Container(color: Colors.blue, height: 100)),
      //   ],
      // ),
      

    