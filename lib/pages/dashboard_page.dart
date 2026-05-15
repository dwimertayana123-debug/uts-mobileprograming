import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  final String email;

  const DashboardPage({
    super.key,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.dashboard,
              size: 100,
              color: Colors.green,
            ),

            const SizedBox(height: 20),

            const Text(
              "Selamat Datang",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              email,
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: const [
                    Text(
                      "Data Dashboard",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    ListTile(
                      leading: Icon(Icons.person),
                      title: Text("Total User"),
                      trailing: Text("100"),
                    ),

                    ListTile(
                      leading: Icon(Icons.shopping_cart),
                      title: Text("Total Transaksi"),
                      trailing: Text("250"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}