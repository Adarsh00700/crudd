import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage(), debugShowCheckedModeBanner: false);
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController controller = TextEditingController();

  List<String> names = [];

  // ADD DATA
  void addData() {
    String name = controller.text.trim();

    if (name.isEmpty) {
      return;
    }

    // DUPLICATE CHECK
    if (names.contains(name)) {
      showDialog(
        context: context,
        builder: (context) {
          return Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: Text(
                "",
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
            ),
          );
        },
      );

      Future.delayed(Duration(seconds: 4), () {
        Navigator.pop(context);
      });

      return;
    }

    setState(() {
      names.add(name);
    });

    controller.clear();
  }

  // DELETE
  void deleteData(int index) {
    setState(() {
      names.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Simple CRUD")),

      body: Padding(
        padding: EdgeInsets.all(15),

        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Enter Name",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            ElevatedButton(onPressed: addData, child: Text("Add")),

            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: names.length,

                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(names[index]),

                      trailing: IconButton(
                        onPressed: () {
                          deleteData(index);
                        },
                        icon: Icon(Icons.delete),
                      ),
                    ),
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
