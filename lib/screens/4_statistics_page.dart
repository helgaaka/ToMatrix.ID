import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../models/task_model.dart';

class StatisticsPage extends StatelessWidget {
  final String userName;
  const StatisticsPage({Key? key, this.userName = ""}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final theme = Theme.of(context);

    final q1Selesai = provider.allTasks.where((t) => t.isDone && t.quadrant == Quadrant.PentingMendesak).length;
    final q2Selesai = provider.allTasks.where((t) => t.isDone && t.quadrant == Quadrant.PentingTdkMendesak).length;
    final q3Selesai = provider.allTasks.where((t) => t.isDone && t.quadrant == Quadrant.TdkPentingMendesak).length;
    final q4Selesai = provider.allTasks.where((t) => t.isDone && t.quadrant == Quadrant.TdkPentingTdkMendesak).length;
    final totalSelesai = q1Selesai + q2Selesai + q3Selesai + q4Selesai;
    
    final double skorProduktivitas = (totalSelesai == 0) 
      ? 0 
      : ((q1Selesai + q2Selesai) / totalSelesai) * 100;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistik Produktivitas'),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Card(
            color: theme.colorScheme.surface,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Text('Skor Produktivitas Anda', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12),
                  Text(
                    '${skorProduktivitas.toStringAsFixed(0)}%',
                    style: theme.textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Persentase tugas penting (Q1 & Q2) yang Anda selesaikan.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          Row(
            children: [
              _buildStatCard(theme, 'Total Selesai', totalSelesai.toString(), theme.colorScheme.secondary),
              const SizedBox(width: 16),
              _buildStatCard(theme, 'Masih Dikerjakan', provider.tasksBelumSelesai.length.toString(), Colors.orange),
            ],
          ),
          const SizedBox(height: 24),

          Text(
            'Rincian Tugas Selesai',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: totalSelesai == 0
                ? const Center(child: Text('Belum ada data tugas selesai.'))
                : PieChart(
                    PieChartData(
                      sections: [
                        PieChartSectionData(value: q1Selesai.toDouble(), title: 'Q1', color: theme.colorScheme.error, radius: 60),
                        PieChartSectionData(value: q2Selesai.toDouble(), title: 'Q2', color: theme.colorScheme.primary, radius: 60),
                        PieChartSectionData(value: q3Selesai.toDouble(), title: 'Q3', color: Colors.orange, radius: 60),
                        PieChartSectionData(value: q4Selesai.toDouble(), title: 'Q4', color: Colors.grey, radius: 60),
                      ],
                      sectionsSpace: 4,
                      centerSpaceRadius: 40,
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(ThemeData theme, String title, String value, Color color) {
    return Expanded(
      child: Card(
        color: theme.colorScheme.surface,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleSmall),
              const SizedBox(height: 8),
              Text(
                value,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}