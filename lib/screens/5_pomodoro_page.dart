import 'package:flutter/material.dart';
import 'package:circular_countdown_timer/circular_countdown_timer.dart';

class PomodoroPage extends StatefulWidget {
  const PomodoroPage({super.key});

  @override
  State<PomodoroPage> createState() => _PomodoroPageState();
}

class _PomodoroPageState extends State<PomodoroPage> {
  final CountDownController _controller = CountDownController();
  final int _duration = 25 * 60;
  bool _isPaused = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Timer Pomodoro'),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularCountDownTimer(
              duration: _duration,
              initialDuration: 0,
              controller: _controller,
              width: MediaQuery.of(context).size.width * 0.6,
              height: MediaQuery.of(context).size.width * 0.6,
              ringColor: theme.colorScheme.surface,
              fillColor: theme.colorScheme.primary,
              backgroundColor: theme.scaffoldBackgroundColor,
              strokeWidth: 20.0,
              strokeCap: StrokeCap.round,
              textStyle: TextStyle(
                fontSize: 50.0,
                color: theme.colorScheme.onBackground,
                fontWeight: FontWeight.bold,
              ),
              textFormat: CountdownTextFormat.MM_SS,
              isReverse: true,
              isReverseAnimation: true,
              isTimerTextShown: true,
              autoStart: false,
              onStart: () => setState(() => _isPaused = false),
              onComplete: () {
                setState(() => _isPaused = true);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sesi fokus selesai! Waktunya istirahat.')),
                );
              },
            ),
            const SizedBox(height: 50),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.refresh_rounded),
                  iconSize: 40,
                  color: Colors.grey,
                  onPressed: () {
                    _controller.reset();
                    setState(() => _isPaused = true);
                  },
                ),
                const SizedBox(width: 30),

                IconButton(
                  icon: Icon(
                    _isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                  ),
                  iconSize: 60,
                  color: theme.colorScheme.primary,
                  onPressed: () {
                    if (_isPaused) {
                      _controller.start();
                    } else {
                      _controller.pause();
                    }
                  },
                ),

                const SizedBox(width: 30),
                IconButton(
                  icon: const Icon(Icons.skip_next_rounded),
                  iconSize: 40,
                  color: Colors.grey,
                  onPressed: () {
                    _controller.restart(duration: 1);
                    _controller.start();
                    setState(() => _isPaused = false);
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}