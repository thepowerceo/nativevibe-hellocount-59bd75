import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hello_count/providers/counter_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ARCHITECTURE: Accessing CounterProvider using context.watch for reactive updates
    final counterProvider = context.watch<CounterProvider>();
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('HelloCount'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'You have pushed the button this many times:',
              style: textTheme.titleMedium,
            ),
            Text(
              '${counterProvider.count}',
              style: textTheme.headlineLarge?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // USER_DECISION: Material Design UI with modern FilledButton
                FilledButton.icon(
                  onPressed: () => counterProvider.decrement(),
                  icon: const Icon(Icons.remove),
                  label: const Text('Decrement'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    textStyle: textTheme.labelLarge,
                  ),
                ),
                const SizedBox(width: 16),
                // USER_DECISION: Material Design UI with modern FilledButton
                FilledButton.icon(
                  onPressed: () => counterProvider.increment(),
                  icon: const Icon(Icons.add),
                  label: const Text('Increment'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    textStyle: textTheme.labelLarge,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}