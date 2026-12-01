
import 'dart:math';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Number Guessing Game',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2EEFF),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.casino,
                  size: 100, color: Colors.deepPurple),
              const SizedBox(height: 25),
              const Text(
                'Number Guessing Game',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 12),
              const Text('Test Your Luck!',
                  style: TextStyle(fontSize: 18)),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const GameScreen(),
                      ),
                    );
                  },
                  child: const Text('Play Game'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final controller = TextEditingController();
  final random = Random();

  int randomNumber = 0;
  int attempts = 0;
  int score = 0;
  int bestScore = 0;
  int maxNumber = 100;

  String message = 'Guess a number!';
  bool gameWon = false;

  final List<String> history = [];

  @override
  void initState() {
    super.initState();
    restartGame();
  }

  void checkGuess() {
    int? guess = int.tryParse(controller.text);

    if (guess == null || guess < 1 || guess > maxNumber) {
      setState(() {
        message = 'Enter a number between 1 and $maxNumber';
      });
      return;
    }

    if (gameWon) return;

    setState(() {
      attempts++;

      if (guess < randomNumber) {
        message = 'Too Low! Try Higher';
      } else if (guess > randomNumber) {
        message = 'Too High! Try Lower';
      } else {
        message = 'Congratulations! You Won!';
        gameWon = true;

        score = (100 - (attempts - 1) * 10).clamp(10, 100);

        if (score > bestScore) {
          bestScore = score;
        }

        history.add(
          'Won in $attempts attempts | Score: $score | Number: $randomNumber',
        );
      }

      controller.clear();
    });
  }

  void showHint() {
    setState(() {
      message = randomNumber % 2 == 0
          ? 'Hint: The number is EVEN'
          : 'Hint: The number is ODD';
    });
  }

  void restartGame() {
    setState(() {
      randomNumber = random.nextInt(maxNumber) + 1;
      attempts = 0;
      score = 0;
      message = 'Guess a number between 1 and $maxNumber';
      gameWon = false;
      controller.clear();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2EEFF),
      appBar: AppBar(
        title: const Text('Guess The Number'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lightbulb,
                size: 75, color: Colors.deepPurple),

            const Text(
              'Enter Your Guess',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: [
                          const Text('Attempts'),
                          Text('$attempts',
                              style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: [
                          const Text('Best Score'),
                          Text('$bestScore',
                              style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              enabled: !gameWon,
              decoration: InputDecoration(
                hintText: 'Enter number (1-$maxNumber)',
                border: const OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: gameWon ? null : checkGuess,
                child: const Text('Submit Guess'),
              ),
            ),

            const SizedBox(height: 10),

            OutlinedButton.icon(
              onPressed: gameWon ? null : showHint,
              icon: const Icon(Icons.lightbulb_outline),
              label: const Text('Get Hint'),
            ),

            const SizedBox(height: 15),

            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 15),

            if (gameWon)
              ElevatedButton.icon(
                onPressed: restartGame,
                icon: const Icon(Icons.refresh),
                label: const Text('Play Again'),
              ),

            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HistoryScreen(history: history),
                  ),
                );
              },
              child: const Text('View Game History'),
            ),
          ],
        ),
      ),
    );
  }
}

class HistoryScreen extends StatelessWidget {
  final List<String> history;

  const HistoryScreen({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2EEFF),
      appBar: AppBar(
        title: const Text('Game History'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: history.isEmpty
          ? const Center(
              child: Text('No Game History Yet!',
                  style: TextStyle(fontSize: 20)),
            )
          : ListView.builder(
              itemCount: history.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: const Icon(
                      Icons.emoji_events,
                      color: Colors.deepPurple,
                    ),
                    title: Text(history[index]),
                  ),
                );
              },
            ),
    );
  }
}
