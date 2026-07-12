import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:weinflu_app/design/colors.dart';
import 'package:weinflu_app/entities/monthly_sales.dart';

class SalesStatisticsChart extends StatelessWidget {
  final List<MonthlySales> data;

  // Mismos colores de tu mock: lavanda para incomes, índigo para spending.
  static const Color incomeColor = Color(0xFFB4BEFA);
  static const Color spendingColor = Color(0xFF4C5FF7);

  const SalesStatisticsChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final double maxTotal = data
        .map((m) => m.incomeTotal + m.spendingTotal)
        .fold(0.0, (max, value) => value > max ? value : max);

    // Un poco de aire arriba de la barra más alta para que no toque el borde.
    final double maxY = maxTotal == 0 ? 10 : maxTotal * 1.2;

    return Card(
      elevation: 0,
      color: WeinFluColors.brandLightColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Sales statistics',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 240,
              child: BarChart(
                BarChartData(
                  maxY: maxY,
                  alignment: BarChartAlignment.spaceAround,
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(
                    drawVerticalLine: false,
                    horizontalInterval: maxY / 4,
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: Colors.grey.shade200,
                      strokeWidth: 1,
                    ),
                  ),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 44,
                        interval: maxY / 4,
                        getTitlesWidget: (value, meta) => Text(
                          '\$${(value / 1000).toStringAsFixed(0)}k',
                          style: TextStyle(
                              fontSize: 11, color: Colors.grey.shade500),
                        ),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index < 0 || index >= data.length) {
                            return const SizedBox.shrink();
                          }
                          final month = data[index].month;
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              DateFormat('MMM').format(month),
                              style: TextStyle(
                                  fontSize: 11, color: Colors.grey.shade500),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  barTouchData: BarTouchData(
                    enabled: true,
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (group) =>
                          WeinFluColors.brandSecondaryColor,
                      tooltipBorderRadius: BorderRadius.circular(12),
                      tooltipPadding: const EdgeInsets.all(12),
                      tooltipMargin: 12,
                      fitInsideHorizontally: true,
                      fitInsideVertically: true,
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        final monthly = data[groupIndex];
                        final currency = NumberFormat.currency(
                          locale: 'es_CO',
                          symbol: '\$',
                          decimalDigits: 2,
                        );
                        return BarTooltipItem(
                          '',
                          const TextStyle(),
                          children: [
                            const TextSpan(
                              text: '● ',
                              style:
                                  TextStyle(color: incomeColor, fontSize: 13),
                            ),
                            const TextSpan(
                              text: 'Incomes   ',
                              style: TextStyle(fontSize: 12),
                            ),
                            TextSpan(
                              text: '${currency.format(monthly.incomeTotal)}\n',
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13),
                            ),
                            const TextSpan(
                              text: '● ',
                              style:
                                  TextStyle(color: spendingColor, fontSize: 13),
                            ),
                            const TextSpan(
                              text: 'Spending  ',
                              style: TextStyle(fontSize: 12),
                            ),
                            TextSpan(
                              text:
                                  '-${currency.format(monthly.spendingTotal)}',
                              style: const TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  barGroups: List.generate(data.length, (index) {
                    final monthly = data[index];
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          // toY es el TOTAL de la barra apilada.
                          toY: monthly.incomeTotal + monthly.spendingTotal,
                          width: 33,
                          borderRadius: BorderRadius.circular(6),
                          rodStackItems: [
                            // Segmento inferior: spending (oscuro), de 0 a spendingTotal.
                            BarChartRodStackItem(
                              0,
                              monthly.spendingTotal,
                              spendingColor,
                            ),
                            // Segmento superior: income (claro), encima del anterior.
                            BarChartRodStackItem(
                              monthly.spendingTotal,
                              monthly.spendingTotal + monthly.incomeTotal,
                              incomeColor,
                            ),
                          ],
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _LegendDot(color: incomeColor, label: 'Incomes'),
                SizedBox(width: 24),
                _LegendDot(color: spendingColor, label: 'Spending'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
      ],
    );
  }
}
