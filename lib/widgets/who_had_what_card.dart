import 'package:flutter/material.dart';
import '../models/person.dart';
import '../theme/app_colors.dart';
import 'person_row.dart';

class WhoHadWhatCard extends StatelessWidget {
  const WhoHadWhatCard({
    super.key,
    required this.people,
    required this.onAdd,
    required this.onRemove,
    required this.onChanged,
  });

  final List<Person> people;
  final VoidCallback onAdd;
  final void Function(Person person) onRemove;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final int count = people.length;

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
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Who had what?',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(height: 2),
                    Text('Enter each person’s food subtotal',
                        style: TextStyle(fontSize: 12, color: Colors.black54)),
                  ],
                ),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.lightGreen,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$count ${count == 1 ? 'person' : 'people'}',
                  style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.green),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          for (final person in people)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: PersonRow(
                key: ValueKey(person.id),
                person: person,
                onChanged: onChanged,
                onRemove: count > 1 ? () => onRemove(person) : null,
              ),
            ),
          InkWell(
            onTap: onAdd,
            borderRadius: BorderRadius.circular(12),
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: AppColors.lightGreen,
                    child: Icon(Icons.add, size: 18, color: AppColors.green),
                  ),
                  SizedBox(width: 12),
                  Text('Add another person',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}