import 'package:flutter/material.dart';

void main() => runApp(const TasbeehApp());

class TasbeehApp extends StatelessWidget {
  const TasbeehApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'تسبيحي',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087F70),
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
      ),
      home: const TasbeehPage(),
    );
  }
}

class TasbeehPage extends StatefulWidget {
  const TasbeehPage({super.key});

  @override
  State<TasbeehPage> createState() => _TasbeehPageState();
}

class _TasbeehPageState extends State<TasbeehPage> {
  int count = 0;
  int phraseIndex = 0;

  static const phrases = [
    'الحمد لله',
    'سبحان الله',
    'الله أكبر',
    'لا إله إلا الله',
    'أستغفر الله',
  ];

  void increment() {
    setState(() {
      count++;
      phraseIndex = (phraseIndex + 1) % phrases.length;
    });
  }

  void reset() {
    setState(() {
      count = 0;
      phraseIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF087F70);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F8F6),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF4F8F6),
          centerTitle: true,
          title: const Text(
            'تسبيحي',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23),
          ),
        ),
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.mosque_rounded, size: 54, color: green),
                  const SizedBox(height: 18),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3F1EC),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: green.withValues(alpha: 0.25)),
                    ),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 450),
                      transitionBuilder: (child, animation) =>
                          SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 0.8),
                          end: Offset.zero,
                        ).animate(animation),
                        child: FadeTransition(opacity: animation, child: child),
                      ),
                      child: Text(
                        phrases[phraseIndex],
                        key: ValueKey(phraseIndex),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF164B43),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'اضغط على الدائرة للتسبيح',
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                  const SizedBox(height: 34),
                  GestureDetector(
                    onTap: increment,
                    child: Container(
                      width: 230,
                      height: 230,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        border: Border.all(color: green, width: 7),
                        boxShadow: [
                          BoxShadow(
                            color: green.withValues(alpha: 0.13),
                            blurRadius: 22,
                            spreadRadius: 3,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'عدد التسبيحات',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 8),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 180),
                            transitionBuilder: (child, animation) =>
                                ScaleTransition(scale: animation, child: child),
                            child: Text(
                              '$count',
                              key: ValueKey(count),
                              style: const TextStyle(
                                fontSize: 62,
                                fontWeight: FontWeight.bold,
                                color: green,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Icon(Icons.touch_app_rounded,
                              color: green, size: 25),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 34),
                  SizedBox(
                    width: 170,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: reset,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('تصفير العداد',
                          style: TextStyle(fontSize: 16)),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: green,
                        side: const BorderSide(color: green),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'اذكر الله واطمئن قلبك',
                    style: TextStyle(
                      color: Color(0xFF66847D),
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
