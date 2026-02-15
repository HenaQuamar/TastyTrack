// // // import 'dart:async';
// // // import 'package:flutter/material.dart';
// // // import 'package:tastytrack/MenuDetails/Menu_screen.dart';
// // //
// // // class HomeScreen extends StatefulWidget {
// // //   const HomeScreen({super.key});
// // //
// // //   @override
// // //   State<HomeScreen> createState() => _HomeScreenState();
// // // }
// // //
// // // class _HomeScreenState extends State<HomeScreen> {
// // //   final PageController _controller = PageController();
// // //   final TextEditingController _searchController = TextEditingController();
// // //
// // //   int _currentPage = 0;
// // //
// // //   final List<String> offerImages = [
// // //     "assets/images/img_12.png",
// // //     "assets/images/img_10.png",
// // //     "assets/images/img_11.png",
// // //   ];
// // //
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //
// // //     Timer.periodic(const Duration(seconds: 3), (Timer timer) {
// // //       if (_currentPage < offerImages.length - 1) {
// // //         _currentPage++;
// // //       } else {
// // //         _currentPage = 0;
// // //       }
// // //
// // //       _controller.animateToPage(
// // //         _currentPage,
// // //         duration: const Duration(milliseconds: 500),
// // //         curve: Curves.easeInOut,
// // //       );
// // //     });
// // //   }
// // //
// // //   @override
// // //   void dispose() {
// // //     _controller.dispose();
// // //     _searchController.dispose();
// // //     super.dispose();
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       body: SingleChildScrollView(
// // //         child: Column(
// // //           crossAxisAlignment: CrossAxisAlignment.start,
// // //           children: [
// // //
// // //             /// 🔥 Gradient Header
// // //             Container(
// // //               padding: const EdgeInsets.fromLTRB(16, 50, 16, 25),
// // //               decoration: const BoxDecoration(
// // //                 gradient: LinearGradient(
// // //                   colors: [Colors.orange,Colors.redAccent],
// // //                   begin: Alignment.topLeft,
// // //                   end: Alignment.bottomRight,
// // //                 ),
// // //                 borderRadius: BorderRadius.only(
// // //                   bottomLeft: Radius.circular(30),
// // //                   bottomRight: Radius.circular(30),
// // //                 ),
// // //               ),
// // //               child: Column(
// // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // //                 children: [
// // //
// // //                   const Text(
// // //                     "TastyTrack",
// // //                     style: TextStyle(
// // //                       color: Colors.white,
// // //                       fontSize: 22,
// // //                       fontWeight: FontWeight.bold,
// // //                     ),
// // //                   ),
// // //
// // //                   const SizedBox(height: 5),
// // //
// // //                   const Row(
// // //                     children: [
// // //                       Icon(Icons.location_on,
// // //                           color: Colors.white, size: 18),
// // //                       SizedBox(width: 5),
// // //                       Text(
// // //                         "Hyderabad",
// // //                         style: TextStyle(color: Colors.white),
// // //                       ),
// // //                     ],
// // //                   ),
// // //
// // //                   const SizedBox(height: 20),
// // //
// // //                   Container(
// // //                     height: 50,
// // //                     decoration: BoxDecoration(
// // //                       color: Colors.white,
// // //                       borderRadius: BorderRadius.circular(15),
// // //                     ),
// // //                     child: TextField(
// // //                       controller: _searchController,
// // //                       decoration: const InputDecoration(
// // //                         hintText: "Search food, restaurants...",
// // //                         prefixIcon: Icon(Icons.search),
// // //                         border: InputBorder.none,
// // //                       ),
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             ),
// // //
// // //             const SizedBox(height: 15),
// // //
// // //             /// Categories
// // //             const Padding(
// // //               padding: EdgeInsets.symmetric(horizontal: 16),
// // //               child: Text(
// // //                 "Categories",
// // //                 style: TextStyle(
// // //                   fontSize: 20,
// // //                   fontWeight: FontWeight.bold,
// // //                 ),
// // //               ),
// // //             ),
// // //
// // //             const SizedBox(height: 15),
// // //
// // //             SizedBox(
// // //               height: 100,
// // //               child: ListView(
// // //                 scrollDirection: Axis.horizontal,
// // //                 padding: const EdgeInsets.symmetric(horizontal: 16),
// // //                 children: [
// // //                   categoryItem("Burger", "assets/images/img_3.png"),
// // //                   categoryItem("Pizza", "assets/images/img_2.png"),
// // //                   categoryItem("Roll", "assets/images/img_7.png"),
// // //                   categoryItem("Chicken", "assets/images/img_5.png"),
// // //                   categoryItem("Paneer", "assets/images/img_6.png"),
// // //                   categoryItem("Momo", "assets/images/img_8.png"),
// // //                 ],
// // //               ),
// // //             ),
// // //
// // //             const SizedBox(height: 10),
// // //
// // //             /// Offers
// // //             const Padding(
// // //               padding: EdgeInsets.symmetric(horizontal: 16),
// // //               child: Text(
// // //                 "Offers",
// // //                 style: TextStyle(
// // //                   fontSize: 20,
// // //                   fontWeight: FontWeight.bold,
// // //                 ),
// // //               ),
// // //             ),
// // //
// // //             const SizedBox(height: 15),
// // //
// // //             SizedBox(
// // //               height: 140,
// // //               child: PageView.builder(
// // //                 controller: _controller,
// // //                 itemCount: offerImages.length,
// // //                 itemBuilder: (context, index) {
// // //                   return Padding(
// // //                     padding: const EdgeInsets.symmetric(horizontal: 16),
// // //                     child: ClipRRect(
// // //                       borderRadius: BorderRadius.circular(15),
// // //                       child: Image.asset(
// // //                         offerImages[index],
// // //                         fit: BoxFit.cover,
// // //                       ),
// // //                     ),
// // //                   );
// // //                 },
// // //               ),
// // //             ),
// // //
// // //             const SizedBox(height: 20),
// // //
// // //             /// Restaurants
// // //             const Padding(
// // //               padding: EdgeInsets.symmetric(horizontal: 16),
// // //               child: Text(
// // //                 "Book Your Restaurant",
// // //                 style: TextStyle(
// // //                   fontSize: 20,
// // //                   fontWeight: FontWeight.bold,
// // //                 ),
// // //               ),
// // //             ),
// // //
// // //             const SizedBox(height: 15),
// // //
// // //             Padding(
// // //               padding: const EdgeInsets.symmetric(horizontal: 16),
// // //               child: Column(
// // //                 children: [
// // //
// // //                   buildRestaurant(
// // //                     context,
// // //                     "Shahi Crown Hotel",
// // //                     "assets/images/img_17.png",
// // //                     "Luxury stay with royal interiors and delicious Hyderabadi cuisine. Known for its royal interiors, elegant ambiance, and authentic dishes.",
// // //                     "Banjara Hills, Hyderabad",
// // //                     "10:00 AM - 11:00 PM",
// // //                   ),
// // //
// // //                   buildRestaurant(
// // //                     context,
// // //                     "Pizza Hub",
// // //                     "assets/images/img_19.png",
// // //                     "Cheesy pizzas with fresh toppings and fast delivery. One of the most popular pizza destinations in Madhapur.",
// // //                     "Madhapur, Hyderabad",
// // //                     "9:00 AM - 12:00 AM",
// // //                   ),
// // //
// // //                   buildRestaurant(
// // //                     context,
// // //                     "Royal Family Restaurant",
// // //                     "assets/images/img_18.png",
// // //                     "Royal Family Restaurant is a perfect dining destination for families looking to enjoy delicious food in a comfortable and welcoming environment. Known for Indian, Chinese, and Mughlai dishes.",
// // //                     "Madhapur, Hyderabad",
// // //                     "9:00 AM - 12:00 AM",
// // //                   ),
// // //
// // //                 ],
// // //               ),
// // //             ),
// // //
// // //             const SizedBox(height: 30),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// // //
// // // /// Clickable Restaurant
// // // Widget buildRestaurant(
// // //     BuildContext context,
// // //     String title,
// // //     String imagePath,
// // //     String description,
// // //     String location,
// // //     String timing) {
// // //
// // //   return GestureDetector(
// // //     onTap: () {
// // //       Navigator.push(
// // //         context,
// // //         MaterialPageRoute(
// // //           builder: (context) => RestaurantDetailScreen(
// // //             title: title,
// // //             imagePath: imagePath,
// // //             description: description,
// // //             location: location,
// // //             timing: timing,
// // //           ),
// // //         ),
// // //       );
// // //     },
// // //     child: restaurantItem(title, imagePath, description),
// // //   );
// // // }
// // //
// // // Widget restaurantItem(String title, String imagePath, String description) {
// // //   return Padding(
// // //     padding: const EdgeInsets.only(bottom: 20),
// // //     child: Column(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       children: [
// // //         ClipRRect(
// // //           borderRadius: BorderRadius.circular(15),
// // //           child: Image.asset(
// // //             imagePath,
// // //             height: 160,
// // //             width: double.infinity,
// // //             fit: BoxFit.cover,
// // //           ),
// // //         ),
// // //         const SizedBox(height: 8),
// // //         Text(title,
// // //             style: const TextStyle(
// // //                 fontSize: 18, fontWeight: FontWeight.bold)),
// // //         const SizedBox(height: 5),
// // //         Text(description,
// // //             style: const TextStyle(
// // //                 fontSize: 14, color: Colors.grey)),
// // //       ],
// // //     ),
// // //   );
// // // }
// // //
// // // /// Detail Screen
// // // class RestaurantDetailScreen extends StatelessWidget {
// // //   final String title;
// // //   final String imagePath;
// // //   final String description;
// // //   final String location;
// // //   final String timing;
// // //
// // //   const RestaurantDetailScreen({
// // //     super.key,
// // //     required this.title,
// // //     required this.imagePath,
// // //     required this.description,
// // //     required this.location,
// // //     required this.timing,
// // //   });
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: AppBar(
// // //         title: Text(title),
// // //         centerTitle: true,
// // //         elevation: 0,
// // //         flexibleSpace: Container(
// // //           decoration: const BoxDecoration(
// // //             gradient: LinearGradient(
// // //               colors: [Colors.orange, Colors.red],
// // //             ),
// // //           ),
// // //         ),
// // //       ),
// // //
// // //       body: SingleChildScrollView(
// // //         child: Column(
// // //           crossAxisAlignment: CrossAxisAlignment.start,
// // //           children: [
// // //
// // //             Image.asset(
// // //               imagePath,
// // //               height: 250,
// // //               width: double.infinity,
// // //               fit: BoxFit.cover,
// // //             ),
// // //
// // //             const SizedBox(height: 20),
// // //
// // //             Padding(
// // //               padding: const EdgeInsets.symmetric(horizontal: 16),
// // //               child: Text(title,
// // //                   style: const TextStyle(
// // //                       fontSize: 22,
// // //                       fontWeight: FontWeight.bold)),
// // //             ),
// // //
// // //             const SizedBox(height: 15),
// // //
// // //             Padding(
// // //               padding: const EdgeInsets.symmetric(horizontal: 16),
// // //               child: Row(
// // //                 children: [
// // //                   const Icon(Icons.location_on, color: Colors.red),
// // //                   const SizedBox(width: 8),
// // //                   Text(location),
// // //                 ],
// // //               ),
// // //             ),
// // //
// // //             const SizedBox(height: 10),
// // //
// // //             Padding(
// // //               padding: const EdgeInsets.symmetric(horizontal: 16),
// // //               child: Row(
// // //                 children: [
// // //                   const Icon(Icons.access_time, color: Colors.orange),
// // //                   const SizedBox(width: 8),
// // //                   Text(timing),
// // //                 ],
// // //               ),
// // //             ),
// // //
// // //             const SizedBox(height: 20),
// // //
// // //             Padding(
// // //               padding: const EdgeInsets.symmetric(horizontal: 16),
// // //               child: Text(description,
// // //                   style: const TextStyle(fontSize: 16)),
// // //             ),
// // //
// // //             const SizedBox(height: 100),
// // //
// // //             Padding(
// // //               padding: const EdgeInsets.symmetric(horizontal: 16),
// // //               child: SizedBox(
// // //                 width: double.infinity,
// // //                 height: 50,
// // //                 child: ElevatedButton(
// // //                   style: ElevatedButton.styleFrom(
// // //                     padding: EdgeInsets.zero,
// // //                     shape: RoundedRectangleBorder(
// // //                       borderRadius: BorderRadius.circular(10),
// // //                     ),
// // //                   ),
// // //                   onPressed: () {
// // //                     Navigator.push(
// // //                       context,
// // //                       MaterialPageRoute(
// // //                         builder: (context) => MenuScreen() ,
// // //                       ),
// // //                     );
// // //                   },
// // //
// // //                   child: Ink(
// // //                     decoration: const BoxDecoration(
// // //                       gradient: LinearGradient(
// // //                         colors: [Colors.orange, Colors.red],
// // //                       ),
// // //                       borderRadius:
// // //                       BorderRadius.all(Radius.circular(10)),
// // //                     ),
// // //                     child: const Center(
// // //                       child: Text(
// // //                         "View Menu",
// // //                         style: TextStyle(
// // //                           fontSize: 16,
// // //                           fontWeight: FontWeight.bold,
// // //                           color: Colors.white,
// // //                         ),
// // //                       ),
// // //                     ),
// // //                   ),
// // //                 ),
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// // //
// // // Widget categoryItem(String title, String imagePath) {
// // //   return Padding(
// // //     padding: const EdgeInsets.only(right: 15),
// // //     child: Column(
// // //       children: [
// // //         Container(
// // //           height: 70,
// // //           width: 70,
// // //           decoration: BoxDecoration(
// // //             borderRadius: BorderRadius.circular(15),
// // //           ),
// // //           clipBehavior: Clip.antiAlias,
// // //           child: Image.asset(
// // //             imagePath,
// // //             fit: BoxFit.cover,
// // //           ),
// // //         ),
// // //         const SizedBox(height: 5),
// // //         Text(title),
// // //       ],
// // //     ),
// // //   );
// // // }
// //
// //
// // import 'dart:async';
// // import 'package:flutter/material.dart';
// // import 'package:tastytrack/MenuDetails/Menu_screen.dart';
// //
// // class HomeScreen extends StatefulWidget {
// //   const HomeScreen({super.key});
// //
// //   @override
// //   State<HomeScreen> createState() => _HomeScreenState();
// // }
// //
// // class _HomeScreenState extends State<HomeScreen> {
// //   final PageController _controller = PageController(viewportFraction: 0.92);
// //   final TextEditingController _searchController = TextEditingController();
// //
// //   Timer? _timer;
// //   int _currentPage = 0;
// //
// //   final List<String> offerImages = [
// //     "assets/images/img_12.png",
// //     "assets/images/img_10.png",
// //     "assets/images/img_11.png",
// //   ];
// //
// //   final List<Map<String, String>> categories = const [
// //     {"title": "Burger", "img": "assets/images/img_3.png"},
// //     {"title": "Pizza", "img": "assets/images/img_2.png"},
// //     {"title": "Roll", "img": "assets/images/img_7.png"},
// //     {"title": "Chicken", "img": "assets/images/img_5.png"},
// //     {"title": "Paneer", "img": "assets/images/img_6.png"},
// //     {"title": "Momo", "img": "assets/images/img_8.png"},
// //   ];
// //
// //   int selectedCategory = 0;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //
// //     _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
// //       if (!mounted) return;
// //
// //       if (_currentPage < offerImages.length - 1) {
// //         _currentPage++;
// //       } else {
// //         _currentPage = 0;
// //       }
// //
// //       _controller.animateToPage(
// //         _currentPage,
// //         duration: const Duration(milliseconds: 500),
// //         curve: Curves.easeInOut,
// //       );
// //       setState(() {});
// //     });
// //   }
// //
// //   @override
// //   void dispose() {
// //     _timer?.cancel();
// //     _controller.dispose();
// //     _searchController.dispose();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final size = MediaQuery.of(context).size;
// //
// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF6F7FB),
// //       body: SingleChildScrollView(
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             /// 🔥 Premium Header
// //             Container(
// //               width: double.infinity,
// //               padding: const EdgeInsets.fromLTRB(16, 54, 16, 22),
// //               decoration: const BoxDecoration(
// //                 gradient: LinearGradient(
// //                   colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
// //                   begin: Alignment.topLeft,
// //                   end: Alignment.bottomRight,
// //                 ),
// //                 borderRadius: BorderRadius.only(
// //                   bottomLeft: Radius.circular(32),
// //                   bottomRight: Radius.circular(32),
// //                 ),
// //                 boxShadow: [
// //                   BoxShadow(
// //                     blurRadius: 18,
// //                     offset: Offset(0, 10),
// //                     color: Color(0x22000000),
// //                   )
// //                 ],
// //               ),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Row(
// //                     children: [
// //                       const Text(
// //                         "TastyTrack",
// //                         style: TextStyle(
// //                           color: Colors.white,
// //                           fontSize: 22,
// //                           fontWeight: FontWeight.w800,
// //                           letterSpacing: 0.3,
// //                         ),
// //                       ),
// //                       const Spacer(),
// //                       Container(
// //                         height: 38,
// //                         width: 38,
// //                         decoration: BoxDecoration(
// //                           color: Colors.white.withOpacity(0.18),
// //                           borderRadius: BorderRadius.circular(12),
// //                           border: Border.all(
// //                             color: Colors.white.withOpacity(0.22),
// //                           ),
// //                         ),
// //                         child: const Icon(Icons.notifications_none,
// //                             color: Colors.white),
// //                       )
// //                     ],
// //                   ),
// //                   const SizedBox(height: 8),
// //                   Row(
// //                     children: [
// //                       const Icon(Icons.location_on,
// //                           color: Colors.white, size: 18),
// //                       const SizedBox(width: 6),
// //                       const Text(
// //                         "Hyderabad",
// //                         style: TextStyle(
// //                           color: Colors.white,
// //                           fontWeight: FontWeight.w600,
// //                         ),
// //                       ),
// //                       const SizedBox(width: 8),
// //                       Container(
// //                         padding: const EdgeInsets.symmetric(
// //                             horizontal: 10, vertical: 5),
// //                         decoration: BoxDecoration(
// //                           color: Colors.white.withOpacity(0.18),
// //                           borderRadius: BorderRadius.circular(999),
// //                         ),
// //                         child: const Text(
// //                           "Fast Delivery",
// //                           style: TextStyle(
// //                             color: Colors.white,
// //                             fontSize: 12,
// //                             fontWeight: FontWeight.w600,
// //                           ),
// //                         ),
// //                       )
// //                     ],
// //                   ),
// //                   const SizedBox(height: 18),
// //
// //                   /// Search + Filter
// //                   Container(
// //                     height: 52,
// //                     padding: const EdgeInsets.symmetric(horizontal: 12),
// //                     decoration: BoxDecoration(
// //                       color: Colors.white,
// //                       borderRadius: BorderRadius.circular(16),
// //                       boxShadow: const [
// //                         BoxShadow(
// //                           blurRadius: 14,
// //                           offset: Offset(0, 8),
// //                           color: Color(0x1A000000),
// //                         )
// //                       ],
// //                     ),
// //                     child: Row(
// //                       children: [
// //                         const Icon(Icons.search, color: Colors.black54),
// //                         const SizedBox(width: 8),
// //                         Expanded(
// //                           child: TextField(
// //                             controller: _searchController,
// //                             decoration: const InputDecoration(
// //                               hintText: "Search food, restaurants...",
// //                               border: InputBorder.none,
// //                             ),
// //                           ),
// //                         ),
// //                         Container(
// //                           height: 38,
// //                           width: 38,
// //                           decoration: BoxDecoration(
// //                             gradient: const LinearGradient(
// //                               colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
// //                             ),
// //                             borderRadius: BorderRadius.circular(12),
// //                           ),
// //                           child: const Icon(Icons.tune,
// //                               color: Colors.white, size: 20),
// //                         )
// //                       ],
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //
// //             const SizedBox(height: 18),
// //
// //             /// Categories
// //             const Padding(
// //               padding: EdgeInsets.symmetric(horizontal: 16),
// //               child: Text(
// //                 "Categories",
// //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
// //               ),
// //             ),
// //             const SizedBox(height: 12),
// //
// //             SizedBox(
// //               height: 110,
// //               child: ListView.separated(
// //                 scrollDirection: Axis.horizontal,
// //                 padding: const EdgeInsets.symmetric(horizontal: 16),
// //                 itemCount: categories.length,
// //                 separatorBuilder: (_, __) => const SizedBox(width: 12),
// //                 itemBuilder: (context, i) {
// //                   final isSelected = selectedCategory == i;
// //                   return GestureDetector(
// //                     onTap: () => setState(() => selectedCategory = i),
// //                     child: AnimatedContainer(
// //                       duration: const Duration(milliseconds: 250),
// //                       padding: const EdgeInsets.all(10),
// //                       width: 90,
// //                       decoration: BoxDecoration(
// //                         color: isSelected ? Colors.white : const Color(0xFFF0F2F7),
// //                         borderRadius: BorderRadius.circular(18),
// //                         border: Border.all(
// //                           color: isSelected
// //                               ? const Color(0xFFFF3D54).withOpacity(0.25)
// //                               : Colors.black.withOpacity(0.06),
// //                         ),
// //                         boxShadow: [
// //                           if (isSelected)
// //                             const BoxShadow(
// //                               blurRadius: 16,
// //                               offset: Offset(0, 10),
// //                               color: Color(0x1A000000),
// //                             )
// //                         ],
// //                       ),
// //                       child: Column(
// //                         mainAxisAlignment: MainAxisAlignment.center,
// //                         children: [
// //                           ClipRRect(
// //                             borderRadius: BorderRadius.circular(14),
// //                             child: Image.asset(
// //                               categories[i]["img"]!,
// //                               height: 46,
// //                               width: 46,
// //                               fit: BoxFit.cover,
// //                             ),
// //                           ),
// //                           const SizedBox(height: 8),
// //                           Text(
// //                             categories[i]["title"]!,
// //                             style: TextStyle(
// //                               fontWeight:
// //                               isSelected ? FontWeight.w800 : FontWeight.w600,
// //                               fontSize: 12,
// //                             ),
// //                           )
// //                         ],
// //                       ),
// //                     ),
// //                   );
// //                 },
// //               ),
// //             ),
// //
// //             const SizedBox(height: 12),
// //
// //             /// Offers
// //             const Padding(
// //               padding: EdgeInsets.symmetric(horizontal: 16),
// //               child: Text(
// //                 "Offers",
// //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
// //               ),
// //             ),
// //             const SizedBox(height: 12),
// //
// //             SizedBox(
// //               height: 160,
// //               width: size.width,
// //               child: PageView.builder(
// //                 controller: _controller,
// //                 itemCount: offerImages.length,
// //                 onPageChanged: (i) => setState(() => _currentPage = i),
// //                 itemBuilder: (context, index) {
// //                   return AnimatedContainer(
// //                     duration: const Duration(milliseconds: 250),
// //                     margin: const EdgeInsets.symmetric(horizontal: 6),
// //                     decoration: BoxDecoration(
// //                       borderRadius: BorderRadius.circular(18),
// //                       boxShadow: const [
// //                         BoxShadow(
// //                           blurRadius: 16,
// //                           offset: Offset(0, 10),
// //                           color: Color(0x1A000000),
// //                         )
// //                       ],
// //                     ),
// //                     child: ClipRRect(
// //                       borderRadius: BorderRadius.circular(18),
// //                       child: Image.asset(
// //                         offerImages[index],
// //                         fit: BoxFit.cover,
// //                       ),
// //                     ),
// //                   );
// //                 },
// //               ),
// //             ),
// //
// //             const SizedBox(height: 10),
// //
// //             /// Dots indicator
// //             Row(
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: List.generate(offerImages.length, (i) {
// //                 final active = i == _currentPage;
// //                 return AnimatedContainer(
// //                   duration: const Duration(milliseconds: 250),
// //                   margin: const EdgeInsets.symmetric(horizontal: 4),
// //                   height: 7,
// //                   width: active ? 18 : 7,
// //                   decoration: BoxDecoration(
// //                     color: active ? const Color(0xFFFF3D54) : Colors.black12,
// //                     borderRadius: BorderRadius.circular(99),
// //                   ),
// //                 );
// //               }),
// //             ),
// //
// //             const SizedBox(height: 18),
// //
// //             /// Restaurants
// //             const Padding(
// //               padding: EdgeInsets.symmetric(horizontal: 16),
// //               child: Text(
// //                 "Book Your Restaurant",
// //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
// //               ),
// //             ),
// //             const SizedBox(height: 12),
// //
// //             Padding(
// //               padding: const EdgeInsets.symmetric(horizontal: 16),
// //               child: Column(
// //                 children: [
// //                   buildRestaurant(
// //                     context,
// //                     "Shahi Crown Hotel",
// //                     "assets/images/img_17.png",
// //                     "Luxury stay with royal interiors and delicious Hyderabadi cuisine. Known for its royal interiors, elegant ambiance, and authentic dishes.",
// //                     "Banjara Hills, Hyderabad",
// //                     "10:00 AM - 11:00 PM",
// //                     rating: "4.6",
// //                     eta: "25-30 min",
// //                     distance: "2.1 km",
// //                     tag: "Premium",
// //                   ),
// //                   buildRestaurant(
// //                     context,
// //                     "Pizza Hub",
// //                     "assets/images/img_19.png",
// //                     "Cheesy pizzas with fresh toppings and fast delivery. One of the most popular pizza destinations in Madhapur.",
// //                     "Madhapur, Hyderabad",
// //                     "9:00 AM - 12:00 AM",
// //                     rating: "4.4",
// //                     eta: "20-25 min",
// //                     distance: "1.4 km",
// //                     tag: "Best Seller",
// //                   ),
// //                   buildRestaurant(
// //                     context,
// //                     "Royal Family Restaurant",
// //                     "assets/images/img_18.png",
// //                     "Perfect dining for families. Known for Indian, Chinese, and Mughlai dishes with a comfortable ambiance.",
// //                     "Madhapur, Hyderabad",
// //                     "9:00 AM - 12:00 AM",
// //                     rating: "4.5",
// //                     eta: "30-35 min",
// //                     distance: "3.0 km",
// //                     tag: "Family",
// //                   ),
// //                 ],
// //               ),
// //             ),
// //
// //             const SizedBox(height: 28),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // /// Clickable Restaurant (Premium Card)
// // Widget buildRestaurant(
// //     BuildContext context,
// //     String title,
// //     String imagePath,
// //     String description,
// //     String location,
// //     String timing, {
// //       String rating = "4.5",
// //       String eta = "20-25 min",
// //       String distance = "1.2 km",
// //       String tag = "Popular",
// //     }) {
// //   return GestureDetector(
// //     onTap: () {
// //       Navigator.push(
// //         context,
// //         MaterialPageRoute(
// //           builder: (context) => RestaurantDetailScreen(
// //             title: title,
// //             imagePath: imagePath,
// //             description: description,
// //             location: location,
// //             timing: timing,
// //             rating: rating,
// //             eta: eta,
// //             distance: distance,
// //             tag: tag,
// //           ),
// //         ),
// //       );
// //     },
// //     child: restaurantCard(title, imagePath, description,
// //         rating: rating, eta: eta, distance: distance, tag: tag),
// //   );
// // }
// //
// // Widget restaurantCard(
// //     String title,
// //     String imagePath,
// //     String description, {
// //       String rating = "4.5",
// //       String eta = "20-25 min",
// //       String distance = "1.2 km",
// //       String tag = "Popular",
// //     }) {
// //   return Container(
// //     margin: const EdgeInsets.only(bottom: 16),
// //     decoration: BoxDecoration(
// //       color: Colors.white,
// //       borderRadius: BorderRadius.circular(20),
// //       boxShadow: const [
// //         BoxShadow(
// //           blurRadius: 16,
// //           offset: Offset(0, 10),
// //           color: Color(0x14000000),
// //         )
// //       ],
// //       border: Border.all(color: Colors.black.withOpacity(0.06)),
// //     ),
// //     child: Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Stack(
// //           children: [
// //             ClipRRect(
// //               borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
// //               child: Image.asset(
// //                 imagePath,
// //                 height: 170,
// //                 width: double.infinity,
// //                 fit: BoxFit.cover,
// //               ),
// //             ),
// //             Positioned(
// //               top: 12,
// //               left: 12,
// //               child: Container(
// //                 padding:
// //                 const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// //                 decoration: BoxDecoration(
// //                   color: Colors.white.withOpacity(0.92),
// //                   borderRadius: BorderRadius.circular(999),
// //                 ),
// //                 child: Text(
// //                   tag,
// //                   style: const TextStyle(
// //                     fontWeight: FontWeight.w800,
// //                     fontSize: 12,
// //                   ),
// //                 ),
// //               ),
// //             ),
// //             Positioned(
// //               top: 12,
// //               right: 12,
// //               child: Container(
// //                 padding:
// //                 const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// //                 decoration: BoxDecoration(
// //                   color: Colors.black.withOpacity(0.55),
// //                   borderRadius: BorderRadius.circular(999),
// //                 ),
// //                 child: Row(
// //                   children: [
// //                     const Icon(Icons.star, size: 14, color: Colors.amber),
// //                     const SizedBox(width: 4),
// //                     Text(
// //                       rating,
// //                       style: const TextStyle(
// //                         color: Colors.white,
// //                         fontWeight: FontWeight.w800,
// //                         fontSize: 12,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //         Padding(
// //           padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(
// //                 title,
// //                 style:
// //                 const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
// //               ),
// //               const SizedBox(height: 6),
// //               Text(
// //                 description,
// //                 maxLines: 2,
// //                 overflow: TextOverflow.ellipsis,
// //                 style: const TextStyle(fontSize: 13, color: Colors.black54),
// //               ),
// //               const SizedBox(height: 10),
// //               Row(
// //                 children: [
// //                   _miniInfo(Icons.timer_outlined, eta),
// //                   const SizedBox(width: 10),
// //                   _miniInfo(Icons.place_outlined, distance),
// //                 ],
// //               ),
// //             ],
// //           ),
// //         ),
// //       ],
// //     ),
// //   );
// // }
// //
// // Widget _miniInfo(IconData icon, String text) {
// //   return Container(
// //     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// //     decoration: BoxDecoration(
// //       color: const Color(0xFFF0F2F7),
// //       borderRadius: BorderRadius.circular(999),
// //     ),
// //     child: Row(
// //       children: [
// //         Icon(icon, size: 16, color: Colors.black54),
// //         const SizedBox(width: 6),
// //         Text(
// //           text,
// //           style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
// //         ),
// //       ],
// //     ),
// //   );
// // }
// //
// // /// Detail Screen (Premium)
// // class RestaurantDetailScreen extends StatelessWidget {
// //   final String title;
// //   final String imagePath;
// //   final String description;
// //   final String location;
// //   final String timing;
// //
// //   final String rating;
// //   final String eta;
// //   final String distance;
// //   final String tag;
// //
// //   const RestaurantDetailScreen({
// //     super.key,
// //     required this.title,
// //     required this.imagePath,
// //     required this.description,
// //     required this.location,
// //     required this.timing,
// //     this.rating = "4.5",
// //     this.eta = "20-25 min",
// //     this.distance = "1.2 km",
// //     this.tag = "Popular",
// //   });
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF6F7FB),
// //       body: Stack(
// //         children: [
// //           CustomScrollView(
// //             slivers: [
// //               SliverAppBar(
// //                 expandedHeight: 260,
// //                 pinned: true,
// //                 elevation: 0,
// //                 title: Text(title),
// //                 flexibleSpace: FlexibleSpaceBar(
// //                   background: Stack(
// //                     fit: StackFit.expand,
// //                     children: [
// //                       Image.asset(imagePath, fit: BoxFit.cover),
// //                       Container(
// //                         decoration: BoxDecoration(
// //                           gradient: LinearGradient(
// //                             colors: [
// //                               Colors.black.withOpacity(0.55),
// //                               Colors.transparent,
// //                               Colors.black.withOpacity(0.55),
// //                             ],
// //                             begin: Alignment.topCenter,
// //                             end: Alignment.bottomCenter,
// //                           ),
// //                         ),
// //                       ),
// //                       Positioned(
// //                         left: 16,
// //                         bottom: 16,
// //                         child: Row(
// //                           children: [
// //                             _pillDark(tag),
// //                             const SizedBox(width: 8),
// //                             _pillDark("⭐ $rating"),
// //                             const SizedBox(width: 8),
// //                             _pillDark(distance),
// //                           ],
// //                         ),
// //                       )
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //               SliverToBoxAdapter(
// //                 child: Padding(
// //                   padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Text(
// //                         title,
// //                         style: const TextStyle(
// //                           fontSize: 22,
// //                           fontWeight: FontWeight.w900,
// //                         ),
// //                       ),
// //                       const SizedBox(height: 10),
// //                       Row(
// //                         children: [
// //                           const Icon(Icons.location_on,
// //                               color: Color(0xFFFF3D54)),
// //                           const SizedBox(width: 8),
// //                           Expanded(child: Text(location)),
// //                         ],
// //                       ),
// //                       const SizedBox(height: 10),
// //                       Row(
// //                         children: [
// //                           const Icon(Icons.access_time,
// //                               color: Color(0xFFFF8A00)),
// //                           const SizedBox(width: 8),
// //                           Expanded(child: Text(timing)),
// //                         ],
// //                       ),
// //                       const SizedBox(height: 16),
// //                       Text(
// //                         description,
// //                         style: const TextStyle(fontSize: 15, height: 1.4),
// //                       ),
// //                       const SizedBox(height: 18),
// //                       Row(
// //                         children: [
// //                           Expanded(child: _infoCard("Delivery Time", eta)),
// //                           const SizedBox(width: 12),
// //                           Expanded(child: _infoCard("Distance", distance)),
// //                         ],
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               )
// //             ],
// //           ),
// //
// //           /// Bottom Sticky Button
// //           Positioned(
// //             left: 16,
// //             right: 16,
// //             bottom: 18,
// //             child: SizedBox(
// //               height: 54,
// //               child: ElevatedButton(
// //                 style: ElevatedButton.styleFrom(
// //                   padding: EdgeInsets.zero,
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(16),
// //                   ),
// //                   elevation: 10,
// //                   shadowColor: const Color(0x33000000),
// //                 ),
// //                 onPressed: () {
// //                   Navigator.push(
// //                     context,
// //                     MaterialPageRoute(builder: (_) => MenuScreen()),
// //                   );
// //                 },
// //                 child: Ink(
// //                   decoration: const BoxDecoration(
// //                     gradient: LinearGradient(
// //                       colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
// //                     ),
// //                     borderRadius: BorderRadius.all(Radius.circular(16)),
// //                   ),
// //                   child: const Center(
// //                     child: Text(
// //                       "View Menu",
// //                       style: TextStyle(
// //                         fontSize: 16,
// //                         fontWeight: FontWeight.w900,
// //                         color: Colors.white,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           )
// //         ],
// //       ),
// //     );
// //   }
// //
// //   Widget _pillDark(String text) {
// //     return Container(
// //       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// //       decoration: BoxDecoration(
// //         color: Colors.black.withOpacity(0.55),
// //         borderRadius: BorderRadius.circular(999),
// //       ),
// //       child: Text(
// //         text,
// //         style: const TextStyle(
// //           color: Colors.white,
// //           fontSize: 12,
// //           fontWeight: FontWeight.w800,
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _infoCard(String title, String value) {
// //     return Container(
// //       padding: const EdgeInsets.all(14),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(16),
// //         border: Border.all(color: Colors.black.withOpacity(0.06)),
// //         boxShadow: const [
// //           BoxShadow(
// //             blurRadius: 16,
// //             offset: Offset(0, 10),
// //             color: Color(0x14000000),
// //           )
// //         ],
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Text(
// //             title,
// //             style: const TextStyle(
// //               fontSize: 12,
// //               fontWeight: FontWeight.w800,
// //               color: Colors.black54,
// //             ),
// //           ),
// //           const SizedBox(height: 6),
// //           Text(
// //             value,
// //             style: const TextStyle(
// //               fontSize: 16,
// //               fontWeight: FontWeight.w900,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
//
//
//
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:tastytrack/MenuDetails/Menu_screen.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   // ✅ Offers: infinite loop trick
//   final PageController _offerController = PageController(viewportFraction: 0.92);
//   Timer? _offerTimer;
//   int _offerIndex = 0;
//
//   final TextEditingController _searchController = TextEditingController();
//
//   // ✅ categories
//   final List<Map<String, String>> categories = const [
//     {"title": "All", "img": "assets/images/img_5.png"},
//     {"title": "Burger", "img": "assets/images/img_3.png"},
//     {"title": "Pizza", "img": "assets/images/img_2.png"},
//     {"title": "Roll", "img": "assets/images/img_7.png"},
//     {"title": "Chicken", "img": "assets/images/img_5.png"},
//     {"title": "Paneer", "img": "assets/images/img_6.png"},
//     {"title": "Momo", "img": "assets/images/img_8.png"},
//   ];
//
//   int selectedCategory = 0;
//
//
//   final List<String> offerImages = [
//     "assets/images/img_12.png",
//     "assets/images/img_10.png",
//     "assets/images/img_11.png",
//   ];
//
//
//   final List<Map<String, dynamic>> restaurants = [
//     {
//       "id": "shahi_crown",
//       "title": "Shahi Crown Hotel",
//       "image": "assets/images/img_17.png",
//       "description":
//       "Luxury stay with royal interiors and delicious Hyderabadi cuisine. Known for royal interiors, elegant ambiance, and authentic dishes.",
//       "location": "Banjara Hills, Hyderabad",
//       "timing": "10:00 AM - 11:00 PM",
//       "rating": "4.6",
//       "eta": "25-30 min",
//       "distance": "2.1 km",
//       "tag": "Premium",
//       "category": "Chicken",
//     },
//     {
//       "id": "pizza_hub",
//       "title": "Pizza Hub",
//       "image": "assets/images/img_19.png",
//       "description":
//       "Cheesy pizzas with fresh toppings and fast delivery. One of the most popular pizza destinations in Madhapur.",
//       "location": "Madhapur, Hyderabad",
//       "timing": "9:00 AM - 12:00 AM",
//       "rating": "4.4",
//       "eta": "20-25 min",
//       "distance": "1.4 km",
//       "tag": "Best Seller",
//       "category": "Pizza",
//     },
//     {
//       "id": "royal_family",
//       "title": "Royal Family Restaurant",
//       "image": "assets/images/img_18.png",
//       "description":
//       "Perfect dining for families. Known for Indian, Chinese, and Mughlai dishes with a comfortable ambiance.",
//       "location": "Madhapur, Hyderabad",
//       "timing": "9:00 AM - 12:00 AM",
//       "rating": "4.5",
//       "eta": "30-35 min",
//       "distance": "3.0 km",
//       "tag": "Family",
//       "category": "Paneer",
//     },
//   ];
//
//
//   final Set<String> favoriteIds = {};
//
//   @override
//   void initState() {
//     super.initState();
//
//     _offerIndex = offerImages.length * 1000; // big number for "infinite" feel
//
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (!mounted) return;
//       _offerController.jumpToPage(_offerIndex);
//     });
//
//
//     _offerTimer = Timer.periodic(const Duration(seconds: 3), (_) {
//       if (!mounted) return;
//       _offerIndex++;
//       _offerController.animateToPage(
//         _offerIndex,
//         duration: const Duration(milliseconds: 550),
//         curve: Curves.easeInOut,
//       );
//       setState(() {});
//     });
//   }
//
//   @override
//   void dispose() {
//     _offerTimer?.cancel();
//     _offerController.dispose();
//     _searchController.dispose();
//     super.dispose();
//   }
//
//
//   List<Map<String, dynamic>> get filteredRestaurants {
//     final cat = categories[selectedCategory]["title"]!;
//     final query = _searchController.text.trim().toLowerCase();
//
//     return restaurants.where((r) {
//       final matchesCategory = (cat == "All") || (r["category"] == cat);
//       final matchesSearch = query.isEmpty ||
//           (r["title"].toString().toLowerCase().contains(query)) ||
//           (r["location"].toString().toLowerCase().contains(query));
//       return matchesCategory && matchesSearch;
//     }).toList();
//   }
//
//   int get offerDotIndex => _offerIndex % offerImages.length;
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F7FB),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.fromLTRB(16, 54, 16, 22),
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(32),
//                   bottomRight: Radius.circular(32),
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     blurRadius: 18,
//                     offset: Offset(0, 10),
//                     color: Color(0x22000000),
//                   )
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       const Text(
//                         "TastyTrack",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 22,
//                           fontWeight: FontWeight.w800,
//                           letterSpacing: 0.3,
//                         ),
//                       ),
//                       const Spacer(),
//                       Container(
//                         height: 38,
//                         width: 38,
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.18),
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(
//                             color: Colors.white.withOpacity(0.22),
//                           ),
//                         ),
//                         child: const Icon(Icons.notifications_none,
//                             color: Colors.white),
//                       )
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   Row(
//                     children: [
//                       const Icon(Icons.location_on,
//                           color: Colors.white, size: 18
//                       ),
//                       const SizedBox(width: 6),
//                       const Text(
//                         "Hyderabad",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 5
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.18),
//                           borderRadius: BorderRadius.circular(999),
//                         ),
//                         child: const Text(
//                           "Fast Delivery",
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 12,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                   const SizedBox(height: 18),
//
//                   /// Search + Filter (Search also filters restaurants)
//                   Container(
//                     height: 52,
//                     padding: const EdgeInsets.symmetric(horizontal: 12),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(16),
//                       boxShadow: const [
//                         BoxShadow(
//                           blurRadius: 14,
//                           offset: Offset(0, 8),
//                           color: Color(0x1A000000),
//                         )
//                       ],
//                     ),
//                     child: Row(
//                       children: [
//                         const Icon(Icons.search, color: Colors.black54),
//                         const SizedBox(width: 8),
//                         Expanded(
//                           child: TextField(
//                             controller: _searchController,
//                             onChanged: (_) => setState(() {}),
//                             decoration: const InputDecoration(
//                               hintText: "Search food, restaurants...",
//                               border: InputBorder.none,
//                             ),
//                           ),
//                         ),
//                         Container(
//                           height: 38,
//                           width: 38,
//                           decoration: BoxDecoration(
//                             gradient: const LinearGradient(
//                               colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
//                             ),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: const Icon(Icons.tune,
//                               color: Colors.white, size: 20),
//                         )
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             const SizedBox(height: 18),
//
//             /// Categories
//             const Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16),
//               child: Text(
//                 "Categories",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
//               ),
//             ),
//             const SizedBox(height: 12),
//
//             SizedBox(
//               height: 110,
//               child: ListView.separated(
//                 scrollDirection: Axis.horizontal,
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 itemCount: categories.length,
//                 separatorBuilder: (_, __) => const SizedBox(width: 12),
//                 itemBuilder: (context, i) {
//                   final isSelected = selectedCategory == i;
//                   return GestureDetector(
//                     onTap: () => setState(() => selectedCategory = i),
//                     child: AnimatedContainer(
//                       duration: const Duration(milliseconds: 250),
//                       padding: const EdgeInsets.all(10),
//                       width: 90,
//                       decoration: BoxDecoration(
//                         color: isSelected ? Colors.white : const Color(0xFFF0F2F7),
//                         borderRadius: BorderRadius.circular(18),
//                         border: Border.all(
//                           color: isSelected
//                               ? const Color(0xFFFF3D54).withOpacity(0.25)
//                               : Colors.black.withOpacity(0.06),
//                         ),
//                         boxShadow: [
//                           if (isSelected)
//                             const BoxShadow(
//                               blurRadius: 16,
//                               offset: Offset(0, 10),
//                               color: Color(0x1A000000),
//                             )
//                         ],
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(14),
//                             child: Image.asset(
//                               categories[i]["img"]!,
//                               height: 46,
//                               width: 46,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             categories[i]["title"]!,
//                             style: TextStyle(
//                               fontWeight:
//                               isSelected ? FontWeight.w800 : FontWeight.w600,
//                               fontSize: 12,
//                             ),
//                           )
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//
//             const SizedBox(height: 12),
//
//             /// Offers
//             const Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16),
//               child: Text(
//                 "Offers",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
//               ),
//             ),
//             const SizedBox(height: 12),
//
//             SizedBox(
//               height: 160,
//               width: size.width,
//               child: PageView.builder(
//                 controller: _offerController,
//                 // ✅ infinite: very big itemCount
//                 itemCount: 1000000,
//                 onPageChanged: (i) => setState(() => _offerIndex = i),
//                 itemBuilder: (context, index) {
//                   final img = offerImages[index % offerImages.length];
//                   return AnimatedContainer(
//                     duration: const Duration(milliseconds: 250),
//                     margin: const EdgeInsets.symmetric(horizontal: 6),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(18),
//                       boxShadow: const [
//                         BoxShadow(
//                           blurRadius: 16,
//                           offset: Offset(0, 10),
//                           color: Color(0x1A000000),
//                         )
//                       ],
//                     ),
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(18),
//                       child: Image.asset(img, fit: BoxFit.cover),
//                     ),
//                   );
//                 },
//               ),
//             ),
//
//             const SizedBox(height: 10),
//
//             /// Dots indicator (based on modulo)
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: List.generate(offerImages.length, (i) {
//                 final active = i == offerDotIndex;
//                 return AnimatedContainer(
//                   duration: const Duration(milliseconds: 250),
//                   margin: const EdgeInsets.symmetric(horizontal: 4),
//                   height: 7,
//                   width: active ? 18 : 7,
//                   decoration: BoxDecoration(
//                     color: active ? const Color(0xFFFF3D54) : Colors.black12,
//                     borderRadius: BorderRadius.circular(99),
//                   ),
//                 );
//               }),
//             ),
//
//             const SizedBox(height: 18),
//
//             /// Restaurants
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Row(
//                 children: [
//                   const Text(
//                     "Book Your Restaurant",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
//                   ),
//                   const Spacer(),
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(999),
//                       border: Border.all(color: Colors.black.withOpacity(0.06)),
//                     ),
//                     child: Text(
//                       "${filteredRestaurants.length} found",
//                       style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//             const SizedBox(height: 12),
//
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Column(
//                 children: filteredRestaurants.map((r) {
//                   final id = r["id"].toString();
//                   final isFav = favoriteIds.contains(id);
//
//                   return GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => RestaurantDetailScreen(
//                             title: r["title"],
//                             imagePath: r["image"],
//                             description: r["description"],
//                             location: r["location"],
//                             timing: r["timing"],
//                             rating: r["rating"],
//                             eta: r["eta"],
//                             distance: r["distance"],
//                             tag: r["tag"],
//                             isFav: isFav,
//                             onFavToggle: () {
//                               setState(() {
//                                 if (favoriteIds.contains(id)) {
//                                   favoriteIds.remove(id);
//                                 } else {
//                                   favoriteIds.add(id);
//                                 }
//                               });
//                             },
//                           ),
//                         ),
//                       );
//                     },
//                     child: restaurantCard(
//                       r["title"],
//                       r["image"],
//                       r["description"],
//                       rating: r["rating"],
//                       eta: r["eta"],
//                       distance: r["distance"],
//                       tag: r["tag"],
//                       isFav: isFav,
//                       onFavTap: () {
//                         setState(() {
//                           if (favoriteIds.contains(id)) {
//                             favoriteIds.remove(id);
//                           } else {
//                             favoriteIds.add(id);
//                           }
//                         });
//                       },
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ),
//
//             const SizedBox(height: 28),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// /// ✅ Restaurant Card (with Favorite ❤️)
// Widget restaurantCard(
//     String title,
//     String imagePath,
//     String description, {
//       String rating = "4.5",
//       String eta = "20-25 min",
//       String distance = "1.2 km",
//       String tag = "Popular",
//       bool isFav = false,
//       VoidCallback? onFavTap,
//     }) {
//   return Container(
//     margin: const EdgeInsets.only(bottom: 16),
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(20),
//       boxShadow: const [
//         BoxShadow(
//           blurRadius: 16,
//           offset: Offset(0, 10),
//           color: Color(0x14000000),
//         )
//       ],
//       border: Border.all(color: Colors.black.withOpacity(0.06)),
//     ),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Stack(
//           children: [
//             ClipRRect(
//               borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
//               child: Image.asset(
//                 imagePath,
//                 height: 170,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//               ),
//             ),
//
//             // Tag
//             Positioned(
//               top: 12,
//               left: 12,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.92),
//                   borderRadius: BorderRadius.circular(999),
//                 ),
//                 child: Text(
//                   tag,
//                   style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
//                 ),
//               ),
//             ),
//
//             // Rating
//             Positioned(
//               top: 12,
//               right: 12,
//               child: Row(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//                     decoration: BoxDecoration(
//                       color: Colors.black.withOpacity(0.55),
//                       borderRadius: BorderRadius.circular(999),
//                     ),
//                     child: Row(
//                       children: [
//                         const Icon(Icons.star, size: 14, color: Colors.amber),
//                         const SizedBox(width: 4),
//                         Text(
//                           rating,
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.w800,
//                             fontSize: 12,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//
//                   // ✅ Favorite button
//                   GestureDetector(
//                     onTap: onFavTap,
//                     child: Container(
//                       height: 34,
//                       width: 34,
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.92),
//                         borderRadius: BorderRadius.circular(999),
//                       ),
//                       child: Icon(
//                         isFav ? Icons.favorite : Icons.favorite_border,
//                         color: isFav ? const Color(0xFFFF3D54) : Colors.black54,
//                         size: 18,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//
//         Padding(
//           padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
//               ),
//               const SizedBox(height: 6),
//               Text(
//                 description,
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(fontSize: 13, color: Colors.black54),
//               ),
//               const SizedBox(height: 10),
//               Row(
//                 children: [
//                   _miniInfo(Icons.timer_outlined, eta),
//                   const SizedBox(width: 10),
//                   _miniInfo(Icons.place_outlined, distance),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ],
//     ),
//   );
// }
//
// Widget _miniInfo(IconData icon, String text) {
//   return Container(
//     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//     decoration: BoxDecoration(
//       color: const Color(0xFFF0F2F7),
//       borderRadius: BorderRadius.circular(999),
//     ),
//     child: Row(
//       children: [
//         Icon(icon, size: 16, color: Colors.black54),
//         const SizedBox(width: 6),
//         Text(
//           text,
//           style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
//         ),
//       ],
//     ),
//   );
// }
//
// /// ✅ Detail Screen (Premium + Favorite)
// class RestaurantDetailScreen extends StatelessWidget {
//   final String title;
//   final String imagePath;
//   final String description;
//   final String location;
//   final String timing;
//
//   final String rating;
//   final String eta;
//   final String distance;
//   final String tag;
//
//   final bool isFav;
//   final VoidCallback onFavToggle;
//
//   const RestaurantDetailScreen({
//     super.key,
//     required this.title,
//     required this.imagePath,
//     required this.description,
//     required this.location,
//     required this.timing,
//     required this.rating,
//     required this.eta,
//     required this.distance,
//     required this.tag,
//     required this.isFav,
//     required this.onFavToggle,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F7FB),
//       body: Stack(
//         children: [
//           CustomScrollView(
//             slivers: [
//               SliverAppBar(
//                 expandedHeight: 260,
//                 pinned: true,
//                 elevation: 0,
//                 title: Text(title),
//                 actions: [
//                   IconButton(
//                     onPressed: onFavToggle,
//                     icon: Icon(
//                       isFav ? Icons.favorite : Icons.favorite_border,
//                       color: isFav ? const Color(0xFFFF3D54) : Colors.white,
//                     ),
//                   )
//                 ],
//                 flexibleSpace: FlexibleSpaceBar(
//                   background: Stack(
//                     fit: StackFit.expand,
//                     children: [
//                       Image.asset(imagePath, fit: BoxFit.cover),
//                       Container(
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [
//                               Colors.black.withOpacity(0.55),
//                               Colors.transparent,
//                               Colors.black.withOpacity(0.55),
//                             ],
//                             begin: Alignment.topCenter,
//                             end: Alignment.bottomCenter,
//                           ),
//                         ),
//                       ),
//                       Positioned(
//                         left: 16,
//                         bottom: 16,
//                         child: Row(
//                           children: [
//                             _pillDark(tag),
//                             const SizedBox(width: 8),
//                             _pillDark("⭐ $rating"),
//                             const SizedBox(width: 8),
//                             _pillDark(distance),
//                           ],
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//               SliverToBoxAdapter(
//                 child: Padding(
//                   padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         title,
//                         style: const TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.w900,
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//                       Row(
//                         children: [
//                           const Icon(Icons.location_on, color: Color(0xFFFF3D54)),
//                           const SizedBox(width: 8),
//                           Expanded(child: Text(location)),
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//                       Row(
//                         children: [
//                           const Icon(Icons.access_time, color: Color(0xFFFF8A00)),
//                           const SizedBox(width: 8),
//                           Expanded(child: Text(timing)),
//                         ],
//                       ),
//                       const SizedBox(height: 16),
//                       Text(
//                         description,
//                         style: const TextStyle(fontSize: 15, height: 1.4),
//                       ),
//                       const SizedBox(height: 18),
//                       Row(
//                         children: [
//                           Expanded(child: _infoCard("Delivery Time", eta)),
//                           const SizedBox(width: 12),
//                           Expanded(child: _infoCard("Distance", distance)),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               )
//             ],
//           ),
//
//           /// Bottom Sticky Button
//           Positioned(
//             left: 16,
//             right: 16,
//             bottom: 18,
//             child: SizedBox(
//               height: 54,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   padding: EdgeInsets.zero,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   elevation: 10,
//                   shadowColor: const Color(0x33000000),
//                 ),
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (_) => MenuScreen()),
//                   );
//                 },
//                 child: Ink(
//                   decoration: const BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
//                     ),
//                     borderRadius: BorderRadius.all(Radius.circular(16)),
//                   ),
//                   child: const Center(
//                     child: Text(
//                       "View Menu",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w900,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   Widget _pillDark(String text) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: Colors.black.withOpacity(0.55),
//         borderRadius: BorderRadius.circular(999),
//       ),
//       child: Text(
//         text,
//         style: const TextStyle(
//           color: Colors.white,
//           fontSize: 12,
//           fontWeight: FontWeight.w800,
//         ),
//       ),
//     );
//   }
//
//   Widget _infoCard(String title, String value) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: Colors.black.withOpacity(0.06)),
//         boxShadow: const [
//           BoxShadow(
//             blurRadius: 16,
//             offset: Offset(0, 10),
//             color: Color(0x14000000),
//           )
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: const TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w800,
//               color: Colors.black54,
//             ),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             value,
//             style: const TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.w900,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:tastytrack/MenuDetails/Menu_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ✅ Offers: infinite loop
  late final PageController _offerController;
  Timer? _offerTimer;
  int _offerIndex = 0;

  final TextEditingController _searchController = TextEditingController();

  // ✅ Categories
  final List<Map<String, String>> categories = const [
    {"title": "All", "img": "assets/images/img_5.png"},
    {"title": "Burger", "img": "assets/images/img_3.png"},
    {"title": "Pizza", "img": "assets/images/img_2.png"},
    {"title": "Roll", "img": "assets/images/img_7.png"},
    {"title": "Chicken", "img": "assets/images/img_5.png"},
    {"title": "Paneer", "img": "assets/images/img_6.png"},
    {"title": "Momo", "img": "assets/images/img_8.png"},
  ];
  int selectedCategory = 0;

  final List<String> offerImages = [
    "assets/images/img_12.png",
    "assets/images/img_10.png",
    "assets/images/img_11.png",
  ];

  // ✅ Restaurants
  final List<Map<String, dynamic>> restaurants = [
    {
      "id": "shahi_crown",
      "title": "Shahi Crown Hotel",
      "image": "assets/images/img_17.png",
      "description":
      "Luxury stay with royal interiors and delicious Hyderabadi cuisine. Known for royal interiors, elegant ambiance, and authentic dishes.",
      "location": "Banjara Hills, Hyderabad",
      "timing": "10:00 AM - 11:00 PM",
      "rating": "4.6",
      "eta": "25-30 min",
      "distance": "2.1 km",
      "tag": "Premium",
      "category": "Chicken",
    },
    {
      "id": "pizza_hub",
      "title": "Pizza Hub",
      "image": "assets/images/img_19.png",
      "description":
      "Cheesy pizzas with fresh toppings and fast delivery. One of the most popular pizza destinations in Madhapur.",
      "location": "Madhapur, Hyderabad",
      "timing": "9:00 AM - 12:00 AM",
      "rating": "4.4",
      "eta": "20-25 min",
      "distance": "1.4 km",
      "tag": "Best Seller",
      "category": "Pizza",
    },
    {
      "id": "royal_family",
      "title": "Royal Family Restaurant",
      "image": "assets/images/img_18.png",
      "description":
      "Perfect dining for families. Known for Indian, Chinese, and Mughlai dishes with a comfortable ambiance.",
      "location": "Madhapur, Hyderabad",
      "timing": "9:00 AM - 12:00 AM",
      "rating": "4.5",
      "eta": "30-35 min",
      "distance": "3.0 km",
      "tag": "Family",
      "category": "Paneer",
    },
  ];

  // ✅ Food items for search (optional in home search)
  final List<Map<String, dynamic>> foodItems = [
    {
      "id": "f1",
      "name": "Chicken Biryani",
      "restaurantId": "shahi_crown",
      "restaurantName": "Shahi Crown Hotel",
      "price": 289,
      "img": "assets/images/img_11.png",
    },
    {
      "id": "f2",
      "name": "Cheese Burger",
      "restaurantId": "pizza_hub",
      "restaurantName": "Pizza Hub",
      "price": 149,
      "img": "assets/images/img_3.png",
    },
    {
      "id": "f3",
      "name": "Paneer Tikka",
      "restaurantId": "royal_family",
      "restaurantName": "Royal Family Restaurant",
      "price": 199,
      "img": "assets/images/img_6.png",
    },
  ];

  // ✅ Favorites
  final Set<String> favoriteIds = {};

  // ---------------------------------------------------
  // ✅ FILTER STATE (Home Screen)
  // ---------------------------------------------------
  // sort: Rating | Nearest | Fastest
  String _sort = "Rating";
  String _tagFilter = "All"; // All, Premium, Best Seller, Family
  double _minRating = 0.0; // 0 to 5
  double _maxDistanceKm = 20.0; // slider

  // helpers
  bool get isSearching => _searchController.text.trim().isNotEmpty;
  int get offerDotIndex => _offerIndex % offerImages.length;

  double _toRating(dynamic v) {
    if (v == null) return 0;
    return double.tryParse(v.toString()) ?? 0;
  }

  double _toDistanceKm(dynamic v) {
    final s = (v ?? "").toString().toLowerCase().trim(); // "2.1 km"
    final numStr = s.replaceAll("km", "").trim();
    return double.tryParse(numStr) ?? 999;
  }

  int _etaToMinutes(dynamic v) {
    // "25-30 min" -> 25 (use first)
    final s = (v ?? "").toString().toLowerCase().trim();
    final first = s.split("-").first.replaceAll("min", "").trim();
    return int.tryParse(first) ?? 999;
  }

  @override
  void initState() {
    super.initState();

    _offerIndex = offerImages.length * 1000;
    _offerController = PageController(
      viewportFraction: 0.92,
      initialPage: _offerIndex,
    );

    _offerTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted) return;
      _offerIndex++;
      _offerController.animateToPage(
        _offerIndex,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeInOut,
      );
      setState(() {});
    });
  }

  @override
  void dispose() {
    _offerTimer?.cancel();
    _offerController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  // ✅ restaurants after category + search + filters + sort
  List<Map<String, dynamic>> get filteredRestaurants {
    final cat = categories[selectedCategory]["title"]!;
    final query = _searchController.text.trim().toLowerCase();

    // 1) base filter
    var list = restaurants.where((r) {
      final matchesCategory = (cat == "All") || (r["category"] == cat);

      final matchesSearch = query.isEmpty ||
          r["title"].toString().toLowerCase().contains(query) ||
          r["location"].toString().toLowerCase().contains(query) ||
          r["tag"].toString().toLowerCase().contains(query) ||
          r["category"].toString().toLowerCase().contains(query);

      // 2) tag filter
      final matchesTag = _tagFilter == "All" || (r["tag"] == _tagFilter);

      // 3) rating filter
      final rating = _toRating(r["rating"]);
      final matchesRating = rating >= _minRating;

      // 4) distance filter
      final dist = _toDistanceKm(r["distance"]);
      final matchesDistance = dist <= _maxDistanceKm;

      return matchesCategory &&
          matchesSearch &&
          matchesTag &&
          matchesRating &&
          matchesDistance;
    }).toList();

    // 5) sort
    if (_sort == "Rating") {
      list.sort((a, b) => _toRating(b["rating"]).compareTo(_toRating(a["rating"])));
    } else if (_sort == "Nearest") {
      list.sort((a, b) =>
          _toDistanceKm(a["distance"]).compareTo(_toDistanceKm(b["distance"])));
    } else if (_sort == "Fastest") {
      list.sort((a, b) => _etaToMinutes(a["eta"]).compareTo(_etaToMinutes(b["eta"])));
    }

    return list;
  }

  // ✅ food results (optional in search results)
  List<Map<String, dynamic>> get filteredFoods {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) return [];
    return foodItems.where((f) {
      return f["name"].toString().toLowerCase().contains(query) ||
          f["restaurantName"].toString().toLowerCase().contains(query);
    }).toList();
  }

  void _openFilterSheet() {
    // temp state for bottomsheet
    String tempSort = _sort;
    String tempTag = _tagFilter;
    double tempMinRating = _minRating;
    double tempMaxDist = _maxDistanceKm;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setBS) {
            return Container(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 14,
                bottom: 16 + MediaQuery.of(context).padding.bottom,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 5,
                        width: 42,
                        decoration: BoxDecoration(
                          color: Colors.black12,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                      const Spacer(),
                      const Text(
                        "Filter Restaurants",
                        style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          setBS(() {
                            tempSort = "Rating";
                            tempTag = "All";
                            tempMinRating = 0.0;
                            tempMaxDist = 20.0;
                          });
                        },
                        child: const Text("Reset"),
                      )
                    ],
                  ),
                  const SizedBox(height: 12),

                  const Text("Sort by", style: TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _chip(
                        label: "Rating",
                        active: tempSort == "Rating",
                        onTap: () => setBS(() => tempSort = "Rating"),
                      ),
                      _chip(
                        label: "Nearest",
                        active: tempSort == "Nearest",
                        onTap: () => setBS(() => tempSort = "Nearest"),
                      ),
                      _chip(
                        label: "Fastest",
                        active: tempSort == "Fastest",
                        onTap: () => setBS(() => tempSort = "Fastest"),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  const Text("Tag", style: TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _chip(
                          label: "All",
                          active: tempTag == "All",
                          onTap: () => setBS(() => tempTag = "All"),
                        ),
                        const SizedBox(width: 10),
                        _chip(
                          label: "Premium",
                          active: tempTag == "Premium",
                          onTap: () => setBS(() => tempTag = "Premium"),
                        ),
                        const SizedBox(width: 10),
                        _chip(
                          label: "Best Seller",
                          active: tempTag == "Best Seller",
                          onTap: () => setBS(() => tempTag = "Best Seller"),
                        ),
                        const SizedBox(width: 10),
                        _chip(
                          label: "Family",
                          active: tempTag == "Family",
                          onTap: () => setBS(() => tempTag = "Family"),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  Row(
                    children: [
                      const Text("Minimum rating",
                          style: TextStyle(fontWeight: FontWeight.w900)),
                      const Spacer(),
                      Text(
                        tempMinRating.toStringAsFixed(1),
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ],
                  ),
                  Slider(
                    value: tempMinRating,
                    min: 0,
                    max: 5,
                    divisions: 50,
                    activeColor: const Color(0xFFFF3D54),
                    onChanged: (v) => setBS(() => tempMinRating = v),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      const Text("Max distance (km)",
                          style: TextStyle(fontWeight: FontWeight.w900)),
                      const Spacer(),
                      Text(
                        tempMaxDist.toStringAsFixed(1),
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ],
                  ),
                  Slider(
                    value: tempMaxDist,
                    min: 0.5,
                    max: 20,
                    divisions: 39,
                    activeColor: const Color(0xFFFF8A00),
                    onChanged: (v) => setBS(() => tempMaxDist = v),
                  ),

                  const SizedBox(height: 14),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                        backgroundColor: const Color(0xFFFF3D54),
                      ),
                      onPressed: () {
                        setState(() {
                          _sort = tempSort;
                          _tagFilter = tempTag;
                          _minRating = tempMinRating;
                          _maxDistanceKm = tempMaxDist;
                        });
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Apply Filters",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  static Widget _chip({
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: active ? const Color(0xFFFFF1F3) : const Color(0xFFF0F2F7),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: active
                ? const Color(0xFFFF3D54).withOpacity(0.45)
                : Colors.black.withOpacity(0.06),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 12,
            color: active ? const Color(0xFFFF3D54) : Colors.black87,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final foodResults = filteredFoods;
    final restaurantResults = filteredRestaurants;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ✅ Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 54, 16, 22),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 18,
                    offset: Offset(0, 10),
                    color: Color(0x22000000),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        "TastyTrack",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        height: 38,
                        width: 38,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.18),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.22),
                          ),
                        ),
                        child: const Icon(Icons.notifications_none,
                            color: Colors.white),
                      )
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on,
                          color: Colors.white, size: 18),
                      const SizedBox(width: 6),
                      const Text(
                        "Hyderabad",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.18),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Text(
                          "Fast Delivery",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 18),

                  /// ✅ Search + Filter Icon (Filter opens bottom sheet)
                  Container(
                    height: 52,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 14,
                          offset: Offset(0, 8),
                          color: Color(0x1A000000),
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search, color: Colors.black54),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged: (_) => setState(() {}),
                            decoration: const InputDecoration(
                              hintText: "Search food, restaurants...",
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        if (isSearching)
                          GestureDetector(
                            onTap: () {
                              _searchController.clear();
                              FocusScope.of(context).unfocus();
                              setState(() {});
                            },
                            child: Container(
                              height: 34,
                              width: 34,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF0F2F7),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: const Icon(Icons.close,
                                  size: 18, color: Colors.black54),
                            ),
                          ),
                        const SizedBox(width: 10),

                        /// ✅ FILTER BUTTON
                        GestureDetector(
                          onTap: _openFilterSheet,
                          child: Container(
                            height: 38,
                            width: 38,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.tune,
                                color: Colors.white, size: 20),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            /// ✅ Categories
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Categories",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: 12),

            SizedBox(
              height: 110,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, i) {
                  final isSelected = selectedCategory == i;
                  return GestureDetector(
                    onTap: () => setState(() => selectedCategory = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      padding: const EdgeInsets.all(10),
                      width: 90,
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white : const Color(0xFFF0F2F7),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFFFF3D54).withOpacity(0.25)
                              : Colors.black.withOpacity(0.06),
                        ),
                        boxShadow: [
                          if (isSelected)
                            const BoxShadow(
                              blurRadius: 16,
                              offset: Offset(0, 10),
                              color: Color(0x1A000000),
                            )
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.asset(
                              categories[i]["img"]!,
                              height: 46,
                              width: 46,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            categories[i]["title"]!,
                            style: TextStyle(
                              fontWeight:
                              isSelected ? FontWeight.w800 : FontWeight.w600,
                              fontSize: 12,
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            /// ✅ Offers
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Offers",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: 12),

            SizedBox(
              height: 160,
              width: size.width,
              child: PageView.builder(
                controller: _offerController,
                itemCount: 1000000,
                onPageChanged: (i) => setState(() => _offerIndex = i),
                itemBuilder: (context, index) {
                  final img = offerImages[index % offerImages.length];
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 16,
                          offset: Offset(0, 10),
                          color: Color(0x1A000000),
                        )
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.asset(img, fit: BoxFit.cover),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            /// ✅ Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(offerImages.length, (i) {
                final active = i == offerDotIndex;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 7,
                  width: active ? 18 : 7,
                  decoration: BoxDecoration(
                    color: active ? const Color(0xFFFF3D54) : Colors.black12,
                    borderRadius: BorderRadius.circular(99),
                  ),
                );
              }),
            ),

            const SizedBox(height: 18),

            /// ✅ Restaurants header + active filter pills
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        isSearching ? "Search Results" : "Book Your Restaurant",
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w800),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(999),
                          border:
                          Border.all(color: Colors.black.withOpacity(0.06)),
                        ),
                        child: Text(
                          "${restaurantResults.length} found",
                          style: const TextStyle(
                              fontWeight: FontWeight.w800, fontSize: 12),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _pill("Sort: $_sort"),
                      const SizedBox(width: 8),
                      _pill("Tag: $_tagFilter"),
                      const SizedBox(width: 8),
                      _pill("⭐ ${_minRating.toStringAsFixed(1)}+"),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            /// ✅ Food results (only when searching)
            if (isSearching && foodResults.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Food Results",
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 8),
                    ...foodResults.map((f) => foodSearchTile(
                      context,
                      name: f["name"],
                      restaurant: f["restaurantName"],
                      price: f["price"].toString(),
                      img: f["img"],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => MenuScreen( initialRestaurantId: f["id"],)),
                        );
                      },
                    )),
                    const SizedBox(height: 14),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 6),
                      child: Text(
                        "Restaurant Results",
                        style:
                        TextStyle(fontSize: 15, fontWeight: FontWeight.w900),
                      ),
                    ),
                  ],
                ),
              ),

            /// ✅ Restaurants list
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: restaurantResults.map((r) {
                  final id = r["id"].toString();
                  final isFav = favoriteIds.contains(id);

                  return restaurantCard(
                    r["title"],
                    r["image"],
                    r["description"],
                    rating: r["rating"],
                    eta: r["eta"],
                    distance: r["distance"],
                    tag: r["tag"],
                    isFav: isFav,
                    onFavTap: () {
                      setState(() {
                        favoriteIds.contains(id)
                            ? favoriteIds.remove(id)
                            : favoriteIds.add(id);
                      });
                    },
                    onCardTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RestaurantDetailScreen(
                            title: r["title"],
                            imagePath: r["image"],
                            description: r["description"],
                            location: r["location"],
                            timing: r["timing"],
                            rating: r["rating"],
                            eta: r["eta"],
                            distance: r["distance"],
                            tag: r["tag"],
                            isFav: isFav,
                            onFavToggle: () {
                              setState(() {
                                favoriteIds.contains(id)
                                    ? favoriteIds.remove(id)
                                    : favoriteIds.add(id);
                              });
                            },
                            restaurantId: r["id"].toString(),
                          ),
                        ),
                      );
                    },
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }

  Widget _pill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
      ),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12),
      ),
    );
  }
}

/// ✅ Restaurant Card
Widget restaurantCard(
    String title,
    String imagePath,
    String description, {
      String rating = "4.5",
      String eta = "20-25 min",
      String distance = "1.2 km",
      String tag = "Popular",
      bool isFav = false,
      VoidCallback? onFavTap,
      VoidCallback? onCardTap,
    }) {
  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(
          blurRadius: 16,
          offset: Offset(0, 10),
          color: Color(0x14000000),
        )
      ],
      border: Border.all(color: Colors.black.withOpacity(0.06)),
    ),
    child: Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onCardTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(20)),
                  child: Image.asset(
                    imagePath,
                    height: 170,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.92),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      tag,
                      style: const TextStyle(
                          fontWeight: FontWeight.w800, fontSize: 12),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.55),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star,
                                size: 14, color: Colors.amber),
                            const SizedBox(width: 4),
                            Text(
                              rating,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Material(
                        color: Colors.white.withOpacity(0.92),
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: onFavTap,
                          child: SizedBox(
                            height: 34,
                            width: 34,
                            child: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color: isFav
                                  ? const Color(0xFFFF3D54)
                                  : Colors.black54,
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style:
                    const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _miniInfo(Icons.timer_outlined, eta),
                      const SizedBox(width: 10),
                      _miniInfo(Icons.place_outlined, distance),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _miniInfo(IconData icon, String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: const Color(0xFFF0F2F7),
      borderRadius: BorderRadius.circular(999),
    ),
    child: Row(
      children: [
        Icon(icon, size: 16, color: Colors.black54),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
        ),
      ],
    ),
  );
}

/// ✅ Food Search Tile
Widget foodSearchTile(
    BuildContext context, {
      required String name,
      required String restaurant,
      required String price,
      required String img,
      required VoidCallback onTap,
    }) {
  return Container(
    margin: const EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: Colors.black.withOpacity(0.06)),
      boxShadow: const [
        BoxShadow(
          blurRadius: 12,
          offset: Offset(0, 8),
          color: Color(0x14000000),
        )
      ],
    ),
    child: ListTile(
      onTap: onTap,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset(img, height: 48, width: 48, fit: BoxFit.cover),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w900)),
      subtitle: Text(restaurant),
      trailing: Text("₹$price", style: const TextStyle(fontWeight: FontWeight.w900)),
    ),
  );
}

class RestaurantDetailScreen extends StatefulWidget {
  final String restaurantId;

  final String title;
  final String imagePath;
  final String description;
  final String location;
  final String timing;

  final String rating;
  final String eta;
  final String distance;
  final String tag;

  final bool isFav;
  final VoidCallback onFavToggle;

  const RestaurantDetailScreen({
    super.key,
    required this.restaurantId,
    required this.title,
    required this.imagePath,
    required this.description,
    required this.location,
    required this.timing,
    required this.rating,
    required this.eta,
    required this.distance,
    required this.tag,
    required this.isFav,
    required this.onFavToggle,
  });

  @override
  State<RestaurantDetailScreen> createState() => _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends State<RestaurantDetailScreen>
    with SingleTickerProviderStateMixin {
  late bool _isFav;

  late final AnimationController _favAnim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
    lowerBound: 0.90,
    upperBound: 1.10,
  );

  @override
  void initState() {
    super.initState();
    _isFav = widget.isFav;
    _favAnim.value = 1.0;
  }

  @override
  void dispose() {
    _favAnim.dispose();
    super.dispose();
  }

  void _toggleFav() {
    widget.onFavToggle();
    setState(() => _isFav = !_isFav);

    // ✅ small pop animation
    _favAnim.forward(from: 0.95).then((_) => _favAnim.reverse());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 300,
                pinned: true,
                elevation: 0,
                backgroundColor: Colors.transparent,
                automaticallyImplyLeading: false,

                // ✅ title when collapsed (optional)
                title: Text(
                  widget.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                centerTitle: true,
                titleTextStyle: const TextStyle(
                  color: Colors.white, // ✅ transparent bg pe white better
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),

                flexibleSpace: FlexibleSpaceBar(
                  // ✅ Agar title padding chahiye to yahan do
                  titlePadding: const EdgeInsetsDirectional.only(
                    start: 56,
                    end: 56,
                    bottom: 16,
                  ),

                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(widget.imagePath, fit: BoxFit.cover),

                      // ✅ premium overlay
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withOpacity(0.65),
                              Colors.transparent,
                              Colors.black.withOpacity(0.55),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),

                      // ✅ Tag + rating + distance pills (bottom)
                      Positioned(
                        left: 16,
                        right: 16,
                        bottom: 16,
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            _pillDark(widget.tag),
                            _pillDark("⭐ ${widget.rating}"),
                            _pillDark(widget.distance),
                            _pillDark(widget.eta),
                          ],
                        ),
                      ),

                      // ✅ top glass buttons
                      Positioned(
                        left: 16,
                        top: MediaQuery.of(context).padding.top + 10,
                        child: _glassIconButton(
                          icon: Icons.arrow_back,
                          onTap: () => Navigator.pop(context),
                        ),
                      ),
                      Positioned(
                        right: 16,
                        top: MediaQuery.of(context).padding.top + 10,
                        child: ScaleTransition(
                          scale: _favAnim,
                          child: _glassIconButton(
                            icon: _isFav ? Icons.favorite : Icons.favorite_border,
                            iconColor: _isFav ? const Color(0xFFFF3D54) : Colors.white,
                            onTap: _toggleFav,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ✅ remove this (not supported)
                // flexibleSpaceTitlePadding: ...

                // ✅ remove bottom PreferredSize (not needed)
                // bottom: PreferredSize(...)

                // ✅ remove surfaceTintColor if error aata ho old flutter me
                // surfaceTintColor: Colors.transparent,
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ✅ Title + small sub row
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _miniBadge("⭐ ${widget.rating}"),
                          const SizedBox(width: 8),
                          _miniBadge(widget.tag),
                          const SizedBox(width: 8),
                          _miniBadge(widget.distance),
                        ],
                      ),

                      const SizedBox(height: 18),

                      // ✅ Info cards
                      Row(
                        children: [
                          Expanded(
                            child: _infoCard(
                              icon: Icons.access_time,
                              title: "Open Hours",
                              value: widget.timing,
                              accent: const Color(0xFFFF8A00),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _infoCard(
                              icon: Icons.timer_outlined,
                              title: "Delivery",
                              value: widget.eta,
                              accent: const Color(0xFFFF3D54),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _wideInfoCard(
                        icon: Icons.location_on,
                        title: "Location",
                        value: widget.location,
                      ),

                      const SizedBox(height: 18),

                      // ✅ About section
                      const Text(
                        "About",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.description,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 18),

                      // ✅ Actions row (optional)
                      Row(
                        children: [
                          Expanded(
                            child: _outlineButton(
                              icon: Icons.call,
                              label: "Call",
                              onTap: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("Call feature add kar sakte hain")),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _outlineButton(
                              icon: Icons.directions,
                              label: "Directions",
                              onTap: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("Maps open feature add kar sakte hain")),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),

          // ✅ Premium sticky bottom bar
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _bottomBar(context),
          ),
        ],
      ),
    );
  }

  Widget _bottomBar(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 12,
            bottom: 12 + MediaQuery.of(context).padding.bottom,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.88),
            border: Border(
              top: BorderSide(color: Colors.black.withOpacity(0.06)),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Quick Info",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${widget.eta} • ${widget.distance}",
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 10,
                    shadowColor: const Color(0x22000000),
                    backgroundColor: Colors.transparent,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MenuScreen(
                          initialRestaurantId: widget.restaurantId,
                        ),
                      ),
                    );
                  },
                  child: Ink(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 18),
                      child: Center(
                        child: Text(
                          "View Menu",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- UI Helpers ----------------

  Widget _glassIconButton({
    required IconData icon,
    Color iconColor = Colors.white,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.18),
                border: Border.all(color: Colors.white.withOpacity(0.22)),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: iconColor),
            ),
          ),
        ),
      ),
    );
  }

  Widget _pillDark(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.45),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withOpacity(0.12)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget _miniBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
        boxShadow: const [
          BoxShadow(
            blurRadius: 10,
            offset: Offset(0, 6),
            color: Color(0x0F000000),
          )
        ],
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900),
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
    required Color accent,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
        boxShadow: const [
          BoxShadow(
            blurRadius: 16,
            offset: Offset(0, 10),
            color: Color(0x14000000),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: accent.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: accent),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _wideInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
        boxShadow: const [
          BoxShadow(
            blurRadius: 16,
            offset: Offset(0, 10),
            color: Color(0x14000000),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFFF3D54).withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.location_on, color: Color(0xFFFF3D54)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _outlineButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black.withOpacity(0.06)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: Colors.black87),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
          ],
        ),
      ),
    );
  }
}

