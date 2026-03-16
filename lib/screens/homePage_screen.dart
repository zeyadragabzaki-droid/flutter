import 'package:flutter/material.dart';
import 'package:task_2_flutter/screens/cart_screen.dart';
import 'package:task_2_flutter/widgets/category_item.dart';

class homePageScreen extends StatelessWidget {
  homePageScreen({super.key, required this.onTap});
    final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
              backgroundColor: Color(0xffF3E7D9),

      appBar: AppBar(
          backgroundColor: Color(0xff544349),
        title: Row(
          children: [
            IconButton(onPressed: null, icon: Icon(Icons.menu)),
            Spacer(),
            Text(
              "الرئيسية",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              textAlign: TextAlign.right,
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Container(
              child: TextField(
                textAlign: TextAlign.right,

                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  prefixIcon: Icon(Icons.search),

                  hintText: "البحث",
                  hintStyle: TextStyle(fontSize: 20),
                ),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Container(
                      alignment: Alignment.centerRight,
                      child: const Text(
                        '  الفئات ',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        CategoryItem(
                          icon: Icons.menu_book,
                          title: 'كتب',
                          onTap: () {},
                        ),
                        CategoryItem(
                          icon: Icons.home,
                          title: 'منزل',
                          onTap: () {},
                        ),
                        CategoryItem(
                          icon: Icons.checkroom,
                          title: 'ملابس',
                          onTap: () {},
                        ),
                        CategoryItem(
                          icon: Icons.laptop,
                          title: 'إلكترونيات',
                          onTap: () {},
                        ),
                        CategoryItem(
                          icon: Icons.sports_esports,
                          title: 'ألعاب',
                          onTap: () {},
                        ),
                        CategoryItem(
                          icon: Icons.directions_car,
                          title: 'سيارات',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 8.0,
                    ),
                    child: Container(
                      alignment: Alignment.centerRight,
                      child: const Text(
                        ' منتجات مميزة ',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          childAspectRatio: 0.85,
                        ),
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.image,
                            size: 50,
                            color: Colors.grey,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
    if (index == 1) { 
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const cartScreen()),
      );
    }
  },
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(
            
            icon: const Icon(Icons.shopping_cart),
            label: 'السلة',
          ),
          const BottomNavigationBarItem(icon: Icon(Icons.person), label: 'الحساب'),
        ],
      ),
    );
  }
}
