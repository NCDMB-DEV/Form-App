import 'package:flutter/material.dart';

class BoxModel extends StatelessWidget {
  const BoxModel({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    print("Height of device: $height");
    print("Width of device: $width");

    return Scaffold(
      appBar: AppBar(title: const Text('Box Model')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(10), // Space inside the outer container
                    margin: const EdgeInsets.only(bottom: 20, right: 20), // Space outside the outer container
                    decoration: BoxDecoration(
                      color: Colors.red, // Background color of the outer container
                      border: Border.all(color: Colors.black, width: 2), // Border around the outer container
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[300], // Background color of the outer container
                        border: Border.all(color: Colors.black, width: 2), // Border around the outer container
                      ),
                      child: Container(
                        width:  proportionalWidth(width, 200),
                        // height: 200,
                        padding: const EdgeInsets.all(20), // Space inside the box
                        margin: const EdgeInsets.all(20), // Space outside the box
                        decoration: BoxDecoration(
                          color: Colors.blue, // Background color of the box
                          border: Border.all(color: Colors.black, width: 2), // Border around the box
                        ),
                        child: const Center(
                          child: Text(
                            'Box Model Example',
                            style: TextStyle(color: Colors.white, backgroundColor: Colors.black),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      Column(
                        children: [
                          Container(
                            width:  proportionalWidth(width, 300),
                            // height: 100,
                            color: Colors.green,
                            child: const Center(
                              child: Text('Box 2', style: TextStyle(color: Colors.white)),
                            ),
                          ),
                          Container(
                            width: proportionalWidth(width, 300),
                            // height: 100,
                            color: Colors.amber,
                            child: const Center(
                              child: Text('Box 3', style: TextStyle(color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Container(
                            width:  proportionalWidth(width, 300),
                            // height: 100,
                            color: Colors.grey,
                            child: const Center(
                              child: Text('Box 4', style: TextStyle(color: Colors.white)),
                            ),
                          ),
                          Container(
                            width:  proportionalWidth(width, 300),
                            // height: 100,
                            color: Colors.purple,
                            child: const Center(
                              child: Text('Box 5', style: TextStyle(color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Text("Categories"),
            Text("Brands"),
            Text("New Arrivals"),
            Text("Best Sellers"),
          ],
        ),
      ),
    );
  }
}

double proportionalWidth(double width, double value) {
  double newWidth = (value / width )* 100;
  return newWidth;
}


