import 'package:flutter/material.dart';
import 'detail.dart';
import '../models/data.dart';


class HomePage extends StatefulWidget {
  final String username;

  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  TextEditingController searchController = TextEditingController();
  List filteredProducts = MenuModel.menuList;

  void searchProduct(String keyword) {
    setState(() {
      filteredProducts = MenuModel.menuList
          .where((p) => p.name.toLowerCase().contains(keyword.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],

      appBar: AppBar(
        title: Text("Halo, ${widget.username}"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 4,
        shadowColor: Colors.black26,
      ),

      body: Column(
        children: [
          // GRID PRODUK
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(10),
              itemCount: filteredProducts.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                crossAxisSpacing: 16,
                mainAxisSpacing: 8,
                // childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            DetailPage(model: MenuModel.menuList[index]),
                      ),
                    );
                  },

                  child: Card(
                    color: Colors.white,
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // IMAGE
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.vertical(
                              // top: Radius.circular(12),
                            ),
                            child: Image.network(
                              MenuModel.menuList[index].image,
                              // width: double.infinity,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                MenuModel.menuList[index].name,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.indigo,
                                ),
                              ),

                              SizedBox(height: 1),

                              Row(
                                children: [
                                  Icon(
                                    Icons.favorite,
                                    color: Colors.red,
                                    size: 16,
                                  ),
                                  SizedBox(width: 1),
                                  Text("${MenuModel.menuList[index].totalLike}"),
                                ],
                              ),
                              Text(
                                MenuModel.menuList[index].desc,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// //Expanded(
//   child: ListView.builder(
//     itemCount: filteredProducts.length,
//     itemBuilder: (context, index) {

//       final product = filteredProducts[index];

//       return Card(
//         margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         elevation: 3,
//         child: ListTile(

//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => DetailPage(
//                   productIndex: products.indexOf(product),
//                 ),
//               ),
//             );
//           },

//           leading: Image.network(
//             product.image,
//             width: 60,
//             fit: BoxFit.contain,
//           ),

//           title: Text(
//             product.name,
//             style: TextStyle(
//               color: Colors.indigo,
//               fontWeight: FontWeight.bold,
//             ),
//           ),

//           subtitle: Row(
//             children: [
//               Icon(Icons.favorite, color: Colors.red, size: 16),
//               SizedBox(width: 5),
//               Text("${product.likes}"),
//             ],
//           ),

//           trailing: Icon(Icons.arrow_forward_ios),

//         ),
//       );
//     },
//   ),
// )
//
//