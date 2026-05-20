import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  bool isLoading = true;

  bool showResults = false;

  @override
  void initState() {
    super.initState();
    loadPage();
  }

  Future<void> loadPage() async {

    await Future.delayed(
      const Duration(seconds: 3),
    );

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: isLoading

          ? const Center(
              child: CircularProgressIndicator(),
            )

          : SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  
                  Container(
                    alignment: Alignment.center,

                    width: double.infinity,

                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF9C4),
                      border: Border.all(
                        color: Colors.amber,
                      ),
                    ),

                    child: const Text(
                      "Elc's Store",

                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),

                  
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),

                    child: TextField(

                      onSubmitted: (value) {

                        setState(() {
                          showResults = true;
                        });
                      },

                      decoration: InputDecoration(

                        hintText: "Search item",

                        hintStyle: const TextStyle(
                          color: Colors.grey,
                          fontStyle: FontStyle.italic,
                        ),

                        prefixIcon:
                            const Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),

                
                  if (showResults) ...[
                    const Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text(
                        "Results found : 13",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    const Expanded(
                      child: Center(
                        child: LaptopCard(),
                      ),
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}

class LaptopCard extends StatefulWidget {
  const LaptopCard({super.key});

  @override
  State<LaptopCard> createState() =>
      _LaptopCardState();
}

class _LaptopCardState extends State<LaptopCard> {
  bool added = false;

  @override
  Widget build(BuildContext context) {

    return Container(

      height:
          MediaQuery.of(context).size.height * 0.75,

      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF9C4),
        borderRadius:
            BorderRadius.circular(20),
        border: Border.all(
          color: Colors.amber,
        ),
      ),

      child: Row(
        crossAxisAlignment:CrossAxisAlignment.start ,
        children: [

          Expanded(
            flex: 1,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                const SizedBox(height: 20),

                Container(
                  height: 150,
                  margin:EdgeInsets.zero,
                  decoration: BoxDecoration(
                    borderRadius:
                    BorderRadius.circular(12),
                    image: const DecorationImage(
                      image: NetworkImage(
                        "https://images.unsplash.com/photo-1517336714731-489689fd1ca8",
                      ),

                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height:40),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: const [

                    Text(
                      "Review",

                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.star,
                        color: Colors.black),
                    Icon(Icons.star,
                        color: Colors.black),
                    Icon(Icons.star,
                        color: Colors.black),
                    Icon(Icons.star,
                        color: Colors.black),
                    Icon(Icons.star_border,
                        color: Colors.black),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          
          Expanded(
            flex: 1,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                const Text(
                  "Laptop",

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  "Price: \$1200",

                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "8GB RAM\n256GB Storage\nIntel Core i7-1360P\nDisplay: 15.6 inch\nBattery Life: 8 hours",

                  style: TextStyle(
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  height: 45,

                  child: ElevatedButton.icon(

                    style:
                        ElevatedButton.styleFrom(

                      backgroundColor:
                          added
                              ? Colors.green
                              : Colors.orange,
                    ),

                    onPressed: () {

                      setState(() {
                        added = !added;
                      });

                      ScaffoldMessenger.of(context)
                          .showSnackBar(

                        SnackBar(
                          content: Text(

                            added
                                ? "Added to cart!"
                                : "Removed from cart!",
                          ),
                        ),
                      );
                    },

                    icon: Icon(

                      added
                          ? Icons.check
                          : Icons.shopping_cart,
                    ),

                    label: Text(

                      added
                          ? "Added to cart"
                          : "Add to cart",
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Press the button to add the product to your cart!",

                  style: TextStyle(
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}