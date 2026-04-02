import 'package:flutter/material.dart';

void main() {
  runApp(CarApp());
}

class CarApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> records = [];
  TextEditingController controller = TextEditingController();

  void addRecord() {
    if (controller.text.isEmpty) return;

    setState(() {
      records.add(controller.text);
      controller.clear();
    });
  }

  void deleteRecord(int index) {
    setState(() {
      records.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("صيانة السيارة"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: "اكتب الصيانة (مثال: تغيير زيت عند 10000 كم)",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: addRecord,
              child: Text("إضافة"),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: records.isEmpty
                  ? Center(child: Text("لا توجد بيانات"))
                  : ListView.builder(
                      itemCount: records.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            title: Text(records[index]),
                            trailing: IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () => deleteRecord(index),
                            ),
                          ),
                        );
                      },
                    ),
            )
          ],
        ),
      ),
    );
  }
}
