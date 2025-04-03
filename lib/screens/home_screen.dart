import 'package:flutter/material.dart';
import '../models/rbw.dart';
import '../services/firestore_service.dart';
import '../services/wifi_service.dart';
import '../widgets/rbw_grid_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Rbw> rbws = [];
  final FirestoreService firestoreService = FirestoreService();
  final WifiService wifiService = WifiService();
  String storedRouterName = "YourStoredRouter"; // Replace with stored router name

  @override
  void initState() {
    super.initState();
    _loadRbws();
  }

  Future<void> _loadRbws() async {
    bool isConnected = await wifiService.checkWifiConnection(storedRouterName);
    if (!isConnected) {
      rbws = await firestoreService.getRbws();
      setState(() {});
    } else {
      // Simulate scanning via wifi and then fetching rbws
      rbws = await firestoreService.getRbws();
      setState(() {});
    }
  }

  void _addRbw() async {
    // Simulate scanning for a wifi network and adding an RBW.
    String newId = DateTime.now().millisecondsSinceEpoch.toString();
    Rbw newRbw = Rbw(id: newId, name: 'New RBW');
    await firestoreService.addRbw(newRbw);
    setState(() {
      rbws.add(newRbw);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Waletani'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: rbws.isEmpty
            ? Center(child: CircularProgressIndicator())
            : GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1,
          ),
          itemCount: rbws.length,
          itemBuilder: (context, index) {
            return RbwGridItem(
              rbw: rbws[index],
              onTap: () {
                Navigator.pushNamed(context, '/rbwDetail', arguments: {
                  'rbw': rbws[index],
                });
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addRbw,
        child: Icon(Icons.add),
      ),
    );
  }
}
