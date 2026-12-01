import 'dart:math';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const BunnyNumberGame());
}

const Color pink = Color(0xFFFF8FB8);
const Color purple = Color(0xFF8B65C8);
const Color blue = Color(0xFF75CDEB);
const Color cream = Color(0xFFFFF8F1);
const Color darkPurple = Color(0xFF60438F);

class BunnyNumberGame extends StatelessWidget {
  const BunnyNumberGame({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bunny Number Adventure',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(seedColor: purple),
      ),
      home: const HomeScreen(),
    );
  }
}

class CuteButton extends StatelessWidget {
  const CuteButton({
    super.key,
    required this.text,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  final String text;
  final IconData icon;
  final Color color;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, color: Colors.white),
        label: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          disabledBackgroundColor: color.withValues(alpha: 0.45),
          elevation: 5,
          shadowColor: color.withValues(alpha: 0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}

class CartoonBubble extends StatelessWidget {
  const CartoonBubble({
    super.key,
    required this.emoji,
    this.size = 100,
    this.background = Colors.white,
  });

  final String emoji;
  final double size;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 5),
        boxShadow: [
          BoxShadow(
            color: purple.withValues(alpha: 0.16),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Text(
        emoji,
        style: TextStyle(fontSize: size * 0.57),
      ),
    );
  }
}

BoxDecoration pastelBackground() {
  return const BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Color(0xFFFFE3EE),
        Color(0xFFECE3FF),
        Color(0xFFDDF5FF),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  );
}

// HOME SCREEN
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: pastelBackground(),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Text(
                    '⭐  ✨  🌈  ✨  ⭐',
                    style: TextStyle(fontSize: 25),
                  ),
                  const SizedBox(height: 20),

                  const CartoonBubble(
                    emoji: '🐰',
                    size: 190,
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'BUNNY NUMBER\nADVENTURE!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      height: 1.15,
                      fontWeight: FontWeight.w900,
                      color: darkPurple,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'A fun game for little champions! 💖',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: darkPurple,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 28),

                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CartoonBubble(emoji: '🐻', size: 68),
                      SizedBox(width: 12),
                      CartoonBubble(emoji: '🐼', size: 68),
                      SizedBox(width: 12),
                      CartoonBubble(emoji: '🐸', size: 68),
                    ],
                  ),

                  const SizedBox(height: 30),

                  CuteButton(
                    text: "LET'S PLAY!",
                    icon: Icons.play_arrow_rounded,
                    color: pink,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => const GameScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 18),

                  const Text(
                    '🌸 Guess the secret number from 1 to 100! 🌸',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: darkPurple,
                      fontWeight: FontWeight.w600,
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

// GAME SCREEN
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final TextEditingController controller = TextEditingController();
  final Random random = Random();
  final List<String> history = [];

  int secretNumber = 0;
  int attempts = 0;
  int score = 0;
  int bestScore = 0;
  bool gameWon = false;

  String message = 'Can you find my secret number? 🐰';

  @override
  void initState() {
    super.initState();
    _startNewRound();
  }

  void _startNewRound() {
    secretNumber = random.nextInt(100) + 1;
  }

  void checkGuess() {
    final int? guess = int.tryParse(controller.text.trim());

    if (guess == null || guess < 1 || guess > 100) {
      setState(() {
        message = 'Please enter a number from 1 to 100! 💗';
      });
      return;
    }

    if (gameWon) return;

    setState(() {
      attempts++;

      if (guess < secretNumber) {
        message = 'Too low! Try a BIGGER number. ⬆️';
      } else if (guess > secretNumber) {
        message = 'Too high! Try a SMALLER number. ⬇️';
      } else {
        gameWon = true;
        score = max(10, 100 - ((attempts - 1) * 10));

        if (score > bestScore) {
          bestScore = score;
        }

        message = 'HOORAY! YOU FOUND IT! 🎉🏆';

        history.insert(
          0,
          'Won in $attempts attempt(s) • Score: $score • Number: $secretNumber',
        );
      }

      controller.clear();
    });
  }

  void showHint() {
    if (gameWon) return;

    setState(() {
      message = secretNumber.isEven
          ? 'Hint: The secret number is EVEN! 💡'
          : 'Hint: The secret number is ODD! 💡';
    });
  }

  void restartGame() {
    setState(() {
      _startNewRound();
      attempts = 0;
      score = 0;
      gameWon = false;
      message = 'A new number is ready. You can do it! 🐰';
      controller.clear();
    });
  }

  Widget scoreCard(
    String title,
    String value,
    Color color,
    IconData icon,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 13,
          horizontal: 5,
        ),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(19),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.15),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 25),
            const SizedBox(height: 5),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: pastelBackground(),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 22),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: darkPurple,
                        size: 28,
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        "BUNNY'S GAME 🐰",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: darkPurple,
                          fontSize: 21,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),

                const SizedBox(height: 8),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: purple.withValues(alpha: 0.14),
                        blurRadius: 13,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      CartoonBubble(
                        emoji: gameWon ? '🐰🎉' : '🐰',
                        size: 105,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Can You Guess My Number?',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: darkPurple,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'Choose a number between 1 and 100!',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                Row(
                  children: [
                    scoreCard(
                      'Attempts',
                      '$attempts',
                      pink,
                      Icons.touch_app,
                    ),
                    scoreCard(
                      'Best Score',
                      '$bestScore',
                      purple,
                      Icons.star,
                    ),
                    scoreCard(
                      'Score',
                      '$score',
                      Colors.orange,
                      Icons.emoji_events,
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: purple.withValues(alpha: 0.12),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text(
                        '🔢  YOUR GUESS',
                        style: TextStyle(
                          color: darkPurple,
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                      ),

                      const SizedBox(height: 13),

                      TextField(
                        controller: controller,
                        enabled: !gameWon,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: darkPurple,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Enter a number',
                          filled: true,
                          fillColor: const Color(0xFFF5F0FF),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(17),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onSubmitted: (_) => checkGuess(),
                      ),

                      const SizedBox(height: 14),

                      CuteButton(
                        text: 'SUBMIT GUESS',
                        icon: Icons.check_circle_rounded,
                        color: purple,
                        onPressed: gameWon ? null : checkGuess,
                      ),

                      const SizedBox(height: 11),

                      CuteButton(
                        text: 'GET A HINT',
                        icon: Icons.lightbulb_rounded,
                        color: blue,
                        onPressed: gameWon ? null : showHint,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: darkPurple,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                if (gameWon) ...[
                  CuteButton(
                    text: 'PLAY AGAIN',
                    icon: Icons.refresh_rounded,
                    color: Colors.green,
                    onPressed: restartGame,
                  ),
                  const SizedBox(height: 12),
                ],

                CuteButton(
                  text: 'GAME HISTORY',
                  icon: Icons.history_rounded,
                  color: pink,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => HistoryScreen(history: history),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 15),

                const Text(
                  '🌸 Keep playing, little star! 🌸',
                  style: TextStyle(
                    color: darkPurple,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// HISTORY SCREEN
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({
    super.key,
    required this.history,
  });

  final List<String> history;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: pastelBackground(),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: darkPurple,
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        '🏆 GAME HISTORY',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: darkPurple,
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              Expanded(
                child: history.isEmpty
                    ? const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CartoonBubble(
                              emoji: '🐻',
                              size: 120,
                            ),
                            SizedBox(height: 18),
                            Text(
                              'No Games Played Yet!',
                              style: TextStyle(
                                color: darkPurple,
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'Play a game to see your results! 💕',
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: history.length,
                        itemBuilder: (context, index) {
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: purple.withValues(alpha: 0.12),
                                  blurRadius: 9,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                const Text(
                                  '🏅',
                                  style: TextStyle(fontSize: 30),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    history[index],
                                    style: const TextStyle(
                                      color: darkPurple,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}