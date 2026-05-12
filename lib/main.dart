import 'package:flutter/material.dart';
import 'product_card.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(

        // ── AppBar: жёлтый фон, текст по центру ───────────────────────────
        appBar: AppBar(
          title: Text(
            'Товары',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.yellow,
          elevation: 0,
        ),

        // ── Фон экрана: светло-жёлтый (как на скриншоте) ──────────────────
        backgroundColor: Color(0xFFFFF9C4),

        // SingleChildScrollView — страница прокручивается
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [

              // ── Первая строка: Nike Air Max + Leather Bag ─────────────────
              // Expanded — каждая карточка ровно половина ширины
              // crossAxisAlignment.start — карточки выравниваются по верху
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ProductCard(
                      image: 'images/nike.jpg',
                      title: 'Nike Air Max',
                      price: '\$120',
                      sale: true,
                      category: 'Shoes',  // Задание 1
                      rating: 4,          // Задание 2: 4 звезды из 5
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ProductCard(
                      image: 'images/leatherbag.jpg',
                      title: 'Leather Bag',
                      price: '\$85',
                      category: 'Bags',   // Задание 1
                      rating: 5,          // Задание 2: 5 звёзд из 5
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16),

              // ── Вторая строка: Headphones + Smart Watch ───────────────────
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ProductCard(
                      image: 'images/shoes.jpg',
                      title: 'Shoes Blue',
                      price: '\$210',
                      sale: true,
                      category: 'Shoes',    // Задание 1
                      rating: 3,            // Задание 2: 3 звезды из 5
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ProductCard(
                      image: 'images/smartwatch.jpg',
                      title: 'Smart Watch',
                      price: '\$150',
                      category: 'Gadgets',  // Задание 1
                      rating: 5,            // Задание 2: 5 звёзд из 5
                    ),
                  ),
                ],
              ),

            ],
          ),
        ),
      ),
    );
  }
}
