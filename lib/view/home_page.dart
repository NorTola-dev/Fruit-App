import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:fruitdv/model/category_model.dart';
import 'package:fruitdv/model/product_model.dart';
import 'package:fruitdv/view/detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Location',
              style: TextStyle(fontSize: 17, color: Colors.grey),
            ),
            Text('📍Phnom Penh'),
          ],
        ),
        actions: [
          CircleAvatar(
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.notifications_on_outlined),
            ),
          ),
          SizedBox(width: 20),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            ImageSlideshow(
              isLoop: true,
              autoPlayInterval: 3000,
              children: [
                Image.network(
                  'https://i.pinimg.com/1200x/2b/c7/78/2bc77846a367f14cbe3483a0353f7ced.jpg',
                  fit: BoxFit.cover,
                ),
                Image.network(
                  'https://i.pinimg.com/736x/44/ca/d4/44cad4d324440923ce28988e05feffcd.jpg',
                  fit: BoxFit.cover,
                ),
                Image.network(
                  'https://i.pinimg.com/webp/1200x/04/9c/f2/049cf2569d3f2e49feb3d3adbd87e91d.webp',
                  fit: BoxFit.cover,
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Category', style: TextStyle(fontSize: 25)),
                TextButton(onPressed: () {}, child: Text('See All')),
              ],
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: cateroryList.length,
                itemBuilder: (context, index) {
                  var cat = cateroryList[index];

                  return Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 40,
                          backgroundColor: Colors.green[100],
                          child: Image.network(
                            cat.image,
                            height: 40,
                            width: 40,
                          ),
                        ),
                        Text(cat.name),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Best Deal ', style: TextStyle(fontSize: 25)),
                TextButton(onPressed: () {}, child: Text('See All')),
              ],
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.70,
              ),
              itemCount: productList.length,
              itemBuilder: (context, index) {
                var pro = productList[index];

                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => DetailPage(pro: productList[index])),
                    );
                  },
                  child: Card(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            pro.dis == 0
                                ? Text('')
                                : Container(
                                    width: 100,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.green,
                                      borderRadius: BorderRadius.only(
                                        bottomRight: Radius.circular(20),
                                        topLeft: Radius.circular(20),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text('${pro.dis}% OFF'),
                                    ),
                                  ),

                            IconButton(
                              onPressed: () {
                                setState(() {
                                  pro.is_fav = !pro.is_fav;
                                });
                              },
                              icon: pro.is_fav
                                  ? Icon(Icons.favorite, color: Colors.red)
                                  : Icon(Icons.favorite_border_outlined),
                            ),
                          ],
                        ),
                        Container(
                          height: 150,
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            image: DecorationImage(
                              image: NetworkImage(pro.image),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Text(pro.name, style: TextStyle(fontSize: 20)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              '\$ ${pro.price}',
                              style: TextStyle(fontSize: 20),
                            ),
                            CircleAvatar(
                              backgroundColor: Colors.green,
                              child: IconButton(
                                onPressed: () {},
                                icon: Icon(Icons.add),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
