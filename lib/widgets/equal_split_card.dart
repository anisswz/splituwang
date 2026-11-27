import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';

class EqualSplitCard extends StatefulWidget {
  const EqualSplitCard({
    super.key,
    required this.billAmount,
    required this.peopleCount,
    required this.onBillChanged,
    required this.onCountChanged,
  });

  final double billAmount;
  final int peopleCount;
  final ValueChanged<double> onBillChanged;
  final ValueChanged<int> onCountChanged;

  static const int minPeople = 2;
  static const int maxPeople = 30;

  @override
  State<EqualSplitCard> createState() => _EqualSplitCardState();
}

class _EqualSplitCardState extends State<EqualSplitCard> {
  late final TextEditingController _billCtrl;

  @override
  void initState() {
    super.initState();
    _billCtrl = TextEditingController(
      text: widget.billAmount == 0
          ? ''
          : widget.billAmount.toStringAsFixed(2),
    );
  }

  @override
  void dispose() {
    _billCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final int count = widget.peopleCount;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Bill details',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          const Text('Enter the bill before tax and tip',
              style: TextStyle(fontSize: 12, color: Colors.black54)),
          const Divider(height: 28),
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Bill subtotal',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    SizedBox(height: 2),
                    Text('Food and drinks only',
                        style: TextStyle(fontSize: 12, color: Colors.black54)),
                  ],
                ),
              ),
              SizedBox(
                width: 120,
                child: TextField(
                  controller: _billCtrl,
                  textAlign: TextAlign.end,
                  keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                        RegExp(r'^\d*\.?\d{0,2}')),
                  ],
                  decoration: InputDecoration(
                    isDense: true,
                    prefixText: '\$ ',
                    hintText: '0.00',
                    filled: true,
                    fillColor: AppColors.rowBg,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.cardBorder),
                    ),
                  ),
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                  onChanged: (v) =>
                      widget.onBillChanged(double.tryParse(v) ?? 0),
                ),
              ),
            ],
          ),
          const Divider(height: 28),
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Number of people',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    SizedBox(height: 2),
                    Text('Everyone pays the same',
                        style: TextStyle(fontSize: 12, color: Colors.black54)),
                  ],
                ),
              ),
              _stepButton(
                Icons.remove,
                count > EqualSplitCard.minPeople
                    ? () => widget.onCountChanged(count - 1)
                    : null,
              ),
              SizedBox(
                width: 44,
                child: Text('$count',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              _stepButton(
                Icons.add,
                count < EqualSplitCard.maxPeople
                    ? () => widget.onCountChanged(count + 1)
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stepButton(IconData icon, VoidCallback? onTap) {
    final bool enabled = onTap != null;
    return Material(
      color: enabled ? AppColors.lightGreen : AppColors.track,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(icon,
              size: 18, color: enabled ? AppColors.green : Colors.black26),
        ),
      ),
    );
  }
}