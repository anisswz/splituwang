import 'package:flutter_test/flutter_test.dart';
import 'package:tip_splitter/logic/split_calculator.dart';
import 'package:tip_splitter/models/person.dart';

void main() {
  List<Person> twoPeople() => [
    Person(id: 1, name: 'Akimm', amount: 30),
    Person(id: 2, name: 'Ahmad', amount: 20),
  ];

  test('tax is shared in proportion to what each person had', () {
    final r = SplitCalculator.calculate(
      people: twoPeople(),
      taxPercent: 20,
      tipPercent: 0,
      roundUp: false,
    );

    expect(r.subtotal, closeTo(50, 0.001));
    expect(r.tax, closeTo(10, 0.001));
    expect(r.total, closeTo(60, 0.001));
    expect(r.shares[0].total, closeTo(36, 0.001));
    expect(r.shares[1].total, closeTo(24, 0.001));
  });

  test('tip is added on top of tax', () {
    final r = SplitCalculator.calculate(
      people: twoPeople(),
      taxPercent: 20,
      tipPercent: 10,
      roundUp: false,
    );

    expect(r.tip, closeTo(5, 0.001));
    expect(r.total, closeTo(65, 0.001));
  });

  test('round up rounds each share up to a whole dollar', () {
    final r = SplitCalculator.calculate(
      people: [Person(id: 1, name: 'A', amount: 10.10)],
      taxPercent: 0,
      tipPercent: 0,
      roundUp: true,
    );

    expect(r.shares[0].total, 11);
    expect(r.total, 11);
  });

  test('no people gives all zeros', () {
    final r = SplitCalculator.calculate(
      people: [],
      taxPercent: 20,
      tipPercent: 10,
      roundUp: false,
    );

    expect(r.shares, isEmpty);
    expect(r.total, 0);
  });
}