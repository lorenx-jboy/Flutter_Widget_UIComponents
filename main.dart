import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

void main() => runApp(ChartApp());

class ChartApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Customized Chart in Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: _MyHomePage(),
    );
  }
}

class _MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<_MyHomePage> {
  List<_Infections> data = [
    _Infections('Jan', 35000, 28000),
    _Infections('Feb', 28000, 22000),
    _Infections('Mar', 34000, 31000),
    _Infections('Apr', 32000, 27000),
    _Infections('May', 40000, 35000),
    _Infections('Jun', 60000, 45000),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo, const Color.fromARGB(255, 255, 68, 68)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          'Covid-19 Cases Overview',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: SfCartesianChart(
              primaryXAxis: CategoryAxis(),
              title: ChartTitle(
                text: 'Monthly Infections (2025)',
                textStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
              legend: Legend(isVisible: true, position: LegendPosition.bottom),
              tooltipBehavior: TooltipBehavior(enable: true),
              series: <CartesianSeries<_Infections, String>>[
                LineSeries<_Infections, String>(
                  name: "Confirmed",
                  color: Colors.red,
                  markerSettings: MarkerSettings(isVisible: true),
                  dataSource: data,
                  xValueMapper: (_Infections victims, _) => victims.month,
                  yValueMapper: (_Infections victims, _) => victims.confirmed,
                  dataLabelSettings: DataLabelSettings(isVisible: true),
                ),
                LineSeries<_Infections, String>(
                  name: "Recovered",
                  color: Colors.green,
                  markerSettings: MarkerSettings(isVisible: true),
                  dataSource: data,
                  xValueMapper: (_Infections victims, _) => victims.month,
                  yValueMapper: (_Infections victims, _) => victims.recovered,
                  dataLabelSettings: DataLabelSettings(isVisible: true),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        onPressed: () {
          setState(() {
            // Just simulating new data by adding random increments
            data = data
                .map(
                  (d) => _Infections(
                    d.month,
                    d.confirmed + 1000,
                    d.recovered + 800,
                  ),
                )
                .toList();
          });
        },
        child: Icon(Icons.refresh, color: Colors.white),
      ),
    );
  }
}

class _Infections {
  _Infections(this.month, this.confirmed, this.recovered);

  final String month;
  final double confirmed;
  final double recovered;
}
