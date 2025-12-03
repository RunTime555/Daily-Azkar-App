import 'package:flutter/material.dart';
import '../services/hadith_service.dart';

class TodayScreen extends StatefulWidget {
  @override
  _TodayScreenState createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  String arabic = "";
  String translation = "";
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadHadith();
  }

  Future<void> loadHadith() async {
    final hadith = await HadithService().fetchHadith();
    setState(() {
      arabic = hadith["arabic"] ?? "";
      translation = hadith["translation"] ?? "";
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Today’s Hadith")),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    arabic,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  Text(
                    translation,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
    );
  }
}
