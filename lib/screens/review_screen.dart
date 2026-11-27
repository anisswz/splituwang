import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../logic/split_calculator.dart';
import '../theme/app_colors.dart';
import '../widgets/everyone_share_card.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({
    super.key,
    required this.result,
    required this.taxPercent,
    required this.tipPercent,
  });

  final SplitResult result;
  final double taxPercent;
  final double tipPercent;

  static String _money(double v) => '\$${v.toStringAsFixed(2)}';
  static String _pct(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();

  String _summary() {
    final b = StringBuffer('Tip Splitter - Friday dinner\n\n');
    for (final s in result.shares) {
      final name =
      s.person.name.trim().isEmpty ? 'Unnamed' : s.person.name.trim();
      b.writeln('$name: ${_money(s.total)}');
    }
    b.writeln();
    b.writeln('Subtotal: ${_money(result.subtotal)}');
    b.writeln('Tax (${_pct(taxPercent)}%): ${_money(result.tax)}');
    if (tipPercent > 0) {
      b.writeln('Tip (${_pct(tipPercent)}%): ${_money(result.tip)}');
    }
    b.write('Total: ${_money(result.total)}');
    return b.toString();
  }

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: _summary()));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Summary copied')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final int count = result.shares.length;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Review split',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.green,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Total bill',
                    style: TextStyle(color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 4),
                Text(_money(result.total),
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(
                  '$count people · tax ${_pct(taxPercent)}% · tip ${_pct(tipPercent)}%',
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          EveryoneShareCard(
            result: result,
            taxPercent: taxPercent,
            tipPercent: tipPercent,
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          color: Colors.white,
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _copy(context),
                  icon: const Icon(Icons.copy_outlined),
                  label: const Text('Copy summary'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: () =>
                      Navigator.of(context).popUntil((r) => r.isFirst),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}