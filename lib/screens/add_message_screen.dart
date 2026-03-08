import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class AddMessageScreen extends StatefulWidget {
  const AddMessageScreen({super.key});

  @override
  State<AddMessageScreen> createState() => _AddMessageScreenState();
}

class _AddMessageScreenState extends State<AddMessageScreen> {
  final TextEditingController _controller = TextEditingController();

  void _buryMessage() {
    if (_controller.text.isEmpty) return;

    final box = Hive.box('messages');
    box.add(_controller.text);

    // Show confirmation and pop
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const ConfirmationScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: TextField(
                  controller: _controller,
                  maxLines: null,
                  autofocus: true,
                  style: const TextStyle(fontSize: 18, color: AppTheme.textWhite),
                  cursorColor: AppTheme.stoneGray,
                  decoration: const InputDecoration(
                    hintText: "gönderilmeyecek sözleri yaz...",
                    hintStyle: TextStyle(color: Color(0xFF424242)),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            TextButton(
              onPressed: _buryMessage,
              child: const Text(
                "mesajı göm",
                style: TextStyle(
                  color: AppTheme.textWhite,
                  letterSpacing: 2.0,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
               onPressed: () => Navigator.pop(context),
               child: Text(
                 "gönderme, kalsın",
                 style: TextStyle(
                   color: AppTheme.stoneGray.withOpacity(0.5),
                   fontSize: 12,
                 ),
               ),
            ),
          ],
        ),
      ),
    );
  }
}

class ConfirmationScreen extends StatefulWidget {
  const ConfirmationScreen({super.key});

  @override
  State<ConfirmationScreen> createState() => _ConfirmationScreenState();
}

class _ConfirmationScreenState extends State<ConfirmationScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Center(
        child: const Text(
          "mesaj gömüldü",
          style: TextStyle(
            color: AppTheme.stoneGray,
            letterSpacing: 2.0,
          ),
        ).animate().fadeIn(duration: 1000.ms).fadeOut(delay: 2000.ms, duration: 1000.ms),
      ),
    );
  }
}
