// import 'package:flutter/material.dart';
// import 'package:tastytrack/buttomNavigationBarScreen/cart_screen.dart';
//
// class Favourite extends StatefulWidget {
//   const Favourite({super.key});
//
//   @override
//   State<Favourite> createState() => _FavouriteState();
// }
//
// class _FavouriteState extends State<Favourite> {
//
//   final List<Map<String, String>> menuItems = [
//     {
//       "name": "Hyderabadi Biryani",
//       "image": "assets/images/img_5.png",
//       "price": "₹249",
//       "rating": "4.5"
//     },
//     {
//       "name": "Cheese Pizza",
//       "image": "assets/images/img_2.png",
//       "price": "₹199",
//       "rating": "4.3"
//     },
//     {
//       "name": "Chicken Burger",
//       "image": "assets/images/img_3.png",
//       "price": "₹149",
//       "rating": "4.2"
//     },
//     {
//       "name": "Paneer Roll",
//       "image": "assets/images/img_7.png",
//       "price": "₹129",
//       "rating": "4.4"
//     },
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Menu Food"),
//         centerTitle: true,
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.orange, Colors.redAccent],
//             ),
//           ),
//         ),
//       ),
//
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: menuItems.length,
//         itemBuilder: (context, index) {
//
//           final item = menuItems[index];
//
//           return Card(
//             margin: const EdgeInsets.only(bottom: 20),
//             elevation: 4,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//
//                   /// Image
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(12),
//                     child: Image.asset(
//                       item["image"]!,
//                       height: 150,
//                       width: double.infinity,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//
//                   const SizedBox(height: 10),
//
//                   /// Name
//                   Text(
//                     item["name"]!,
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//
//                   const SizedBox(height: 5),
//
//                   /// Price & Rating
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         item["price"]!,
//                         style: const TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.redAccent,
//                         ),
//                       ),
//                       Row(
//                         children: [
//                           const Icon(Icons.star,
//                               color: Colors.orange, size: 18),
//                           const SizedBox(width: 4),
//                           Text(item["rating"]!),
//                         ],
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 12),
//
//                   /// Buttons
//                   Row(
//                     children: [
//
//                       /// Add to Cart
//                       Expanded(
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.orange,
//                             shape: RoundedRectangleBorder(
//                               borderRadius:
//                               BorderRadius.circular(10),
//                             ),
//                           ),
//                           onPressed: () {
//                             ScaffoldMessenger.of(context)
//                                 .showSnackBar(
//                               SnackBar(
//                                 content: Text(
//                                     "${item["name"]} added to cart 🛒"),
//                               ),
//                             );
//                           },
//                           child: const Text(
//                             "Add to Cart",
//                             style: TextStyle(color: Colors.white),
//                           ),
//                         ),
//                       ),
//
//                       const SizedBox(width: 10),
//
//                       /// Buy Now
//                       Expanded(
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.redAccent,
//                             shape: RoundedRectangleBorder(
//                               borderRadius:
//                               BorderRadius.circular(10),
//                             ),
//                           ),
//                           onPressed: () {
//                             Navigator.push(context, MaterialPageRoute(builder: (context) => CartScreen(),));
//                             ScaffoldMessenger.of(context)
//                                 .showSnackBar(
//                               SnackBar(
//                                 content: Text(
//                                     "Buying ${item["name"]} ⚡"),
//                               ),
//                             );
//                           },
//                           child: const Text(
//                             "Buy Now",
//                             style: TextStyle(color: Colors.white),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:tastytrack/buttomNavigationBarScreen/cart_screen.dart';

class Favourite extends StatefulWidget {
  const Favourite({super.key});

  @override
  State<Favourite> createState() => _FavouriteState();
}

class _FavouriteState extends State<Favourite> {
  final List<Map<String, String>> menuItems = [
    {
      "name": "Hyderabadi Biryani",
      "image": "assets/images/img_5.png",
      "price": "₹249",
      "rating": "4.5",
      "tag": "Best Seller"
    },
    {
      "name": "Cheese Pizza",
      "image": "assets/images/img_2.png",
      "price": "₹199",
      "rating": "4.3",
      "tag": "Cheesy"
    },
    {
      "name": "Chicken Burger",
      "image": "assets/images/img_3.png",
      "price": "₹149",
      "rating": "4.2",
      "tag": "Popular"
    },
    {
      "name": "Paneer Roll",
      "image": "assets/images/img_7.png",
      "price": "₹129",
      "rating": "4.4",
      "tag": "Snack"
    },
  ];

  // ✅ Premium: favorites set (so you can remove from favourites)
  final Set<int> favIndexes = {0, 1, 2, 3};

  @override
  Widget build(BuildContext context) {
    // ✅ show only favourite items
    final favList = <Map<String, String>>[];
    final favOriginalIndex = <int>[];
    for (int i = 0; i < menuItems.length; i++) {
      if (favIndexes.contains(i)) {
        favList.add(menuItems[i]);
        favOriginalIndex.add(i);
      }
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: Column(
        children: [
          /// ✅ Premium Header
          Container(
            padding: const EdgeInsets.fromLTRB(16, 54, 16, 18),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(26),
                bottomRight: Radius.circular(26),
              ),
              boxShadow: [
                BoxShadow(
                  blurRadius: 18,
                  offset: Offset(0, 10),
                  color: Color(0x22000000),
                )
              ],
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                const Expanded(
                  child: Text(
                    "Favourites",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: Colors.white.withOpacity(0.20)),
                  ),
                  child: Text(
                    "${favList.length}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          Expanded(
            child: favList.isEmpty
                ? _emptyState()
                : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
              itemCount: favList.length,
              itemBuilder: (context, index) {
                final item = favList[index];
                final originalIndex = favOriginalIndex[index];

                return _premiumFavCard(
                  context,
                  item,
                  onRemove: () {
                    setState(() {
                      favIndexes.remove(originalIndex);
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "${item["name"]} removed from favourites 💔",
                        ),
                      ),
                    );
                  },
                  onAddToCart: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                        Text("${item["name"]} added to cart 🛒"),
                      ),
                    );
                  },
                  onBuyNow: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CartScreen()),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Buying ${item["name"]} ⚡"),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              blurRadius: 16,
              offset: Offset(0, 10),
              color: Color(0x14000000),
            )
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F2F7),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(Icons.favorite_border, size: 30),
            ),
            const SizedBox(height: 12),
            const Text(
              "No favourites yet ❤️",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 6),
            const Text(
              "Tap heart icon on items to add favourites.",
              style: TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }

  Widget _premiumFavCard(
      BuildContext context,
      Map<String, String> item, {
        required VoidCallback onRemove,
        required VoidCallback onAddToCart,
        required VoidCallback onBuyNow,
      }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
        boxShadow: const [
          BoxShadow(
            blurRadius: 16,
            offset: Offset(0, 10),
            color: Color(0x14000000),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Image + overlays
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                const BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.asset(
                  item["image"]!,
                  height: 170,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              // Tag (left)
              Positioned(
                top: 12,
                left: 12,
                child: _pillLight(item["tag"] ?? "Popular"),
              ),

              // Rating (right)
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.55),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.star, size: 14, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(
                        item["rating"] ?? "4.5",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ✅ Remove favourite button (heart)
              Positioned(
                bottom: 12,
                right: 12,
                child: GestureDetector(
                  onTap: onRemove,
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.92),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 12,
                          offset: Offset(0, 8),
                          color: Color(0x22000000),
                        )
                      ],
                    ),
                    child: const Icon(
                      Icons.favorite,
                      color: Color(0xFFFF3D54),
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Name + price chip
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item["name"]!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    _priceChip(item["price"] ?? "₹0"),
                  ],
                ),
                const SizedBox(height: 12),

                /// Buttons Row
                Row(
                  children: [
                    Expanded(
                      child: _gradientButton(
                        text: "Add to Cart",
                        icon: Icons.shopping_cart_outlined,
                        colors: const [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                        onTap: onAddToCart,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _gradientButton(
                        text: "Buy Now",
                        icon: Icons.flash_on,
                        colors: const [Color(0xFF2ECC71), Color(0xFF16A085)],
                        onTap: onBuyNow,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pillLight(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.92),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w900,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _priceChip(String price) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFFF3D54).withOpacity(0.10),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFFF3D54).withOpacity(0.25)),
      ),
      child: Text(
        price,
        style: const TextStyle(
          fontWeight: FontWeight.w900,
          color: Color(0xFFFF3D54),
        ),
      ),
    );
  }

  Widget _gradientButton({
    required String text,
    required IconData icon,
    required List<Color> colors,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      height: 46,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          elevation: 10,
          shadowColor: const Color(0x22000000),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: onTap,
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: colors),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: Colors.white, size: 18),
                const SizedBox(width: 8),
                Text(
                  text,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
