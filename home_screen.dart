import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Data produk NARS dengan gambar dari internet (URL)
    final List<Map<String, String>> products = [
      {
        "name": "Radiant Creamy Concealer",
        "price": "Rp 530.000",
        "image": "https://images.unsplash.com/photo-1599305090598-fe179d501227?w=500&q=80" 
      },
      {
        "name": "Orgasm Blush",
        "price": "Rp 550.000",
        "image": "https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=500&q=80"
      },
      {
        "name": "Light Reflecting Foundation",
        "price": "Rp 850.000",
        "image": "https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?w=500&q=80"
      },
      {
        "name": "Powermatte Lip Pigment",
        "price": "Rp 480.000",
        "image": "https://images.unsplash.com/photo-1585232004423-244e0e6904e3?w=500&q=80"
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "N A R S", 
          style: TextStyle(
            fontWeight: FontWeight.w900, 
            letterSpacing: 5.0,
            fontSize: 22,
          ),
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {}, 
            icon: const Icon(Icons.shopping_bag_outlined)
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "BEST SELLERS",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 2.0,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.60, // Proporsi kartu agar tombol tidak terpotong
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Area Gambar
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          color: Colors.grey[100],
                          child: Image.network(
                            products[index]['image']!,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return const Center(
                                child: CircularProgressIndicator(
                                  color: Colors.black,
                                  strokeWidth: 2,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Area Teks
                      Text(
                        products[index]['name']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700, 
                          fontSize: 13,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        products[index]['price']!,
                        style: const TextStyle(
                          color: Colors.black87, 
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Tombol Add to Cart
                      SizedBox(
                        width: double.infinity,
                        height: 40,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Colors.black, // Tombol hitam solid
                            side: BorderSide.none,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero, // Sudut kotak tajam
                            ),
                          ),
                          onPressed: () {},
                          child: const Text(
                            "ADD TO CART", 
                            style: TextStyle(
                              letterSpacing: 1.0, 
                              fontSize: 12,
                              fontWeight: FontWeight.bold
                            )
                          ),
                        ),
                      )
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}