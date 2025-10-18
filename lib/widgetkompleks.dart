import 'package:flutter/material.dart';

class Rafiwidgetkompleks extends StatelessWidget {
  const Rafiwidgetkompleks({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget kompleks'),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // WIDGET LISTVIEW
            const SizedBox(height: 16),
            const Text(
              'ListView ',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Column(
              children: const [
                ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Rafi Fathan Gandari'),
                  subtitle: Text('Mahasiswa asik'),
                  iconColor: Colors.teal,
                ),
                ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Anonim'),
                  subtitle: Text('Mahasiswa keren'),
                  iconColor: Color.fromARGB(255, 76, 238, 0),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // WIDGET CARD
            const Text(
              'Widget Card',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Card(
              color: Colors.teal[50],
              elevation: 4,
              margin: const EdgeInsets.all(8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: const ListTile(
                leading: Icon(
                  Icons.account_circle,
                  size: 40,
                  color: Colors.teal,
                ),
                title: Text('Rafi Fathan Gandari'),
                subtitle: Text('Pemrograman Mobile'),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),

            const SizedBox(height: 10),

            // WIDGET GRIDVIEW
            const Text(
              'GridView ',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: List.generate(4, (index) {
                  final icons = [
                    Icons.phone_android,
                    Icons.laptop,
                    Icons.camera_alt,
                    Icons.watch,
                  ];

                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.teal[100 * (index + 2)],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(icons[index], size: 48, color: Colors.teal[900]),
                          const SizedBox(height: 8),
                          Text(
                            'Item ${index + 1}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
