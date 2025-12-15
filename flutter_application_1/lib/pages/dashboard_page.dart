import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'vital_add.dart';
import 'package:fl_chart/fl_chart.dart';

class DashboardPage extends StatefulWidget {
  final Map user;
  DashboardPage({required this.user});

  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  List categories = [];
  List chartData = [];

  Future loadCategories() async {
    final url = Uri.parse("http://pemob-uas-production.up.railway.app//vital/categories");
    final res = await http.get(url);
    setState(() => categories = jsonDecode(res.body));
  }

  Future loadChartData(int catId) async {
    final url = Uri.parse("http://pemob-uas-production.up.railway.app//vital/chart/${widget.user['id']}/$catId");
    final res = await http.get(url);
    setState(() => chartData = jsonDecode(res.body));
  }

  @override
  void initState() {
    loadCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hi, ${widget.user['name']}")),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              if (categories.isNotEmpty)
                ChartCard(
                  title: categories[0]['name'],
                  data: chartData,
                ),

              const SizedBox(height: 20),

              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12),
                itemBuilder: (ctx, i) {
                  final c = categories[i];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (cxt) => AddVitalPage(
                                    user: widget.user,
                                    category: c,
                                  )));
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(20)),
                      child: Center(
                          child: Text(c["name"],
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold))),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ChartCard extends StatelessWidget {
  final String title;
  final List data;

  ChartCard({required this.title, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
          SizedBox(height: 15),

          Container(
            height: 200,
            child: LineChart(
              LineChartData(
                titlesData: FlTitlesData(show: false),
                gridData: FlGridData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    isCurved: true,
                    barWidth: 4,
                    color: Colors.blue,
                    dotData: FlDotData(show: true),
                    spots: data.asMap().entries.map((e) {
                      double y = double.tryParse(e.value["value"]) ?? 0;
                      return FlSpot(e.key.toDouble(), y);
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

