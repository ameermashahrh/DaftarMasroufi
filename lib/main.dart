import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ───────────────────────── Language ─────────────────────────

final ValueNotifier<String> appLang = ValueNotifier<String>('ar');

Future<void> setLang(String lang) async {
  appLang.value = lang;
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('lang', lang);
}

/// Arabic text is the key; English translations live here.
const Map<String, String> _en = {
  'مصروفي اليومي': 'My Daily Expenses',
  'مرحباً،': 'Hello,',
  'طعام': 'Food',
  'مواصلات': 'Transport',
  'تسوق': 'Shopping',
  'فواتير': 'Bills',
  'أخرى': 'Other',
  'مصروف جديد': 'New expense',
  'تعديل المصروف': 'Edit expense',
  'الوصف': 'Description',
  'المبلغ': 'Amount',
  'المبلغ (₪)': 'Amount (₪)',
  'التصنيف': 'Category',
  'إلغاء': 'Cancel',
  'إضافة': 'Add',
  'حفظ': 'Save',
  'مجموع اليوم': "Today's total",
  'لا توجد مصروفات اليوم': 'No expenses today',
  'الملخص': 'Summary',
  'الملف الشخصي': 'Profile',
  'الميزانية الشهرية': 'Monthly budget',
  'ميزانية الشهر': 'Monthly budget',
  'حدد ميزانية شهرية': 'Set a monthly budget',
  'إزالة': 'Remove',
  'تجاوزت الميزانية بمقدار': 'Over budget by',
  'المتبقي': 'Remaining',
  'تجاوزت ميزانية هذا الشهر!': "You've exceeded this month's budget!",
  'اقتربت من ميزانية هذا الشهر (80%).':
      "You're close to this month's budget (80%).",
  'آخر 7 أيام': 'Last 7 days',
  'هذا الشهر': 'This month',
  'المجموع': 'Total',
  'لا توجد بيانات في هذه الفترة': 'No data for this period',
  'تتبّع مصروفاتك بسهولة وخطّط لميزانيتك':
      'Track your expenses easily and plan your budget',
  'ابدأ': 'Start',
  'أدخل رمز القفل': 'Enter your PIN',
  'أنشئ رمز قفل من 4 أرقام': 'Create a 4-digit PIN',
  'أعد إدخال الرمز للتأكيد': 'Re-enter the PIN to confirm',
  'الرمز غير صحيح': 'Incorrect PIN',
  'الرمزان غير متطابقين، حاول من جديد': "PINs don't match, try again",
  'نسيت الرمز؟': 'Forgot your PIN?',
  'لا يمكن استرجاع الرمز. إعادة الضبط تحذف الرمز وكل المصروفات والميزانية المحفوظة. هل تريد المتابعة؟': 'The PIN cannot be recovered. Resetting deletes the PIN and all saved expenses and budget. Continue?',
  'حذف وإعادة الضبط': 'Delete and reset',
  'تم حفظ المعلومات': 'Information saved',
  'تغيير رمز القفل': 'Change PIN',
  'الرمز الحالي': 'Current PIN',
  'الرمز الجديد (4 أرقام)': 'New PIN (4 digits)',
  'تأكيد الرمز الجديد': 'Confirm new PIN',
  'الرمز الحالي غير صحيح': 'Current PIN is incorrect',
  'الرمز الجديد يجب أن يكون 4 أرقام': 'New PIN must be 4 digits',
  'الرمزان غير متطابقين': "PINs don't match",
  'تم تغيير رمز القفل': 'PIN changed',
  'الاسم': 'Name',
  'البريد الإلكتروني': 'Email',
  'رقم الهاتف': 'Phone number',
  'حفظ التغييرات': 'Save changes',
  'قفل التطبيق': 'Lock app',
  'اللغة': 'Language',
};

String t(String ar) => appLang.value == 'ar' ? ar : (_en[ar] ?? ar);

const List<String> _weekdaysAr = [
  'الإثنين',
  'الثلاثاء',
  'الأربعاء',
  'الخميس',
  'الجمعة',
  'السبت',
  'الأحد',
];

const List<String> _weekdaysEn = [
  'Mon',
  'Tue',
  'Wed',
  'Thu',
  'Fri',
  'Sat',
  'Sun',
];

String weekdayName(int weekday) =>
    (appLang.value == 'ar' ? _weekdaysAr : _weekdaysEn)[weekday - 1];

/// Rebuilds its child whenever the language changes.
class LangBuilder extends StatelessWidget {
  final WidgetBuilder builder;
  const LangBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLang,
      builder: (context, _, _) => builder(context),
    );
  }
}

class LangToggle extends StatelessWidget {
  final Color? color;
  final bool labeled;
  const LangToggle({super.key, this.color, this.labeled = false});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLang,
      builder: (context, lang, _) {
        final next = lang == 'ar' ? 'en' : 'ar';
        final label = lang == 'ar' ? 'English' : 'العربية';
        if (labeled) {
          return TextButton.icon(
            onPressed: () => setLang(next),
            icon: const Icon(Icons.translate),
            label: Text(label),
            style: TextButton.styleFrom(foregroundColor: color),
          );
        }
        return IconButton(
          icon: const Icon(Icons.translate),
          color: color,
          tooltip: label,
          onPressed: () => setLang(next),
        );
      },
    );
  }
}

// ───────────────────────── Background ─────────────────────────

class AppBackground extends StatelessWidget {
  final Widget child;
  final bool dark;
  const AppBackground({super.key, required this.child, this.dark = false});

  static Widget _bubble(double size, Color color) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );

  @override
  Widget build(BuildContext context) {
    final colors = dark
        ? const [Color(0xFF004D40), Color(0xFF00897B), Color(0xFF4DB6AC)]
        : const [Color(0xFFD7EFEC), Color(0xFFF1FAF9), Color(0xFFFFFFFF)];
    final bubble = dark ? const Color(0x14FFFFFF) : const Color(0x1A00897B);

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: colors,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(top: -70, left: -70, child: _bubble(220, bubble)),
          Positioned(bottom: -90, right: -50, child: _bubble(260, bubble)),
          child,
        ],
      ),
    );
  }
}

// ───────────────────────── App ─────────────────────────

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  appLang.value = prefs.getString('lang') ?? 'ar';
  runApp(const MyApp());
}

const Map<String, IconData> categories = {
  'طعام': Icons.restaurant,
  'مواصلات': Icons.directions_bus,
  'تسوق': Icons.shopping_bag,
  'فواتير': Icons.receipt_long,
  'أخرى': Icons.more_horiz,
};

bool isSameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

bool isToday(DateTime d) => isSameDay(d, DateTime.now());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLang,
      builder: (context, lang, _) => MaterialApp(
        title: t('مصروفي اليومي'),
        theme: ThemeData(
          colorSchemeSeed: const Color.fromARGB(255, 10, 187, 169),
          useMaterial3: true,
        ),
        builder: (context, child) => Directionality(
          textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: child!,
        ),
        home: const WelcomePage(),
      ),
    );
  }
}

class Expense {
  final String title;
  final double amount;
  final String category;
  final DateTime date;
  Expense(this.title, this.amount, this.category, this.date);

  Map<String, dynamic> toJson() => {
    'title': title,
    'amount': amount,
    'category': category,
    'date': date.toIso8601String(),
  };

  factory Expense.fromJson(Map<String, dynamic> j) => Expense(
    j['title'] as String,
    (j['amount'] as num).toDouble(),
    (j['category'] as String?) ?? 'أخرى',
    DateTime.parse(j['date'] as String),
  );
}

// ───────────────────────── Home ─────────────────────────

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Expense> _expenses = [];
  double? _budget;
  String _name = '';

  double get _monthTotal {
    final now = DateTime.now();
    return _expenses
        .where((e) => e.date.year == now.year && e.date.month == now.month)
        .fold<double>(0, (sum, e) => sum + e.amount);
  }

  List<Expense> get _todayExpenses =>
      _expenses.where((e) => isToday(e.date)).toList();

  double get _total =>
      _todayExpenses.fold<double>(0, (sum, e) => sum + e.amount);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('expenses');
    final budget = prefs.getDouble('budget');
    final name = prefs.getString('profile_name') ?? '';
    if (!mounted) return;
    setState(() {
      _budget = budget;
      _name = name;
      if (raw != null) {
        _expenses.addAll(
          (jsonDecode(raw) as List).map(
            (e) => Expense.fromJson(e as Map<String, dynamic>),
          ),
        );
      }
    });
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'expenses',
      jsonEncode(_expenses.map((e) => e.toJson()).toList()),
    );
  }

  Future<void> _saveBudget() async {
    final prefs = await SharedPreferences.getInstance();
    final b = _budget;
    if (b == null) {
      await prefs.remove('budget');
    } else {
      await prefs.setDouble('budget', b);
    }
  }

  Future<void> _openProfile() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ProfilePage()),
    );
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _name = prefs.getString('profile_name') ?? '');
  }

  void _checkBudget(double before) {
    final budget = _budget;
    if (budget == null) return;
    final after = _monthTotal;
    String? msg;
    if (before <= budget && after > budget) {
      msg = t('تجاوزت ميزانية هذا الشهر!');
    } else if (before < budget * 0.8 && after >= budget * 0.8) {
      msg = t('اقتربت من ميزانية هذا الشهر (80%).');
    }
    if (msg == null) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  String _formatAmount(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();

  void _editBudget() {
    final ctrl = TextEditingController(
      text: _budget == null ? '' : _formatAmount(_budget!),
    );
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t('الميزانية الشهرية')),
        content: TextField(
          controller: ctrl,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: t('المبلغ (₪)')),
        ),
        actions: [
          if (_budget != null)
            TextButton(
              onPressed: () {
                setState(() => _budget = null);
                _saveBudget();
                Navigator.pop(ctx);
              },
              child: Text(t('إزالة')),
            ),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(t('إلغاء')),
          ),
          FilledButton(
            onPressed: () {
              final v = double.tryParse(ctrl.text);
              if (v == null || v <= 0) return;
              setState(() => _budget = v);
              _saveBudget();
              Navigator.pop(ctx);
            },
            child: Text(t('حفظ')),
          ),
        ],
      ),
    );
  }

  void _showExpenseDialog({Expense? existing}) {
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final amountCtrl = TextEditingController(
      text: existing == null ? '' : _formatAmount(existing.amount),
    );
    String category = existing?.category ?? categories.keys.first;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(existing == null ? t('مصروف جديد') : t('تعديل المصروف')),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: InputDecoration(labelText: t('الوصف')),
                ),
                TextField(
                  controller: amountCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(labelText: t('المبلغ')),
                ),
                const SizedBox(height: 16),
                Text(t('التصنيف')),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final c in categories.keys)
                      ChoiceChip(
                        label: Text(t(c)),
                        selected: category == c,
                        onSelected: (_) => setLocal(() => category = c),
                      ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(t('إلغاء')),
            ),
            FilledButton(
              onPressed: () {
                final amount = double.tryParse(amountCtrl.text);
                if (titleCtrl.text.isEmpty || amount == null) return;
                final before = _monthTotal;
                setState(() {
                  if (existing == null) {
                    _expenses.add(
                      Expense(titleCtrl.text, amount, category, DateTime.now()),
                    );
                  } else {
                    final index = _expenses.indexOf(existing);
                    if (index != -1) {
                      _expenses[index] = Expense(
                        titleCtrl.text,
                        amount,
                        category,
                        existing.date,
                      );
                    }
                  }
                });
                _save();
                Navigator.pop(ctx);
                _checkBudget(before);
              },
              child: Text(existing == null ? t('إضافة') : t('حفظ')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _budgetCard() {
    final budget = _budget;
    const margin = EdgeInsets.fromLTRB(16, 0, 16, 8);

    if (budget == null) {
      return Card(
        margin: margin,
        child: ListTile(
          leading: const Icon(Icons.savings_outlined),
          title: Text(t('حدد ميزانية شهرية')),
          trailing: const Icon(Icons.chevron_right),
          onTap: _editBudget,
        ),
      );
    }

    final spent = _monthTotal;
    final ratio = spent / budget;
    final over = spent > budget;
    final color = ratio >= 1
        ? Colors.red
        : ratio >= 0.8
        ? Colors.orange
        : Theme.of(context).colorScheme.primary;

    return Card(
      margin: margin,
      child: InkWell(
        onTap: _editBudget,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(t('ميزانية الشهر')),
                  Text(
                    '${spent.toStringAsFixed(0)} / ${budget.toStringAsFixed(0)} ₪',
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: ratio.clamp(0.0, 1.0).toDouble(),
                  minHeight: 8,
                  color: color,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                over
                    ? '${t('تجاوزت الميزانية بمقدار')} ${(spent - budget).toStringAsFixed(2)} ₪'
                    : '${t('المتبقي')} ${(budget - spent).toStringAsFixed(2)} ₪',
                style: TextStyle(color: over ? Colors.red : null),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LangBuilder(
      builder: (context) {
        final today = _todayExpenses;

        return AppBackground(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              scrolledUnderElevation: 0,
              title: Text(
                _name.isEmpty ? t('مصروفي اليومي') : '${t('مرحباً،')} $_name',
              ),
              actions: [
                const LangToggle(),
                IconButton(
                  icon: const Icon(Icons.person_outline),
                  tooltip: t('الملف الشخصي'),
                  onPressed: _openProfile,
                ),
                IconButton(
                  icon: const Icon(Icons.bar_chart),
                  tooltip: t('الملخص'),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SummaryPage(expenses: _expenses),
                    ),
                  ),
                ),
              ],
            ),
            body: Column(
              children: [
                Card(
                  margin: const EdgeInsets.all(16),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          t('مجموع اليوم'),
                          style: const TextStyle(fontSize: 18),
                        ),
                        Text(
                          '${_total.toStringAsFixed(2)} ₪',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                _budgetCard(),
                Expanded(
                  child: today.isEmpty
                      ? Center(child: Text(t('لا توجد مصروفات اليوم')))
                      : ListView.builder(
                          itemCount: today.length,
                          itemBuilder: (context, i) {
                            final e = today[i];
                            final time =
                                '${e.date.hour}:${e.date.minute.toString().padLeft(2, '0')}';
                            return ListTile(
                              onTap: () => _showExpenseDialog(existing: e),
                              leading: Icon(
                                categories[e.category] ?? Icons.more_horiz,
                              ),
                              title: Text(e.title),
                              subtitle: Text('${t(e.category)} • $time'),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('${e.amount.toStringAsFixed(2)} ₪'),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline),
                                    onPressed: () {
                                      setState(() => _expenses.remove(e));
                                      _save();
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () => _showExpenseDialog(),
              child: const Icon(Icons.add),
            ),
          ),
        );
      },
    );
  }
}

// ───────────────────────── Summary ─────────────────────────

class SummaryPage extends StatefulWidget {
  final List<Expense> expenses;
  const SummaryPage({super.key, required this.expenses});

  @override
  State<SummaryPage> createState() => _SummaryPageState();
}

class _SummaryPageState extends State<SummaryPage> {
  bool _week = true;

  List<Expense> get _filtered {
    final now = DateTime.now();
    if (_week) {
      final from = DateTime(now.year, now.month, now.day - 6);
      return widget.expenses.where((e) => !e.date.isBefore(from)).toList();
    }
    return widget.expenses
        .where((e) => e.date.year == now.year && e.date.month == now.month)
        .toList();
  }

  Widget _dailyChart(List<Expense> list, Color color) {
    final now = DateTime.now();
    final days = List.generate(
      7,
      (i) => DateTime(now.year, now.month, now.day - (6 - i)),
    );
    final totals = days
        .map(
          (d) => list
              .where((e) => isSameDay(e.date, d))
              .fold<double>(0, (sum, e) => sum + e.amount),
        )
        .toList();
    final maxValue = totals.fold<double>(0, (a, b) => a > b ? a : b);
    const small = TextStyle(fontSize: 10);

    return SizedBox(
      height: 160,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < 7; i++)
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    totals[i] == 0 ? '' : totals[i].toStringAsFixed(0),
                    style: small,
                  ),
                  const SizedBox(height: 4),
                  Container(
                    height: maxValue == 0 ? 0 : 100 * totals[i] / maxValue,
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 4),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(weekdayName(days[i].weekday), style: small),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LangBuilder(
      builder: (context) {
        final list = _filtered;
        final total = list.fold<double>(0, (sum, e) => sum + e.amount);
        final color = Theme.of(context).colorScheme.primary;

        final byCategory = <String, double>{};
        for (final e in list) {
          byCategory[e.category] = (byCategory[e.category] ?? 0) + e.amount;
        }
        final sorted = byCategory.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));

        return AppBackground(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              scrolledUnderElevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
              title: Text(t('الملخص')),
              actions: const [LangToggle()],
            ),
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  children: [
                    ChoiceChip(
                      label: Text(t('آخر 7 أيام')),
                      selected: _week,
                      onSelected: (_) => setState(() => _week = true),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text(t('هذا الشهر')),
                      selected: !_week,
                      onSelected: (_) => setState(() => _week = false),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          t('المجموع'),
                          style: const TextStyle(fontSize: 18),
                        ),
                        Text(
                          '${total.toStringAsFixed(2)} ₪',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (_week) ...[
                  const SizedBox(height: 24),
                  _dailyChart(list, color),
                ],
                const SizedBox(height: 24),
                if (sorted.isEmpty)
                  Center(child: Text(t('لا توجد بيانات في هذه الفترة')))
                else
                  for (final entry in sorted)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(categories[entry.key] ?? Icons.more_horiz),
                              const SizedBox(width: 8),
                              Text(t(entry.key)),
                              const Spacer(),
                              Text('${entry.value.toStringAsFixed(2)} ₪'),
                            ],
                          ),
                          const SizedBox(height: 6),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: total == 0 ? 0 : entry.value / total,
                              minHeight: 8,
                            ),
                          ),
                        ],
                      ),
                    ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ───────────────────────── Logo & Welcome ─────────────────────────

class AppLogo extends StatelessWidget {
  final double size;
  const AppLogo({super.key, this.size = 120});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.account_balance_wallet_rounded,
            size: size * 0.5,
            color: const Color(0xFF00695C),
          ),
          Positioned(
            bottom: size * 0.1,
            right: size * 0.1,
            child: Container(
              width: size * 0.3,
              height: size * 0.3,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.amber,
              ),
              child: Text(
                '₪',
                style: TextStyle(
                  fontSize: size * 0.18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF004D40),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return LangBuilder(
      builder: (context) => AppBackground(
        dark: true,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: LangToggle(labeled: true, color: Colors.white),
                  ),
                  const Spacer(flex: 2),
                  const AppLogo(size: 130),
                  const SizedBox(height: 28),
                  Text(
                    t('مصروفي اليومي'),
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    t('تتبّع مصروفاتك بسهولة وخطّط لميزانيتك'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                  const Spacer(flex: 3),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF004D40),
                      ),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LockPage()),
                      ),
                      child: Text(
                        t('ابدأ'),
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ───────────────────────── PIN lock ─────────────────────────

class LockPage extends StatefulWidget {
  const LockPage({super.key});

  @override
  State<LockPage> createState() => _LockPageState();
}

class _LockPageState extends State<LockPage> {
  String? _savedPin; // null = no PIN created yet
  bool _loading = true;
  String _entry = '';
  String? _firstEntry; // first entry while creating a PIN
  String? _error;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _savedPin = prefs.getString('pin');
      _loading = false;
    });
  }

  String get _title {
    if (_savedPin != null) return t('أدخل رمز القفل');
    return _firstEntry == null
        ? t('أنشئ رمز قفل من 4 أرقام')
        : t('أعد إدخال الرمز للتأكيد');
  }

  void _press(String digit) {
    if (_entry.length >= 4) return;
    setState(() {
      _entry += digit;
      _error = null;
    });
    if (_entry.length == 4) _submit();
  }

  void _backspace() {
    if (_entry.isEmpty) return;
    setState(() => _entry = _entry.substring(0, _entry.length - 1));
  }

  Future<void> _submit() async {
    final entry = _entry;

    if (_savedPin != null) {
      if (entry == _savedPin) {
        _enter();
      } else {
        setState(() {
          _entry = '';
          _error = 'الرمز غير صحيح';
        });
      }
      return;
    }

    if (_firstEntry == null) {
      setState(() {
        _firstEntry = entry;
        _entry = '';
      });
      return;
    }

    if (entry == _firstEntry) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('pin', entry);
      _enter();
    } else {
      setState(() {
        _firstEntry = null;
        _entry = '';
        _error = 'الرمزان غير متطابقين، حاول من جديد';
      });
    }
  }

  void _enter() {
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
      (route) => false,
    );
  }

  void _forgot() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t('نسيت الرمز؟')),
        content: Text(
          t(
            'لا يمكن استرجاع الرمز. إعادة الضبط تحذف الرمز وكل المصروفات والميزانية المحفوظة. هل تريد المتابعة؟',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(t('إلغاء')),
          ),
          FilledButton(
            onPressed: () async {
              final lang = appLang.value;
              final prefs = await SharedPreferences.getInstance();
              await prefs.clear();
              await prefs.setString('lang', lang);
              if (!mounted || !ctx.mounted) return;
              Navigator.pop(ctx);
              setState(() {
                _savedPin = null;
                _entry = '';
                _firstEntry = null;
                _error = null;
              });
            },
            child: Text(t('حذف وإعادة الضبط')),
          ),
        ],
      ),
    );
  }

  Widget _dots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < 4; i++)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: i < _entry.length ? Colors.white : Colors.transparent,
              border: Border.all(color: Colors.white, width: 2),
            ),
          ),
      ],
    );
  }

  Widget _keyButton(String k) {
    const size = 72.0;
    if (k.isEmpty) {
      return const SizedBox(width: size + 16, height: size + 16);
    }
    return Padding(
      padding: const EdgeInsets.all(8),
      child: SizedBox(
        width: size,
        height: size,
        child: TextButton(
          style: TextButton.styleFrom(
            shape: const CircleBorder(),
            backgroundColor: const Color(0x26FFFFFF),
            foregroundColor: Colors.white,
          ),
          onPressed: () => k == '<' ? _backspace() : _press(k),
          child: k == '<'
              ? const Icon(Icons.backspace_outlined)
              : Text(k, style: const TextStyle(fontSize: 26)),
        ),
      ),
    );
  }

  Widget _keypad() {
    const rows = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', '<'],
    ];
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final row in rows)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [for (final k in row) _keyButton(k)],
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LangBuilder(
      builder: (context) {
        if (_loading) {
          return const AppBackground(
            dark: true,
            child: Scaffold(
              backgroundColor: Colors.transparent,
              body: Center(child: CircularProgressIndicator()),
            ),
          );
        }

        return AppBackground(
          dark: true,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              scrolledUnderElevation: 0,
              foregroundColor: Colors.white,
              automaticallyImplyLeading: false,
              leading: Navigator.canPop(context)
                  ? IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    )
                  : null,
              actions: const [LangToggle(color: Colors.white)],
            ),
            body: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const AppLogo(size: 80),
                      const SizedBox(height: 20),
                      Text(
                        _title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 20),
                      _dots(),
                      SizedBox(
                        height: 36,
                        child: Center(
                          child: Text(
                            _error == null ? '' : t(_error!),
                            style: const TextStyle(color: Color(0xFFFFCCBC)),
                          ),
                        ),
                      ),
                      _keypad(),
                      if (_savedPin != null)
                        TextButton(
                          onPressed: _forgot,
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.white70,
                          ),
                          child: Text(t('نسيت الرمز؟')),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// ───────────────────────── Profile ─────────────────────────

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _nameCtrl.text = prefs.getString('profile_name') ?? '';
      _emailCtrl.text = prefs.getString('profile_email') ?? '';
      _phoneCtrl.text = prefs.getString('profile_phone') ?? '';
    });
  }

  Future<void> _saveProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('profile_name', _nameCtrl.text.trim());
    await prefs.setString('profile_email', _emailCtrl.text.trim());
    await prefs.setString('profile_phone', _phoneCtrl.text.trim());
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(t('تم حفظ المعلومات'))));
  }

  Future<void> _changePin() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('pin');
    if (!mounted) return;

    final oldCtrl = TextEditingController();
    final newCtrl = TextEditingController();
    final confirmCtrl = TextEditingController();
    String? error;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(t('تغيير رمز القفل')),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: oldCtrl,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  maxLength: 4,
                  decoration: InputDecoration(
                    labelText: t('الرمز الحالي'),
                    counterText: '',
                  ),
                ),
                TextField(
                  controller: newCtrl,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  maxLength: 4,
                  decoration: InputDecoration(
                    labelText: t('الرمز الجديد (4 أرقام)'),
                    counterText: '',
                  ),
                ),
                TextField(
                  controller: confirmCtrl,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  maxLength: 4,
                  decoration: InputDecoration(
                    labelText: t('تأكيد الرمز الجديد'),
                    counterText: '',
                  ),
                ),
                if (error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      error!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(t('إلغاء')),
            ),
            FilledButton(
              onPressed: () async {
                if (saved != null && oldCtrl.text != saved) {
                  setLocal(() => error = t('الرمز الحالي غير صحيح'));
                  return;
                }
                if (!RegExp(r'^\d{4}$').hasMatch(newCtrl.text)) {
                  setLocal(() => error = t('الرمز الجديد يجب أن يكون 4 أرقام'));
                  return;
                }
                if (newCtrl.text != confirmCtrl.text) {
                  setLocal(() => error = t('الرمزان غير متطابقين'));
                  return;
                }
                await prefs.setString('pin', newCtrl.text);
                if (!ctx.mounted) return;
                Navigator.pop(ctx);
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(t('تم تغيير رمز القفل'))),
                );
              },
              child: Text(t('حفظ')),
            ),
          ],
        ),
      ),
    );
  }

  void _lock() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LockPage()),
      (route) => false,
    );
  }

  InputDecoration _field(String label, IconData icon) => InputDecoration(
    labelText: label,
    prefixIcon: Icon(icon),
    border: const OutlineInputBorder(),
    filled: true,
    fillColor: const Color(0xCCFFFFFF),
  );

  @override
  Widget build(BuildContext context) {
    return LangBuilder(
      builder: (context) {
        final name = _nameCtrl.text.trim();

        return AppBackground(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              scrolledUnderElevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
              title: Text(t('الملف الشخصي')),
              actions: const [LangToggle()],
            ),
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const SizedBox(height: 8),
                Center(
                  child: CircleAvatar(
                    radius: 44,
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    child: name.isEmpty
                        ? const Icon(
                            Icons.person,
                            size: 44,
                            color: Colors.white,
                          )
                        : Text(
                            name.substring(0, 1).toUpperCase(),
                            style: const TextStyle(
                              fontSize: 36,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: _nameCtrl,
                  onChanged: (_) => setState(() {}),
                  decoration: _field(t('الاسم'), Icons.person_outline),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: _field(
                    t('البريد الإلكتروني'),
                    Icons.email_outlined,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _phoneCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: _field(t('رقم الهاتف'), Icons.phone_outlined),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 48,
                  child: FilledButton(
                    onPressed: _saveProfile,
                    child: Text(t('حفظ التغييرات')),
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.translate),
                  title: Text(t('اللغة')),
                  trailing: Text(appLang.value == 'ar' ? 'العربية' : 'English'),
                  onTap: () => setLang(appLang.value == 'ar' ? 'en' : 'ar'),
                ),
                ListTile(
                  leading: const Icon(Icons.lock_outline),
                  title: Text(t('تغيير رمز القفل')),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _changePin,
                ),
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: Text(t('قفل التطبيق')),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _lock,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
