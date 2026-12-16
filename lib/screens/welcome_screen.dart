import 'package:flutter/material.dart';
import 'register_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool isKirundi = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          TextButton.icon(
            onPressed: () => setState(() => isKirundi = !isKirundi),
            icon: const Icon(Icons.language, color: Color(0xFFC62828)),
            label: Text(
              isKirundi ? 'Français' : 'Kirundi',
              style: const TextStyle(color: Color(0xFFC62828), fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEBEE),
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFC62828), width: 2),
                    ),
                    child: const Text(
                      'O−',
                      style: TextStyle(
                        fontSize: 44,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFFC62828),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "SANG' CONNECT BURUNDI",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isKirundi
                        ? '« Gufyonda rimwe, umutangamaraso umwe, ubuzima bukize. »'
                        : '« Un clic, un donneur, une vie à sauver. »',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 15, fontStyle: FontStyle.italic, color: Color(0xFFC62828)),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    isKirundi
                        ? 'Murakaza neza mu runani rw’abitanga bafise umurwi w’amaraso O Rhésus négatif (O−) mu Burundi.'
                        : 'Bienvenue dans le réseau national de solidarité des donneurs volontaires de groupe O Rhésus négatif (O−).',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 15, color: Colors.black54, height: 1.4),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC62828),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => RegisterScreen(isKirundi: isKirundi)),
                      );
                    },
                    child: Text(
                      isKirundi ? 'Ndiyandikisha nk’umutangamaraso' : 'Je m’inscris comme donneur',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFC62828),
                      side: const BorderSide(color: Color(0xFFC62828)),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {},
                    child: Text(
                      isKirundi ? 'Naramaze kwiyandikisha' : 'Je suis déjà inscrit',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      isKirundi ? 'Gusobanukirwa ugutanga amaraso' : 'Comprendre le don de sang O−',
                      style: const TextStyle(color: Colors.black54, decoration: TextDecoration.underline),
                    ),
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
