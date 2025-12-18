import 'package:flutter/material.dart';
import 'package:flutter_nhom3/api.dart';
import 'package:flutter_nhom3/model/product.dart';

class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyProduct> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("List Product"),
        backgroundColor: Colors.amber,
      ),
      body: FutureBuilder(
        future: test_api.getAllproduct(),
        builder: (context, snap) {
          // if (snap.connectionState == ConnectionState.done) {
          //   return Center(child: CircularProgressIndicator());
          // }

          // if (!snap.hasData) {
          //   return Center(child: Text("không có dữ liệu"));
          // }

          // return buildGrid(snap.data!);
          if (snap.connectionState == ConnectionState.done) {
            return buildGrid(snap.data!);
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  // Widget myListProduct(List<Product> ls) {
  //   return ListView(
  //     scrollDirection: Axis.vertical,
  //     children: ls.map((p) => myProduct(p)).toList(),
  //   );
  // }

  Widget buildGrid(List<Product> p) {
    //return Text(p.title);
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: p.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        return buildCartProduct(p[index]);
      },
    );
  }

  Widget buildCartProduct(Product p) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 4,
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.1),
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.network(
                p.image,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              p.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              "\$${p.price}",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ),

          SizedBox(height: 8),

          Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "\Tỷ lệ:${p.rating.rate}",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "\Lượt bán:${p.rating.count}",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
