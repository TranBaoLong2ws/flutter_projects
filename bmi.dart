import 'package:flutter/material.dart';

class tinhBmi extends StatefulWidget {
  const tinhBmi({super.key});

  @override
  State<tinhBmi> createState() => _tinhBmiState();
}

String tinhLoaiBMI(double bmi) {
  if (bmi < 18.5)
    return "Gầy";
  else if (bmi < 24.9)
    return "Bình thường";
  else if (bmi < 29.9)
    return "Thừa cân";
  else
    return "Béo phì";
}

class _tinhBmiState extends State<tinhBmi> {
  final TextEditingController chieucao = TextEditingController();
  final TextEditingController cannang = TextEditingController();

  double? result;

  void resultBmi() {
    double h = double.tryParse(chieucao.text.replaceAll(",", ".")) ?? 0;
    double w = double.tryParse(cannang.text.replaceAll(",", ".")) ?? 0;

    if (h > 0 && w > 0) {
      setState(() {
        result = w / (h * h);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tính chỉ số BMI"),
        centerTitle: true,
        backgroundColor: Colors.greenAccent,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: chieucao,
              decoration: InputDecoration(
                labelText: "Chiều cào (m)",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 12),

            TextField(
              controller: cannang,
              decoration: InputDecoration(
                labelText: "Cân nặng (kg)",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 12),

            ElevatedButton(onPressed: resultBmi, child: Text("Result!")),

            SizedBox(height: 20),

            if (result != null)
              Text(
                "BMI của bạn: ${result!.toStringAsFixed(2)}\n"
                "Tình trạng: ${tinhLoaiBMI(result!)}",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),
    );
  }
}
