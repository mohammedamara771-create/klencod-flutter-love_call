import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LoveCallApp());
}

class LoveCallApp extends StatelessWidget {
  const LoveCallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LOVE CALL',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF100817),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF4F91),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool connected = false;
  bool muted = false;
  bool speaker = false;
  bool calling = false;

  String status = 'بانتظار الاتصال';

  void startCall() {
    setState(() {
      calling = true;
      status = 'جارٍ الاتصال...';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('سيتم ربط المكالمات في المرحلة القادمة ❤️'),
      ),
    );
  }

  void endCall() {
    setState(() {
      calling = false;
      connected = false;
      status = 'بانتظار الاتصال';
      muted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF32143F),
              Color(0xFF160C20),
              Color(0xFF09060D),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 35),

              const Text(
                'LOVE CALL',
                style: TextStyle(
                  fontSize: 31,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 5,
                  color: Color(0xFFFF6FA8),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'JUST YOU & ME',
                style: TextStyle(
                  color: Colors.white54,
                  letterSpacing: 3,
                ),
              ),

              const Spacer(),

              Container(
                height: 170,
                width: 170,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF3A1C48),
                  border: Border.all(
                    color: const Color(0xFFFF5B9A),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.withOpacity(0.3),
                      blurRadius: 40,
                      spreadRadius: 8,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.favorite,
                  color: Color(0xFFFF5B9A),
                  size: 85,
                ),
              ),

              const SizedBox(height: 35),

              const Text(
                'شخصك المفضل ❤️',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                status,
                style: const TextStyle(
                  color: Colors.white60,
                  fontSize: 15,
                ),
              ),

              const Spacer(),

              if (!calling)
                GestureDetector(
                  onTap: startCall,
                  child: Container(
                    width: 85,
                    height: 85,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF4F91),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.pink.withOpacity(0.4),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.call,
                      size: 38,
                      color: Colors.white,
                    ),
                  ),
                )
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          muted = !muted;
                        });
                      },
                      icon: Icon(
                        muted ? Icons.mic_off : Icons.mic,
                        size: 30,
                      ),
                    ),

                    const SizedBox(width: 30),

                    GestureDetector(
                      onTap: endCall,
                      child: Container(
                        width: 75,
                        height: 75,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.call_end,
                          size: 35,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(width: 30),

                    IconButton(
                      onPressed: () {
                        setState(() {
                          speaker = !speaker;
                        });
                      },
                      icon: Icon(
                        speaker
                            ? Icons.volume_up
                            : Icons.volume_down,
                        size: 30,
                      ),
                    ),
                  ],
                ),

              const SizedBox(height: 20),

              const Text(
                'PRIVATE CONNECTION',
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.white30,
                  letterSpacing: 3,
                ),
              ),

              const SizedBox(height: 35),
            ],
          ),
        ),
      ),
    );
  }
}