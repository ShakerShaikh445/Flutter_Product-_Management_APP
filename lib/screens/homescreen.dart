import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text("Administrator"),
              accountEmail: Text("admin@gmail.com"),
              currentAccountPicture: CircleAvatar(
                child: Icon(Icons.person, size: 40),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dashboard),
              title: const Text("Dashboard"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.inventory),
              title: const Text("Products"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.category),
              title: const Text("Categories"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text("Users"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: const Text("Orders"),
              onTap: () {},
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout"),
              onTap: () {},
            ),
          ],
        ),
      ),

      appBar: AppBar(title: const Text("Admin Dashboard"), centerTitle: true),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: dashboardCard(
                    "Products",
                    "120",
                    Icons.inventory_2,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: dashboardCard(
                    "Users",
                    "35",
                    Icons.people,
                    Colors.green,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: dashboardCard(
                    "Orders",
                    "240",
                    Icons.shopping_cart,
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: dashboardCard(
                    "Revenue",
                    "₹75,000",
                    Icons.currency_rupee,
                    Colors.purple,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Recent Activity",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.inventory)),
                title: const Text("New Product Added"),
                subtitle: const Text("Apple iPhone 16"),
                trailing: const Text("2 min ago"),
              ),
            ),

            Card(
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.shopping_cart)),
                title: const Text("Order Received"),
                subtitle: const Text("Order #1025"),
                trailing: const Text("10 min ago"),
              ),
            ),

            Card(
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.people)),
                title: const Text("New User Registered"),
                subtitle: const Text("John Smith"),
                trailing: const Text("20 min ago"),
              ),
            ),

            Card(
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.attach_money)),
                title: const Text("Payment Received"),
                subtitle: const Text("₹2,500"),
                trailing: const Text("1 hour ago"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboardCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        height: 150,
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color.withOpacity(0.15),
              child: Icon(icon, color: color, size: 30),
            ),
            Text(
              value,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            Text(title, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
