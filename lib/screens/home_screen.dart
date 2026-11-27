import 'package:flutter/material.dart';
import '../logic/split_calculator.dart';
import '../models/person.dart';
import '../models/split_mode.dart';
import '../widgets/bottom_total_bar.dart';
import '../widgets/equal_split_card.dart';
import '../widgets/everyone_share_card.dart';
import '../widgets/mode_toggle.dart';
import '../widgets/split_header.dart';
import '../widgets/tax_tip_card.dart';
import '../widgets/who_had_what_card.dart';
import 'review_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.initialMode = SplitMode.byAmount});

  final SplitMode initialMode;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late SplitMode _mode;

  static List<Person> _defaultPeople() => [
    Person(id: 1, name: 'Akimm', amount: 30),
    Person(id: 2, name: 'Ahmad', amount: 20),
  ];

  // By amount mode
  final List<Person> _people = _defaultPeople();
  int _nextId = 3;

  // Split equally mode
  double _billAmount = 50;
  int _peopleCount = 2;

  // Shared by both modes
  double _taxPercent = 20;
  double _tipPercent = 0;
  bool _roundUp = false;

  // Changing this forces the cards to rebuild with fresh text fields
  int _resetCount = 0;

  @override
  void initState() {
    super.initState();
    _mode = widget.initialMode;
  }

  List<Person> get _equalPeople {
    final double each = _billAmount / _peopleCount;
    return List.generate(
      _peopleCount,
          (i) => Person(id: i + 1, name: 'Person ${i + 1}', amount: each),
    );
  }

  List<Person> get _activePeople =>
      _mode == SplitMode.byAmount ? _people : _equalPeople;

  SplitResult get _result => SplitCalculator.calculate(
    people: _activePeople,
    taxPercent: _taxPercent,
    tipPercent: _tipPercent,
    roundUp: _roundUp,
  );

  void _addPerson() {
    setState(() {
      _people.add(Person(id: _nextId, name: 'Person $_nextId'));
      _nextId++;
    });
  }

  void _removePerson(Person person) {
    setState(() => _people.remove(person));
  }

  void _resetAll() {
    setState(() {
      _people
        ..clear()
        ..addAll(_defaultPeople());
      _nextId = 3;
      _billAmount = 50;
      _peopleCount = 2;
      _taxPercent = 20;
      _tipPercent = 0;
      _roundUp = false;
      _resetCount++;
    });
  }

  Future<void> _confirmReset() async {
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset split?'),
        content: const Text(
            'This clears all amounts, tax and tip and starts again.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (ok == true && mounted) _resetAll();
  }

  void _openReview(SplitResult result) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ReviewScreen(
          result: result,
          taxPercent: _taxPercent,
          tipPercent: _tipPercent,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final result = _result;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: const BackButton(),
        title: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('New split',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            Text('Friday dinner',
                style: TextStyle(fontSize: 12, color: Colors.black54)),
          ],
        ),
        actions: [
          TextButton(onPressed: _confirmReset, child: const Text('Reset')),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SplitHeader(),
          const SizedBox(height: 20),
          ModeToggle(
            mode: _mode,
            onChanged: (mode) => setState(() => _mode = mode),
          ),
          const SizedBox(height: 16),
          _mode == SplitMode.byAmount
              ? WhoHadWhatCard(
            key: ValueKey('who-$_resetCount'),
            people: _people,
            onAdd: _addPerson,
            onRemove: _removePerson,
            onChanged: () => setState(() {}),
          )
              : EqualSplitCard(
            key: ValueKey('equal-$_resetCount'),
            billAmount: _billAmount,
            peopleCount: _peopleCount,
            onBillChanged: (v) => setState(() => _billAmount = v),
            onCountChanged: (v) => setState(() => _peopleCount = v),
          ),
          const SizedBox(height: 16),
          TaxTipCard(
            key: ValueKey('tax-$_resetCount'),
            taxPercent: _taxPercent,
            tipPercent: _tipPercent,
            tipAmount: result.tip,
            roundUp: _roundUp,
            onTaxChanged: (v) => setState(() => _taxPercent = v),
            onTipChanged: (v) => setState(() => _tipPercent = v),
            onRoundUpChanged: (v) => setState(() => _roundUp = v),
          ),
          const SizedBox(height: 16),
          EveryoneShareCard(
            result: result,
            taxPercent: _taxPercent,
            tipPercent: _tipPercent,
          ),
        ],
      ),
      bottomNavigationBar: BottomTotalBar(
        total: result.total,
        onReview: () => _openReview(result),
      ),
    );
  }
}