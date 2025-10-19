import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../models/task_model.dart';
import '../widgets/matrix_quadrant.dart';

class MatrixPage extends StatelessWidget {
  const MatrixPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Eisenhower Matrix'),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.count(
          crossAxisCount: 2, 
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          children: [
            MatrixQuadrant(
              title: 'Penting - Mendesak',
              quadrant: Quadrant.PentingMendesak,
              tasks: provider.q1_PentingMendesak,
              color: theme.colorScheme.error,
            ),
            MatrixQuadrant(
              title: 'Penting - Tak Mendesak',
              quadrant: Quadrant.PentingTdkMendesak,
              tasks: provider.q2_PentingTdkMendesak,
              color: theme.colorScheme.primary,
            ),
            MatrixQuadrant(
              title: 'Tak Penting - Mendesak',
              quadrant: Quadrant.TdkPentingMendesak,
              tasks: provider.q3_TdkPentingMendesak,
              color: Colors.orange,
            ),
            MatrixQuadrant(
              title: 'Tak Penting - Tak Mendesak',
              quadrant: Quadrant.TdkPentingTdkMendesak,
              tasks: provider.q4_TdkPentingTdkMendesak,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}