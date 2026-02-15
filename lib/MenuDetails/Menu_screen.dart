// import 'package:flutter/material.dart';
// import 'package:tastytrack/buttomNavigationBarScreen/cart_screen.dart';
//
// class MenuScreen extends StatefulWidget {
//   const MenuScreen({super.key});
//
//   @override
//   State<MenuScreen> createState() => _MenuScreenState();
// }
//
// class _MenuScreenState extends State<MenuScreen> {
//
//   final List<Map<String, String>> menuItems = [
//     {
//       "name": "Hyderabadi Biryani",
//       "image": "assets/images/img_5.png",
//       "price": "₹249",
//       "rating": "4.5"a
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
//         title: const Text("Food Menu"),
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
//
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
//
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
//
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         item["price"]!,
//                         style: const TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.red,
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
//                           child: const Text("Add to Cart",style: TextStyle(color: Colors.white),),
//                         ),
//                       ),
//
//                       const SizedBox(width: 10),
//
//                       /// Buy Now
//                       Expanded(
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.red,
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
//                           child: const Text("Buy Now",style: TextStyle(color: Colors.white),),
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

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key, required String initialRestaurantId});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final TextEditingController _searchCtrl = TextEditingController();

  // ✅ Use Network Images (you can change urls)
  final List<Map<String, String>> menuItems = [
    {
      "name": "Hyderabadi Biryani",
      "image":
      "https://images.unsplash.com/photo-1604908177522-402f4e0e3b1f?auto=format&fit=crop&w=1200&q=60",
      "price": "₹249",
      "rating": "4.5",
      "tag": "Best Seller"
    },
    {
      "name": "Cheese Pizza",
      "image":
      "https://images.unsplash.com/photo-1548365328-8b849e6f6f3a?auto=format&fit=crop&w=1200&q=60",
      "price": "₹199",
      "rating": "4.3",
      "tag": "Cheesy"
    },
    {
      "name": "Chicken Burger",
      "image":
      "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=1200&q=60",
      "price": "₹149",
      "rating": "4.2",
      "tag": "Popular"
    },
    {
      "name": "Paneer Roll",
      "image":
      "https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=1200&q=60",
      "price": "₹129",
      "rating": "4.4",
      "tag": "Snack"
    },
  ];

  final Set<int> fav = {};
  List<Map<String, String>> filtered = [];

  @override
  void initState() {
    super.initState();
    filtered = menuItems;
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _filter(String q) {
    final query = q.trim().toLowerCase();
    setState(() {
      if (query.isEmpty) {
        filtered = menuItems;
      } else {
        filtered = menuItems
            .where((e) => e["name"]!.toLowerCase().contains(query))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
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
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const Expanded(
                      child: Text(
                        "Food Menu",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.white.withOpacity(0.22)),
                      ),
                      child: const Icon(Icons.shopping_bag_outlined,
                          color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                /// ✅ Search bar
                Container(
                  height: 54,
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
                          controller: _searchCtrl,
                          onChanged: _filter,
                          decoration: const InputDecoration(
                            hintText: "Search menu items...",
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      if (_searchCtrl.text.isNotEmpty)
                        GestureDetector(
                          onTap: () {
                            _searchCtrl.clear();
                            _filter("");
                          },
                          child: Container(
                            height: 34,
                            width: 34,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0F2F7),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.close,
                                size: 18, color: Colors.black54),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          /// ✅ Results count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  "${filtered.length} items",
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: Colors.black54,
                  ),
                ),
                const Spacer(),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: Colors.black.withOpacity(0.06)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.filter_alt_outlined,
                          size: 16, color: Colors.black54),
                      SizedBox(width: 6),
                      Text(
                        "Filter",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                // map back to original index for fav set
                final item = filtered[index];
                final originalIndex = menuItems.indexOf(item);
                final isFav = fav.contains(originalIndex);

                return _premiumMenuCard(
                  context,
                  item,
                  isFav: isFav,
                  onFavTap: () {
                    setState(() {
                      if (fav.contains(originalIndex)) {
                        fav.remove(originalIndex);
                      } else {
                        fav.add(originalIndex);
                      }
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _premiumMenuCard(
      BuildContext context,
      Map<String, String> item, {
        required bool isFav,
        required VoidCallback onFavTap,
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
          /// ✅ Image + overlays
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                const BorderRadius.vertical(top: Radius.circular(20)),
                child: _netImage(item["image"]!, height: 175),
              ),

              // Tag
              Positioned(
                top: 12,
                left: 12,
                child: _pillLight(item["tag"] ?? "Popular"),
              ),

              // Rating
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

              // ❤️ Fav
              Positioned(
                bottom: 12,
                right: 12,
                child: GestureDetector(
                  onTap: onFavTap,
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
                    child: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color:
                      isFav ? const Color(0xFFFF3D54) : Colors.black54,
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

                /// Buttons
                Row(
                  children: [
                    Expanded(
                      child: _gradientButton(
                        text: "Add to Cart",
                        icon: Icons.shopping_cart_outlined,
                        colors: const [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("${item["name"]} added to cart 🛒"),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _gradientButton(
                        text: "Buy Now",
                        icon: Icons.flash_on,
                        colors: const [Color(0xFFFF3D54), Color(0xFFFF8A00)],
                        onTap: () {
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

  /// ✅ Network image with loader + error
  Widget _netImage(String url, {double height = 160}) {
    return Image.network(
      url,
      height: height,
      width: double.infinity,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          height: height,
          color: Colors.grey[200],
          alignment: Alignment.center,
          child: const CircularProgressIndicator(strokeWidth: 2),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: height,
          color: Colors.grey[300],
          alignment: Alignment.center,
          child: const Icon(Icons.broken_image, size: 32),
        );
      },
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
        style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12),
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
