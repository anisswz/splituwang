import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';

class TaxTipCard extends StatefulWidget {
  const TaxTipCard({
    super.key,
    required this.taxPercent,
    required this.tipPercent,
    required this.tipAmount,
    required this.roundUp,
    required this.onTaxChanged,
    required this.onTipChanged,
    required this.onRoundUpChanged,
  });

  final double taxPercent;
  final double tipPercent;
  final double tipAmount;
  final bool roundUp;
  final ValueChanged<double> onTaxChanged;
  final ValueChanged<double> onTipChanged;
  final ValueChanged<bool> onRoundUpChanged;

  @override
  State<TaxTipCard> createState() => _TaxTipCardState();
}

class _TaxTipCardState extends State<TaxTipCard> {
  static const List<double> _presets = [0, 5, 10, 15, 20];

  late final TextEditingController _taxCtrl;
  final TextEditingController _customCtrl = TextEditingController();

  static String _fmt(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();

  @override
  void initState() {
    super.initState();
    _taxCtrl = TextEditingController(text: _fmt(widget.taxPercent));
  }

  @override
  void dispose() {
    _taxCtrl.dispose();
    _customCtrl.dispose();
    super.dispose();
  }

  final _percentFormatter =
  FilteringTextInputFormatter.allow(RegExp(r'^\d{0,3}\.?\d{0,2}'));

  @override
  Widget build(BuildContext context) {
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
          const Text('Tax & tip',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          const Text('Shared proportionally by spend',
              style: TextStyle(fontSize: 12, color: Colors.black54)),
          const Divider(height: 28),
          _taxRow(),
          const Divider(height: 28),
          _tipSection(),
          const Divider(height: 28),
          _roundUpRow(),
        ],
      ),
    );
  }

  Widget _taxRow() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Tax', style: TextStyle(fontWeight: FontWeight.w600)),
              SizedBox(height: 2),
              Text('Applied to subtotal',
                  style: TextStyle(fontSize: 12, color: Colors.black54)),
            ],
          ),
        ),
        SizedBox(
          width: 90,
          child: TextField(
            controller: _taxCtrl,
            textAlign: TextAlign.end,
            keyboardType:
            const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [_percentFormatter],
            decoration: InputDecoration(
              isDense: true,
              suffixText: '%',
              filled: true,
              fillColor: AppColors.rowBg,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.cardBorder),
              ),
            ),
            style: const TextStyle(fontWeight: FontWeight.bold),
            onChanged: (v) => widget.onTaxChanged(double.tryParse(v) ?? 0),
          ),
        ),
      ],
    );
  }

  Widget _tipSection() {
    final bool customActive = _customCtrl.text.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Tip', style: TextStyle(fontWeight: FontWeight.w600)),
            Text(
              '${_fmt(widget.tipPercent)}% · \$${widget.tipAmount.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            for (final p in _presets) ...[
              Expanded(child: _presetChip(p, !customActive)),
              const SizedBox(width: 8),
            ],
            Expanded(child: _customField(customActive)),
          ],
        ),
      ],
    );
  }

  Widget _presetChip(double value, bool allowSelected) {
    final bool selected = allowSelected && widget.tipPercent == value;
    return GestureDetector(
      onTap: () {
        _customCtrl.clear();
        widget.onTipChanged(value);
        setState(() {});
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.green : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: selected ? AppColors.green : AppColors.cardBorder),
        ),
        child: Text(
          '${_fmt(value)}%',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  Widget _customField(bool active) {
    return TextField(
      controller: _customCtrl,
      textAlign: TextAlign.center,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [_percentFormatter],
      decoration: InputDecoration(
        isDense: true,
        hintText: 'Custom',
        hintStyle: const TextStyle(fontSize: 12),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 4, vertical: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
              color: active ? AppColors.green : AppColors.cardBorder,
              width: active ? 2 : 1),
        ),
      ),
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      onChanged: (v) {
        widget.onTipChanged(double.tryParse(v) ?? 0);
        setState(() {});
      },
    );
  }

  Widget _roundUpRow() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Round up each share',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              SizedBox(height: 2),
              Text('Whole dollars are easier to settle',
                  style: TextStyle(fontSize: 12, color: Colors.black54)),
            ],
          ),
        ),
        Switch(
          value: widget.roundUp,
          onChanged: widget.onRoundUpChanged,
          activeTrackColor: AppColors.green,
          thumbColor: WidgetStateProperty.all(Colors.white),
        ),
      ],
    );
  }
}