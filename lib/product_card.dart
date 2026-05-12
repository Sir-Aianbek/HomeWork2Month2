import 'package:flutter/material.dart';
import 'constants.dart'; // Задание 4: используем константы

class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  final bool   sale;

  // Задание 1: категория — отображается синим тегом
  final String category;

  // Задание 2: рейтинг от 1 до 5 — рисуем звёзды
  final int rating;

  const ProductCard({
    required this.image,
    required this.title,
    required this.price,
    required this.category,
    required this.rating,
    this.sale = false,
  });

  // ── Задание 2: вспомогательный метод — строит ряд звёзд ─────────────────
  // i < rating → закрашенная звезда, иначе → пустая
  Widget _buildStars() {
    return Row(
      children: List.generate(5, (i) {
        return Icon(
          i < rating ? Icons.star : Icons.star_border,
          size: 20,
          color: i < rating ? Colors.amber : Colors.grey.shade400,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(paddingSize), // Задание 4: константа

      // ── Задание 5: декоративный элемент ──────────────────────────────────
      // Фон карточки — светло-кремовый (как на скриншоте)
      // Тень мягкая: большой blurRadius, маленький opacity
      decoration: BoxDecoration(
        color: Color(0xFFFFF9E6),              // кремово-жёлтый фон
        borderRadius: BorderRadius.circular(cardRadius), // Задание 4
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 14,
            spreadRadius: 1,
            offset: Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // всё по левому краю
        children: [

          // ── Изображение товара ────────────────────────────────────────────
          // Stack позволяет наложить плашку SALE поверх картинки
          Stack(
            children: [
              ClipRRect(
                // Задание 4: константа cardRadius
                borderRadius: BorderRadius.circular(cardRadius),
                child: Image.asset(
                  image,
                  height: imageHeight, // Задание 4: константа
                  width: double.infinity,
                  fit: BoxFit.cover,
                  // Заглушка если картинка не найдена
                  errorBuilder: (_, __, ___) => Container(
                    height: imageHeight,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(cardRadius),
                    ),
                    child: Center(
                      child: Icon(Icons.image_not_supported,
                          color: Colors.grey, size: 40),
                    ),
                  ),
                ),
              ),

              // Плашка SALE — видна только если sale == true
              if (sale)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'SALE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),

          SizedBox(height: 12),

          // ── Название товара ───────────────────────────────────────────────
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),

          SizedBox(height: 4),

          // ── Цена товара ───────────────────────────────────────────────────
          Text(
            price,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: priceColor, // Задание 4: константа
            ),
          ),

          SizedBox(height: 8),

          // ── Задание 1: тег категории ──────────────────────────────────────
          // Container с синим фоном, скруглением 8, отступами по заданию
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              category,
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          SizedBox(height: 8),

          // ── Задание 2: рейтинг звёздами ───────────────────────────────────
          _buildStars(),

          SizedBox(height: 10),

          // ── Задание 3: кнопка «Купить» ────────────────────────────────────
          // SizedBox на всю ширину — кнопка растягивается полностью
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black87,
                elevation: 0,
                side: BorderSide(color: Colors.grey.shade300),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text('Купить'),
            ),
          ),

          SizedBox(height: 6), // отступ между кнопками 6–8 px по заданию

          // ── Задание 3: кнопка «В избранное» ──────────────────────────────
          // OutlinedButton — обводка без заливки, на всю ширину
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                // Пока пусто
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.black87,
                side: BorderSide(color: Colors.grey.shade400),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text('В избранное'),
            ),
          ),

        ],
      ),
    );
  }
}
