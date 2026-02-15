import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const BodyTempApp());
}

class BodyTempApp extends StatelessWidget {
  const BodyTempApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '体温記録',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      home: const TempHomePage(),
    );
  }
}

class TempHomePage extends StatefulWidget {
  const TempHomePage({super.key});

  @override
  State<TempHomePage> createState() => _TempHomePageState();
}

class _TempHomePageState extends State<TempHomePage> {
  String _inputTemp = ""; // 入力中の数字を保持
  final List<Map<String, String>> _records = [];

  // 数字ボタンが押された時の処理
  void _onKeyPress(String value) {
    setState(() {
      // ドットは1回しか打てないようにする
      if (value == "." && _inputTemp.contains(".")) return;
      // 文字数制限（例：36.54 など4〜5文字まで）
      if (_inputTemp.length < 5) {
        _inputTemp += value;
      }
    });
  }

  // 1文字消す（クリア）
  void _onClear() {
    setState(() {
      _inputTemp = "";
    });
  }

  // 記録を追加する関数
  void _addRecord() {
    if (_inputTemp.isEmpty) return;

    setState(() {
      String formattedDate = DateFormat(
        'yyyy/MM/dd HH:mm',
      ).format(DateTime.now());
      _records.insert(0, {'time': formattedDate, 'temp': '$_inputTemp℃'});
      _inputTemp = ""; // 入力リセット
    });
  }

  // 記録を削除する関数
  void _deleteRecord(int index) {
    setState(() {
      _records.removeAt(index);
    });
  }

  // 数字ボタンのウィジェットを作る補助関数
  Widget _buildNumButton(String text) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: OutlinedButton(
          onPressed: () => _onKeyPress(text),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 20),
            side: const BorderSide(color: Colors.orange),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('体温記録ノート'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          const SizedBox(height: 15),
          const Text('体温をタップして入力', style: TextStyle(fontSize: 14)),

          // 表示エリア
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              _inputTemp.isEmpty ? "0.0" : _inputTemp,
              style: const TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
          ),

          // 数字ボタン（テンキー風）
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                Row(
                  children: [
                    _buildNumButton("7"),
                    _buildNumButton("8"),
                    _buildNumButton("9"),
                  ],
                ),
                Row(
                  children: [
                    _buildNumButton("4"),
                    _buildNumButton("5"),
                    _buildNumButton("6"),
                  ],
                ),
                Row(
                  children: [
                    _buildNumButton("1"),
                    _buildNumButton("2"),
                    _buildNumButton("3"),
                  ],
                ),
                Row(
                  children: [
                    _buildNumButton("0"),
                    _buildNumButton("."),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: TextButton(
                          onPressed: _onClear,
                          child: const Text(
                            "クリア",
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: _addRecord,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
            ),
            child: const Text('この体温を記録する', style: TextStyle(fontSize: 18)),
          ),

          const Divider(height: 30),

          // 履歴表示エリア
          Expanded(
            child: ListView.builder(
              itemCount: _records.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.thermostat, color: Colors.orange),
                  title: Text(
                    _records[index]['temp']!,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(_records[index]['time']!),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.grey),
                    onPressed: () => _deleteRecord(index),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
