import 'package:carousel_slider/carousel_slider.dart';
import 'package:farmware_app_ui/utilites/app_color.dart';
import 'package:farmware_app_ui/widgets/custom_search_ber.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    List<String> Slider = [
      'assets/images/sliderbanner1.png',
      'assets/images/sliderbanner2.png',
      'assets/images/sliderbanner3.png',
    ];
    List<Map> Categoris = [
      {
        'name': 'Frozen Food',
        'image': 'assets/images/winter-ice-svgrepo-com.png',
      },
      {
        'name': 'Snacks',
        'image': 'assets/images/snacks-popcorn-svgrepo-com.png',
      },
      {'name': 'Oil', 'image': 'assets/images/oil-olive-oil-svgrepo-com.png'},
      {'name': 'Ice_cream', 'image': 'assets/images/ice-cream-svgrepo-com.png'},
      {'name': 'Gas', 'image': 'assets/images/gas-costs-svgrepo-com.png'},
      {
        'name': 'Fruits',
        'image': 'assets/images/food-fruit-fruits-6-svgrepo-com.png',
      },
      {'name': 'Drinks', 'image': 'assets/images/drinks-svgrepo-com.png'},
      {'name': 'kids', 'image': 'assets/images/baby-svgrepo-com.png'},
    ];
    List<Map> Products = [
      {
        'image': 'assets/images/egg.png',
        'name': 'EGG',
        'Weight': '1pcs',
        'Price': '9.50 tk',
      },
      {
        'image': 'assets/images/milk.png',
        'name': 'Milk',
        'Weight': '250ml tk',
        'Price': '30',
      },
      {
        'image': 'assets/images/snacks.png',
        'name': 'Snacks',
        'Weight': '1pcs',
        'Price': '20 tk',
      },
      {
        'image': 'assets/images/oil.pmg.png',
        'name': 'oil',
        'Weight': '1L',
        'Price': '195 tk',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolor.Primarycolor,
        leading: Center(
          child: Image.asset('assets/images/logo.png', height: 40),
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.call, color: Appcolor.backgrounfcolor),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.shopping_cart_outlined,
              color: Appcolor.backgrounfcolor,
            ),
          ),
        ],
        title: CustomSearchBer(),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              SizedBox(height: 15),
              CarouselSlider.builder(
                itemCount: Slider.length,
                itemBuilder: (context, index, realIndex) => Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: Appcolor.Primarycolor,
                    image: DecorationImage(
                      image: AssetImage(Slider[index]),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                options: CarouselOptions(
                  autoPlay: true,
                  height: 150,
                  enlargeFactor: 0.3,
                  enlargeCenterPage: true,
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Categoris',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Text(
                    'See All',
                    style: TextStyle(
                      color: Appcolor.Primarycolor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 220,
                child: GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: Categoris.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.9,
                  ),
                  itemBuilder: (context, index) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(8),
                            child: Image.asset(
                              Categoris[index]['image'],
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(height: 2),
                        Flexible(
                          child: Text(
                            Categoris[index]['name'],
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 10),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Best Selling',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'See All',
                    style: TextStyle(
                      color: Appcolor.Primarycolor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 400,
                child: GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: Products.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 10,
                    childAspectRatio: .5,
                  ),
                  itemBuilder: (context, index) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 100,
                          width: 300,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(8),
                            child: Image.asset(
                              Products[index]['image'],
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(height: 2),
                        Flexible(
                          child: Text(
                            Products[index]['name'],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Flexible(
                          child: Text(
                            Products[index]['Weight'],
                            style: TextStyle(fontSize: 10),
                          ),
                        ),
                        Flexible(child: Text(Products[index]['Price'])),
                      ],
                    );
                  },
                ),
              ),
              SizedBox(height: 10),

            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Appcolor.Primarycolor,
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home_filled),
              label: 'Home',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_rounded),
              label: 'Categories',
            ),
            BottomNavigationBarItem(
              icon: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(Icons.shopping_cart_outlined),
                  Positioned(
                    right: -4,
                    top: -4,
                    child: Container(
                      height: 16,
                      width: 16,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text(
                          '2',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              label: 'Cart',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.assignment_outlined),
              label: 'Orders',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Account',
            ),
          ],
        ),
      ),
    );
  }
}
