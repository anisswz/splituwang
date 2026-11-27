import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/person.dart';
import '../theme/app_colors.dart';

class PersonRow extends StatefulWidget {
  const PersonRow({
    super.key,
    required this.person,
    required this.onChanged,
    this.onRemove,
  });

  final Person person;
  final VoidCallback onChanged;
  final VoidCallback? onRemove;

  @override
  State<PersonRow> createState() => _PersonRowState();
}

class _PersonRowState extends State<PersonRow> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _amountCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.person.name);
    _amountCtrl =
        TextEditingController(text: widget.person.amount.toStringAsFixed(2));
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String name = widget.person.name.trim();
    final String initial = name.isEmpty ? '?' : name[0].toUpperCase();

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
      decoration: BoxDecoration(
        color: AppColors.rowBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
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
                TextField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 15),
                  onChanged: (value) {
                    widget.person.name = value;
                    setState(() {});
                    widget.onChanged();
                  },
                ),
                const SizedBox(height: 2),
                const Text('Food & drinks',
                    style: TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ),
          const Text('\$',
              style: TextStyle(
                  color: AppColors.green, fontWeight: FontWeight.w600)),
          const SizedBox(width: 6),
          SizedBox(
            width: 72,
            child: TextField(
              controller: _amountCtrl,
              textAlign: TextAlign.end,
              keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
              ],
              decoration: const InputDecoration(
                isDense: true,
                hintText: '0.00',
              ),
              style:
              const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              onChanged: (value) {
                widget.person.amount = double.tryParse(value) ?? 0;
                widget.onChanged();
              },
            ),
          ),
          IconButton(
            onPressed: widget.onRemove,
            icon: const Icon(Icons.delete_outline),
            color: Colors.black38,
          ),
        ],
      ),
    );
  }
}