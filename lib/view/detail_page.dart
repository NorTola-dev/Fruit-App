import 'package:flutter/material.dart';
import 'package:fruitdv/model/product_model.dart';

class DetailPage extends StatefulWidget {
  ProductModel pro;

  DetailPage({super.key, required this.pro});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  int qty = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Image.network(widget.pro.image, height: 300, width: double.infinity),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(widget.pro.type),
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        if (qty != 0) {
                          qty--;
                        }
                      });
                    },
                    icon: Icon(Icons.remove_circle_outline),
                  ),
                  Text('$qty kg'),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        qty++;
                      });
                    },
                    icon: Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Text('Price : ', style: TextStyle(fontSize: 25)),
              widget.pro.dis != 0
                  ? Row(
                      children: [
                        Text(
                          (widget.pro.price -
                                  (widget.pro.price * widget.pro.dis) / 100)
                              .toStringAsFixed(2),
                          style: TextStyle(fontSize: 25),
                        ),
                        Text(
                          widget.pro.price.toString(),
                          style: TextStyle(
                            fontSize: 20,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    )
                  : Text(
                      widget.pro.price.toString(),
                      style: TextStyle(fontSize: 25),
                    ),
            ],
          ),
          Spacer(),
          Container(
            height: 100,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
              border: Border.all(width: 3, color: Colors.grey),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Total Price ", style: TextStyle(fontSize: 25)),
                    Text(
                      "${(qty * widget.pro.price - (qty * widget.pro.price * widget.pro.dis) / 100).toStringAsFixed(2)}\$",
                      style: TextStyle(fontSize: 20),
                    ),
                  ],
                ),
                Container(height: 70, width: 150, color: Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
