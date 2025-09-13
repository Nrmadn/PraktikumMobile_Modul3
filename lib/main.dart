import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Alignment',
//       home: Scaffold(
//         appBar: AppBar(
//           title: const Text("Alignment"),
//         ),
//         body: const Center(
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             crossAxisAlignment: CrossAxisAlignment.baseline,
//             textBaseline: TextBaseline.alphabetic,
//             children: [
//               Text(
//                 'Suhu:',
//                 style: TextStyle(fontSize: 30),
//               ),
//               Text(
//                 '25\u00B0C',
//                 style: TextStyle(fontSize: 75),
//               ),
//               Icon(
//                 Icons.sunny,
//                 color: Colors.amber,
//                 size: 45,
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class KotakBiruJempol extends StatelessWidget {
//   const KotakBiruJempol({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 100,
//       height: 100,
//       decoration: BoxDecoration(
//         color: Colors.blue,
//         border: Border.all(color: Colors.black, width: 2),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: const Icon(
//         Icons.thumb_up,
//         color: Colors.white,
//         size: 40,
//       ),
//     );
//   }
// }

// class KotakBiruJempolKecil extends StatelessWidget {
//   const KotakBiruJempolKecil({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 75,
//       height: 75,
//       decoration: BoxDecoration(
//         color: Colors.blue,
//         border: Border.all(color: Colors.black, width: 2),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: const Icon(
//         Icons.thumb_up,
//         color: Colors.white,
//         size: 40,
//       ),
//     );
//   }
// }

//TUGAS

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather UI',
      home: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              const Text(
                "Malang",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "25°",
                style: TextStyle(
                  fontSize: 100,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  WeatherItem(
                    day: "Minggu",
                    icon: Icons.sunny,
                    temp: "20°C",
                  ),
                  WeatherItem(
                    day: "Senin",
                    icon: Icons.cloudy_snowing,
                    temp: "23°C",
                  ),
                  WeatherItem(
                    day: "Selasa",
                    icon: Icons.cloud,
                    temp: "22°C",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WeatherItem extends StatelessWidget {
  final String day;
  final IconData icon;
  final String temp;

  const WeatherItem({
    super.key,
    required this.day,
    required this.icon,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          day,
          style: const TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 8),
        Icon(
          icon,
          size: 40,
        ),
        const SizedBox(height: 8),
        Text(
          temp,
          style: const TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}
