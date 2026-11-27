import 'package:flutter/material.dart';
import '../logic/split_calculator.dart';
import '../theme/app_colors.dart';

class EveryoneShareCard extends StatefulWidget {
  const EveryoneShareCard({
    super.key,
    required this.result,
    required this.taxPercent,
    required this.tipPercent,
  });

  final SplitResult result;
  final double taxPercent;
  final double tipPercent;

  @override
  State<EveryoneShareCard> createState() => _EveryoneShareCardState();
}

class _EveryoneShareCardState extends State<EveryoneShareCard> {
  bool _expanded = true;

  static String _money(double v) => '\$${v.toStringAsFixed(2)}';
  static String _pct(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          _header(),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: _expanded
                ? _content()
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return InkWell(
      onTap: () => setState(() => _expanded = !_expanded),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.lightGreen,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.group_outlined, color: AppColors.green),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Everyone’s share',
                      style:
                      TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  SizedBox(height: 2),
                  Text('Tax and tip included',
                      style: TextStyle(fontSize: 12, color: Colors.black54)),
                ],
              ),
            ),
            AnimatedRotation(
              turns: _expanded ? 0.5 : 0,
              duration: const Duration(milliseconds: 250),
              child: const Icon(Icons.keyboard_arrow_down),
            ),
          ],
        ),
      ),
    );
  }

  Widget _content() {
    final r = widget.result;
    final double rounding = r.total - (r.subtotal + r.tax + r.tip);

    return Column(
      children: [
        const Divider(height: 1, color: AppColors.cardBorder),
        for (final s in r.shares) _shareRow(s),
        Container(
          width: double.infinity,
          color: const Color(0xFFEFF4EC),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _summaryRow('Subtotal', _money(r.subtotal)),
              const SizedBox(height: 8),
              _summaryRow('Tax (${_pct(widget.taxPercent)}%)', _money(r.tax)),
              if (widget.tipPercent > 0) ...[
                const SizedBox(height: 8),
                _summaryRow('Tip (${_pct(widget.tipPercent)}%)', _money(r.tip)),
              ],
              if (rounding.abs() > 0.005) ...[
                const SizedBox(height: 8),
                _summaryRow('Rounding', _money(rounding)),
              ],
              const Divider(height: 24, color: AppColors.cardBorder),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total bill',
                      style:
                      TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  Text(_money(r.total),
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _shareRow(PersonShare s) {
    final String name = s.person.name.trim();
    final String initial = name.isEmpty ? '?' : name[0].toUpperCase();
    final detail =
    StringBuffer('${_money(s.subtotal)} + ${_money(s.tax)} tax');
    if (widget.tipPercent > 0) detail.write(' + ${_money(s.tip)} tip');

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.lightGreen,
            child: Text(initial,
                style: const TextStyle(
                    color: AppColors.green, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name.isEmpty ? 'Unnamed' : name,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(detail.toString(),
                    style: const TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ),
          Text(_money(s.total),
              style:
              const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 13, color: Colors.black54)),
        Text(value,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      ],
    );
  }
}