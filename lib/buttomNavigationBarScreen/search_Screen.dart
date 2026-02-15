// import 'package:flutter/material.dart';
//
// class SearchScreen extends StatefulWidget {
//   const SearchScreen({super.key});
//
//   @override
//   State<SearchScreen> createState() => _SearchScreenState();
// }
//
// class _SearchScreenState extends State<SearchScreen> {
//   final TextEditingController _searchController = TextEditingController();
//
//   // ✅ Static Data
//   final List<Map<String, String>> allItems = [
//     {
//       "name": "Hyderabadi Biryani",
//       "image": "assets/images/img_5.png",
//       "price": "₹249"
//     },
//     {
//       "name": "Cheese Pizza",
//       "image": "assets/images/img_2.png",
//       "price": "₹199"
//     },
//     {
//       "name": "Chicken Burger",
//       "image": "assets/images/img_3.png",
//       "price": "₹149"
//     },
//     {
//       "name": "Paneer Roll",
//       "image": "assets/images/img_7.png",
//       "price": "₹129"
//     },
//
//     {
//       "name": "Briyani",
//       "image": "assets/images/img_7.png",
//       "price": "₹200"
//     },
//
//     {
//       "name": "chawal sabji",
//       "image": "assets/images/img_7.png",
//       "price": "₹145"
//     },
//   ];
//
//   List<Map<String, String>> filteredItems = [];
//
//   @override
//   void initState() {
//     super.initState();
//     filteredItems = allItems;
//   }
//
//   void _filterSearch(String query) {
//     List<Map<String, String>> results = [];
//
//     if (query.isEmpty) {
//       results = allItems;
//     } else {
//       results = allItems
//           .where((item) =>
//           item["name"]!
//               .toLowerCase()
//               .contains(query.toLowerCase()))
//           .toList();
//     }
//
//     setState(() {
//       filteredItems = results;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Search Food"),
//         centerTitle: true,
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.orange, Colors.redAccent],
//             ),
//           ),
//         ),
//       ),
//       body: Column(
//         children: [
//
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: TextField(
//               controller: _searchController,
//               onChanged: _filterSearch,
//               decoration: InputDecoration(
//                 hintText: "Search food...",
//                 prefixIcon: const Icon(Icons.search),
//                 filled: true,
//                 fillColor: Colors.grey.shade200,
//                 contentPadding:
//                 const EdgeInsets.symmetric(vertical: 0),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//             ),
//           ),
//
//
//           Expanded(
//             child: filteredItems.isEmpty
//                 ? const Center(
//               child: Text(
//                 "No food found 😔",
//                 style: TextStyle(fontSize: 16),
//               ),
//             )
//                 : ListView.builder(
//               itemCount: filteredItems.length,
//               itemBuilder: (context, index) {
//                 final item = filteredItems[index];
//
//                 return Card(
//                   margin: const EdgeInsets.symmetric(
//                       horizontal: 16, vertical: 8),
//                   elevation: 3,
//                   shape: RoundedRectangleBorder(
//                     borderRadius:
//                     BorderRadius.circular(12),
//                   ),
//                   child: ListTile(
//                     leading: ClipRRect(
//                       borderRadius:
//                       BorderRadius.circular(8),
//                       child: Image.asset(
//                         item["image"]!,
//                         width: 50,
//                         height: 50,
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                     title: Text(
//                       item["name"]!,
//                       style: const TextStyle(
//                           fontWeight: FontWeight.bold),
//                     ),
//                     subtitle: Text(item["price"]!),
//                     trailing: const Icon(
//                       Icons.arrow_forward_ios,
//                       size: 16,
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:tastytrack/buttomNavigationBarScreen/home_scereen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  // ✅ Static Data (added rating + tag for premium look)
  final List<Map<String, String>> allItems = [
    {
      "name": "Hyderabadi Biryani",
      "image": "assets/images/img_5.png",
      "price": "₹249",
      "rating": "4.6",
      "tag": "Best Seller",
    },
    {
      "name": "Cheese Pizza",
      "image": "assets/images/img_2.png",
      "price": "₹199",
      "rating": "4.4",
      "tag": "Cheesy",
    },
    {
      "name": "Chicken Burger",
      "image": "assets/images/img_3.png",
      "price": "₹149",
      "rating": "4.3",
      "tag": "Popular",
    },
    {
      "name": "Paneer Roll",
      "image": "assets/images/img_7.png",
      "price": "₹129",
      "rating": "4.2",
      "tag": "Snack",
    },
    {
      "name": "Biryani",
      "image": "assets/images/img_7.png",
      "price": "₹200",
      "rating": "4.5",
      "tag": "Top Rated",
    },
    {
      "name": "Chawal Sabji",
      "image": "assets/images/img_7.png",
      "price": "₹145",
      "rating": "4.1",
      "tag": "Home Style",
    },
  ];

  List<Map<String, String>> filteredItems = [];

  @override
  void initState() {
    super.initState();
    filteredItems = allItems;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _filterSearch(String query) {
    final q = query.trim().toLowerCase();

    setState(() {
      if (q.isEmpty) {
        filteredItems = allItems;
      } else {
        filteredItems = allItems
            .where((item) => item["name"]!.toLowerCase().contains(q))
            .toList();
      }
    });
  }

  void _clearSearch() {
    _searchController.clear();
    _filterSearch("");
    _focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: Column(
        children: [
          /// ✅ Premium Gradient Header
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
                    // IconButton(
                    //   onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),)),
                    //   icon: const Icon(Icons.arrow_back, color: Colors.white),
                    // ),

                    const Expanded(
                      child: Text(
                        "Search Food",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48), // balance for back button
                  ],
                ),
                const SizedBox(height: 10),

                /// ✅ Premium Search Bar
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
                          controller: _searchController,
                          focusNode: _focusNode,
                          onChanged: _filterSearch,
                          textInputAction: TextInputAction.search,
                          decoration: const InputDecoration(
                            hintText: "Search dishes, foods...",
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      if (_searchController.text.isNotEmpty)
                        GestureDetector(
                          onTap: _clearSearch,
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
                      const SizedBox(width: 8),
                      Container(
                        height: 38,
                        width: 38,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.mic_none,
                            color: Colors.white, size: 20),
                      )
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
                  "${filteredItems.length} results",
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
                      Icon(Icons.sort, size: 16, color: Colors.black54),
                      SizedBox(width: 6),
                      Text(
                        "Sort",
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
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
            child: filteredItems.isEmpty
                ? _emptyState()
                : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                return _premiumFoodCard(item);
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
              child: const Icon(Icons.search_off, size: 30),
            ),
            const SizedBox(height: 12),
            const Text(
              "No food found 😔",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 6),
            const Text(
              "Try searching with different keywords.",
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 44,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: EdgeInsets.zero,
                ),
                onPressed: _clearSearch,
                child: Ink(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(14)),
                  ),
                  child: const Center(
                    child: Text(
                      "Clear Search",
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _premiumFoodCard(Map<String, String> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
        boxShadow: const [
          BoxShadow(
            blurRadius: 16,
            offset: Offset(0, 10),
            color: Color(0x14000000),
          )
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          // ✅ open detail / add to cart screen later
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  item["image"]!,
                  width: 74,
                  height: 74,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item["name"]!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        _chip(item["tag"] ?? "Popular"),
                        const SizedBox(width: 8),
                        _ratingChip(item["rating"] ?? "4.5"),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item["price"]!,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFFFF3D54),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),

              /// ✅ Premium Add button
              Container(
                height: 40,
                width: 44,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.add, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2F7),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w800,
          color: Colors.black54,
        ),
      ),
    );
  }

  Widget _ratingChip(String rating) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.06),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: [
          const Icon(Icons.star, size: 14, color: Colors.amber),
          const SizedBox(width: 4),
          Text(
            rating,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
