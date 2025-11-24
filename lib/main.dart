import "package:flutter/material.dart";

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  List<Images> imagePaths1 = [];

  void getImagePaths() {
    imagePaths1 = Images.getImagePath();
  }

  @override
  void initState() {
    super.initState();
    getImagePaths();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFF17191a),
        appBar: AppBar(
          backgroundColor: Color(0xFF17191a),
          title: const Text("Instagram", style: TextStyle(color: Colors.white)),
          centerTitle: true,
          leading: const Icon(Icons.add, size: 30, color: Colors.white),
          actions: [
            IconButton(
              icon: Icon(Icons.favorite_border, color: Colors.white, size: 30),
              onPressed: () {},
            ),
          ],
        ),
        body: ListView(
          children: [
            story(),
            Container(
              width: 500,
              height: 1500,
              decoration: BoxDecoration(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  SizedBox story() {
    return SizedBox(
      height: 130,
      width: 300,
      child: ListView.builder(
        itemCount: imagePaths1.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Column(
              children: [
                Container(
                  height: 80,
                  width: 80,
                  margin: EdgeInsets.symmetric(horizontal: 6),

                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          image: DecorationImage(
                            image: AssetImage(imagePaths1[index].imagePath),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 1,
                        right: 1,
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black,
                          ),
                          child: Container(
                            margin: EdgeInsets.all(3),
                            height: 20,
                            width: 20,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.add,
                              color: Colors.black,
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 11),
                Text(
                  imagePaths1[index].name,
                  style: TextStyle(color: Colors.white),
                ),
              ],
            );
          }
          return Column(
            children: [
              Container(
                height: 90,
                width: 90,
                margin: EdgeInsets.symmetric(horizontal: 6),

                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment(-1.2, -1.0), // tilt more
                    end: Alignment(1.2, 1.0),
                    colors: [Colors.yellow, Colors.pink, Colors.red],
                  ),
                ),
                child: Container(
                  margin: EdgeInsets.all(3.25),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                  child: Container(
                    margin: EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      image: DecorationImage(
                        image: AssetImage(imagePaths1[index].imagePath),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 5),
              Text(
                imagePaths1[index].name,
                style: TextStyle(color: Colors.white),
              ),
            ],
          );
        },
      ),
    );
  }
}

class Images {
  String imagePath;
  String name;
  Images({required this.imagePath, required this.name});

  static List<Images> getImagePath() {
    List<Images> imagePaths = [];

    imagePaths.add(
      Images(
        imagePath:
            'assets/360_F_776785985_zmJjeAxwx2sthzJyFX7wtjR5B9oldqEU.webp',
        name: "Your story",
      ),
    );
    imagePaths.add(
      Images(imagePath: ('assets/the-strangers-2008-1.webp'), name: "name1"),
    );
    imagePaths.add(
      Images(
        imagePath: ('assets/young-woman-listening-to-young-men-outdoors.webp'),
        name: "name2",
      ),
    );
    imagePaths.add(
      Images(
        imagePath:
            ('assets/Touching-Strangers-photographer-brings-strangers-together-with-adorable-hugs-626640afbe53f__700.webp'),
        name: "name3",
      ),
    );
    return imagePaths;
  }}
}
