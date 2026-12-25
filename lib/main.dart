
import 'package:flutter/material.dart';

void main() {
  runApp(const MiniOwayApp());
}

class MiniOwayApp extends StatelessWidget {
  const MiniOwayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini Oway MGY',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int fare = 1500;
  int waitingRate = 500;
  int waitingMinutes = 0;

  String pickup = '';
  String destination = '';
  String message = 'ခရီးစဉ် မတင်ရသေးပါ';

  final pickupController = TextEditingController();
  final destinationController = TextEditingController();

  @override
  void dispose() {
    pickupController.dispose();
    destinationController.dispose();
    super.dispose();
  }

  int get totalFare =>
      fare + ((waitingMinutes / 15).ceil() * waitingRate);

  void requestTrip() {
    if (pickupController.text.trim().isEmpty ||
        destinationController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('နေရာနှစ်ခုလုံး ဖြည့်ပေးပါ')),
      );
      return;
    }

    setState(() {
      pickup = pickupController.text.trim();
      destination = destinationController.text.trim();
      message = 'ခရီးစဉ်တောင်းဆိုမှု တင်ပြီးပါပြီ';
    });
  }

  void openAdmin() {
    final fareController =
        TextEditingController(text: fare.toString());
    final waitController =
        TextEditingController(text: waitingRate.toString());

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Admin - နှုန်းထားပြင်ဆင်ရန်'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: fareController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'အခြေခံခနှုန်း (ကျပ်)',
              ),
            ),
            TextField(
              controller: waitController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'စောင့်ဆိုင်းခ (ကျပ် / 15 မိနစ်)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('မလုပ်တော့ပါ'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                fare = int.tryParse(fareController.text) ?? fare;
                waitingRate =
                    int.tryParse(waitController.text) ?? waitingRate;
              });
              Navigator.pop(context);
            },
            child: const Text('သိမ်းမည်'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'မီနီအိုးဝေ အငှားဝန်ဆောင်မှု',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: openAdmin,
            icon: const Icon(Icons.settings),
            tooltip: 'Admin',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Icon(
            Icons.electric_rickshaw,
            size: 90,
            color: Colors.orange,
          ),
          const Center(
            child: Text(
              'ကိုချမ်း - Mini Oway MGY',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 25),
          TextField(
            controller: pickupController,
            decoration: const InputDecoration(
              labelText: 'လာယူမည့်နေရာ',
              prefixIcon: Icon(Icons.location_on),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: destinationController,
            decoration: const InputDecoration(
              labelText: 'သွားမည့်နေရာ',
              prefixIcon: Icon(Icons.flag),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 15),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'စောင့်ဆိုင်းချိန်',
                    style: TextStyle(fontSize: 17),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {
                          setState(() {
                            if (waitingMinutes >= 15) {
                              waitingMinutes -= 15;
                            }
                          });
                        },
                        icon: const Icon(Icons.remove_circle),
                      ),
                      Text(
                        '$waitingMinutes မိနစ်',
                        style: const TextStyle(fontSize: 20),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            waitingMinutes += 15;
                          });
                        },
                        icon: const Icon(Icons.add_circle),
                      ),
                    ],
                  ),
                  Text(
                    'ခန့်မှန်းခ - $totalFare ကျပ်',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 52,
            child: ElevatedButton.icon(
              onPressed: requestTrip,
              icon: const Icon(Icons.send),
              label: const Text(
                'အိုးဝေ ခေါ်ယူမည်',
                style: TextStyle(fontSize: 18),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            color: Colors.orange.shade50,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ခရီးစဉ်အခြေအနေ',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(message),
                  if (pickup.isNotEmpty) ...[
                    Text('လာယူမည့်နေရာ - $pickup'),
                    Text('သွားမည့်နေရာ - $destination'),
                    Text('ခန့်မှန်းခ - $totalFare ကျပ်'),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
