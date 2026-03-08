import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Global Fog/Noise Background
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: Image.asset(
                'assets/images/fog.png',
                repeat: ImageRepeat.repeat,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SafeArea(
            child: ValueListenableBuilder(
          valueListenable: Hive.box('messages').listenable(),
          builder: (context, Box box, _) {
            final messages = box.values.toList();
            
            if (messages.isEmpty) {
              return Center(
                child: Text(
                  "burada asla gönderilmeyen sözler yatıyor",
                  style: TextStyle(
                    color: AppTheme.textWhite.withOpacity(0.3),
                    fontSize: 14,
                    letterSpacing: 1.5,
                  ),
                ).animate().fadeIn(duration: 2000.ms),
              );
            }

            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                ),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final message = messages[index];
                  // Simple stone representation
                  return GestureDetector(
                    onTap: () {
                      _showBuriedMessage(context, message);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF2C2C2C),
                        image: const DecorationImage(
                          image: AssetImage('assets/images/stone.png'),
                          fit: BoxFit.cover,
                          opacity: 0.6,
                        ),
                        borderRadius: BorderRadius.circular(4), // Rough stone shape
                        border: Border.all(color: Colors.white.withOpacity(0.05)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.8),
                            offset: const Offset(4, 4),
                            blurRadius: 8,
                          ),
                          BoxShadow(
                            color: Colors.white.withOpacity(0.02),
                            offset: const Offset(-1, -1),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Icon(
                           Icons.crop_square, // Minimalist icon
                           color: AppTheme.stoneGray.withOpacity(0.5),
                           size: 16,
                        ),
                      ),
                    ).animate().fadeIn(duration: 800.ms).scale(begin: const Offset(0.9, 0.9)),
                  );
                },
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/add'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: const Icon(Icons.add, color: AppTheme.stoneGray),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  void _showBuriedMessage(BuildContext context, dynamic message) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: AppTheme.background.withOpacity(0.9),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(2),
          side: BorderSide(color: AppTheme.stoneGray.withOpacity(0.3)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                message.toString(),
                style: const TextStyle(
                  color: AppTheme.textWhite,
                  fontStyle: FontStyle.italic,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("kapat", style: TextStyle(color: AppTheme.stoneGray)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
