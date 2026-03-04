import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DiscoverScreen(),
    );
  }
}

class DiscoverScreen extends StatelessWidget {
  final List<String> images = [
    "https://images.unsplash.com/photo-1507525428034-b723cf961d3e",
    "https://images.unsplash.com/photo-1492724441997-5dc865305da7",
    "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee",
    "https://images.unsplash.com/photo-1506744038136-46273834b3fb",
    "https://images.unsplash.com/photo-1501785888041-af3ef285b470",
    "https://images.unsplash.com/photo-1772289935663-80aa987be656",
    "https://images.unsplash.com/photo-1500534623283-312aade485b7",
    "https://images.unsplash.com/photo-1470770841072-f978cf4d019e",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          "Discover",
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// WHAT’S NEW TODAY
              Text(
                "WHAT'S NEW TODAY",
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),

              SizedBox(height: 10),

              /// Featured Image
              ClipRRect(
                borderRadius: BorderRadius.circular(0),
                child: Image.network(
                  "https://images.unsplash.com/photo-1738673861396-b6bf01c12707",
                  height: 387,
                  width: 350,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(height: 10),

              /// Author Row
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                      'https://drive.google.com/uc?export=view&id=1lox5T7K0KpfLbLDz21ordsHhLijPg3ja'),
                  ),
                  SizedBox (width:10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("MD Akram",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("2 hours ago",
                          style:
                          TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  )
                ],
              ),

              SizedBox(height: 30),

              /// BROWSE ALL
              Text(
                "BROWSE ALL",
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),

              SizedBox(height: 15),

              /// Masonry Grid
              MasonryGridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: images.length,
                itemBuilder: (context, index) {
                  List<double> heights = [
                    220, // 01
                    310, // 02
                    310, // 03
                    310, // 04
                    220, // 05
                    220, // 06
                    310, // 07
                    220, // 08
                  ];

                  return Container(
                    height: heights[index],
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 6,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(0),
                      child: Image.network(
                        images[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 20),

              /// SEE MORE Button
              Center(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.black),
                    padding:
                    EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  ),
                  child: Text(
                    "SEE MORE",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),

              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}