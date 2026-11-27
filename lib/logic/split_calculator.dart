import '../models/person.dart';

class PersonShare {
  final Person person;
  final double subtotal;
  final double tax;
  final double tip;
  final double total;

  const PersonShare({
    required this.person,
    required this.subtotal,
    required this.tax,
    required this.tip,
    required this.total,
  });
}

class SplitResult {
  final List<PersonShare> shares;
  final double subtotal;
  final double tax;
  final double tip;
  final double total;

  const SplitResult({
    required this.shares,
    required this.subtotal,
    required this.tax,
    required this.tip,
    required this.total,
  });
}

class SplitCalculator {
  static SplitResult calculate({
    required List<Person> people,
    required double taxPercent,
    required double tipPercent,
    required bool roundUp,
  }) {
    final shares = people.map((p) {
      final tax = p.amount * taxPercent / 100;
      final tip = p.amount * tipPercent / 100;
      final raw = p.amount + tax + tip;
      return PersonShare(
        person: p,
        subtotal: p.amount,
        tax: tax,
        tip: tip,
        total: roundUp ? raw.ceilToDouble() : raw,
      );
    }).toList();

    double sum(double Function(PersonShare s) pick) =>
        shares.fold(0.0, (a, s) => a + pick(s));

    return SplitResult(
      shares: shares,
      subtotal: sum((s) => s.subtotal),
      tax: sum((s) => s.tax),
      tip: sum((s) => s.tip),
      total: sum((s) => s.total),
    );
  }
}