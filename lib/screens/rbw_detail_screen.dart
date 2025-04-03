import 'package:flutter/material.dart';
import '../models/rbw.dart';
import 'chart_tab.dart';
import 'cameras_tab.dart';

class RbwDetailScreen extends StatefulWidget {
  final Rbw rbw;

  const RbwDetailScreen({Key? key, required this.rbw}) : super(key: key);

  @override
  _RbwDetailScreenState createState() => _RbwDetailScreenState();
}

class _RbwDetailScreenState extends State<RbwDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  Future<void> _loadData() async {
    // Simulate API data loading
    await Future.delayed(Duration(seconds: 1));
    setState(() {
      widget.rbw.totalCount =
          widget.rbw.cameras.fold(0, (sum, cam) => sum + cam.totalCount);
      widget.rbw.inCount =
          widget.rbw.cameras.fold(0, (sum, cam) => sum + cam.inCount);
      widget.rbw.outCount =
          widget.rbw.cameras.fold(0, (sum, cam) => sum + cam.outCount);
    });
  }

  @override
  void initState() {
    super.initState();
    _loadData();
    _tabController = TabController(length: 3, vsync: this);
  }

  void _resetCount() {
    setState(() {
      widget.rbw.totalCount = 0;
      widget.rbw.inCount = 0;
      widget.rbw.outCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.rbw.name),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.home)),
            Tab(icon: Icon(Icons.show_chart)),
            Tab(icon: Icon(Icons.videocam)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Home Tab: Total counts and reset button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text('Total: ${widget.rbw.totalCount}',
                    style: Theme.of(context).textTheme.headlineLarge),
                SizedBox(height: 10),
                Text('In: ${widget.rbw.inCount}   Out: ${widget.rbw.outCount}',
                    style: Theme.of(context).textTheme.bodyLarge),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _resetCount,
                  child: Text('Reset Count'),
                ),
              ],
            ),
          ),
          // Chart Tab
          ChartTab(rbw: widget.rbw, resetCallback: _resetCount),
          // Cameras Tab
          CamerasTab(rbw: widget.rbw),
        ],
      ),
    );
  }
}
