import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:local_auth/local_auth.dart';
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
  'DaftarMasroufi': 'DaftarMasroufi',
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
  'الوضع الداكن': 'Dark mode',
  'تصدير المصروفات (CSV)': 'Export expenses (CSV)',
  'تم نسخ المصروفات بصيغة CSV، الصقها في أي تطبيق':
      'Expenses copied as CSV. Paste them into any app.',
  'لا توجد مصروفات للتصدير': 'No expenses to export',
  'بحث وسجل المصروفات': 'Search & history',
  'ابحث بالوصف أو التصنيف': 'Search by description or category',
  'الكل': 'All',
  'نتيجة': 'results',
  'لا توجد نتائج': 'No results',
  'الحساب': 'Account',
  'التفضيلات': 'Preferences',
  'الأمان': 'Security',
  'البيانات': 'Data',
  'يُحفظ هذا على جهازك فقط': 'Stored on this device only',
  'البريد الإلكتروني غير صالح': 'Invalid email address',
  'رقم الهاتف غير صالح': 'Invalid phone number',
  'تجاهل التغييرات؟': 'Discard changes?',
  'لديك تغييرات غير محفوظة.': 'You have unsaved changes.',
  'تجاهل': 'Discard',
  'البقاء': 'Stay',
  'المظهر': 'Appearance',
  'فاتح': 'Light',
  'داكن': 'Dark',
  'النظام': 'System',
  'ينسخ كل المصروفات إلى الحافظة': 'Copies all expenses to the clipboard',
  'يعيدك إلى شاشة القفل فوراً': 'Returns you to the lock screen immediately',
  'اسمك': 'Your name',
  'افتح القفل ببصمتك': 'Unlock with your fingerprint',
  'استخدم البصمة': 'Use fingerprint',
  'تخطي': 'Skip',
  'المزيد': 'More',
  'إضافة مصروف': 'Add expense',
  'أضف أول مصروف لك وابدأ بتتبّع يومك':
      'Add your first expense and start tracking your day',
};

final ValueNotifier<ThemeMode> appTheme = ValueNotifier<ThemeMode>(
  ThemeMode.system,
);

ThemeMode _parseThemeMode(String? s) {
  switch (s) {
    case 'light':
      return ThemeMode.light;
    case 'dark':
      return ThemeMode.dark;
    default:
      return ThemeMode.system;
  }
}

String _themeModeToString(ThemeMode m) {
  switch (m) {
    case ThemeMode.light:
      return 'light';
    case ThemeMode.dark:
      return 'dark';
    case ThemeMode.system:
      return 'system';
  }
}

Future<void> setThemeMode(ThemeMode value) async {
  appTheme.value = value;
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('theme_mode', _themeModeToString(value));
}

String fmtDate(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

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

class LangBuilder extends StatelessWidget {
  final WidgetBuilder builder;
  const LangBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLang,
      builder: (context, _, __) => builder(context),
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
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    final colors = dark
        ? const [Color(0xFF004D40), Color(0xFF00897B), Color(0xFF4DB6AC)]
        : isDarkTheme
        ? const [Color(0xFF0E1B1A), Color(0xFF0F1D1B), Color(0xFF0D1918)]
        : const [Color(0xFFD7EFEC), Color(0xFFF1FAF9), Color(0xFFFFFFFF)];
    final bubble = dark
        ? const Color(0x14FFFFFF)
        : isDarkTheme
        ? const Color(0x0D4DB6AC)
        : const Color(0x1A00897B);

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
  final themeStr = prefs.getString('theme_mode');
  if (themeStr != null) {
    appTheme.value = _parseThemeMode(themeStr);
  } else {
    final oldDark = prefs.getBool('dark');
    appTheme.value = oldDark == null
        ? ThemeMode.system
        : (oldDark ? ThemeMode.dark : ThemeMode.light);
  }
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
    final lightBase = ThemeData(
      colorSchemeSeed: Colors.teal,
      useMaterial3: true,
    );
    final darkBase = ThemeData(
      colorSchemeSeed: Colors.teal,
      brightness: Brightness.dark,
      useMaterial3: true,
    );

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: appTheme,
      builder: (context, themeMode, _) => ValueListenableBuilder<String>(
        valueListenable: appLang,
        builder: (context, lang, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          title: t('DaftarMasroufi'),
          theme: lightBase.copyWith(
            textTheme: GoogleFonts.cairoTextTheme(lightBase.textTheme),
          ),
          darkTheme: darkBase.copyWith(
            textTheme: GoogleFonts.cairoTextTheme(darkBase.textTheme),
          ),
          themeMode: themeMode,
          builder: (context, child) => Directionality(
            textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
            child: child!,
          ),
          home: const WelcomePage(),
        ),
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
                _name.isEmpty ? t('DaftarMasroufi') : '${t('مرحباً،')} $_name',
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.search),
                  tooltip: t('بحث وسجل المصروفات'),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SearchPage(expenses: _expenses),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.person_outline),
                  tooltip: t('الملف الشخصي'),
                  onPressed: _openProfile,
                ),
                PopupMenuButton<String>(
                  tooltip: t('المزيد'),
                  onSelected: (value) {
                    if (value == 'summary') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SummaryPage(expenses: _expenses),
                        ),
                      );
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'summary',
                      child: Row(
                        children: [
                          const Icon(Icons.bar_chart),
                          const SizedBox(width: 12),
                          Text(t('الملخص')),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            body: Column(
              children: [
                // ── بطاقة مجموع اليوم (البطل البصري) ──
                Card(
                  margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  elevation: 0,
                  color: Theme.of(context).colorScheme.primaryContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t('مجموع اليوم'),
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context)
                                .colorScheme
                                .onPrimaryContainer
                                .withValues(alpha: 0.85),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${_total.toStringAsFixed(2)} ₪',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w800,
                            height: 1.1,
                            color: Theme.of(context)
                                .colorScheme
                                .onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                _budgetCard(),
                Expanded(
                  child: today.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.receipt_long_outlined,
                                  size: 64,
                                  color: Theme.of(context).colorScheme.outline,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  t('لا توجد مصروفات اليوم'),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  t('أضف أول مصروف لك وابدأ بتتبّع يومك'),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.5,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant
                                        .withValues(alpha: 0.85),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                FilledButton.icon(
                                  onPressed: () => _showExpenseDialog(),
                                  icon: const Icon(Icons.add),
                                  label: Text(t('إضافة مصروف')),
                                ),
                              ],
                            ),
                          ),
                        )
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

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage>
    with SingleTickerProviderStateMixin {
  static const Duration _cinematicDuration = Duration(seconds: 20);

  late final AnimationController _c;
  late final Animation<double> _sceneFadeIn;
  late final Animation<double> _coinFade;
  late final Animation<double> _coinFall;
  late final Animation<double> _walletIn;
  late final Animation<double> _coinToSlot;
  late final Animation<double> _ripple;
  late final Animation<double> _sweep;
  late final Animation<double> _titleReveal;
  late final Animation<double> _subtitleReveal;
  late final Animation<double> _buttonReveal;
  late final Animation<double> _glow;

  bool _started = false;

  Animation<double> _seg(double begin, double end, Curve curve) =>
      CurvedAnimation(
        parent: _c,
        curve: Interval(begin, end, curve: curve),
      );

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: _cinematicDuration);

    _sceneFadeIn = _seg(0.00, 0.10, Curves.easeOut);
    _coinFade = _seg(0.05, 0.09, Curves.easeOut);
    _coinFall = _seg(0.06, 0.20, Curves.easeInOutCubic);
    _walletIn = _seg(0.20, 0.35, Curves.easeOutBack);
    _coinToSlot = _seg(0.32, 0.42, Curves.easeInOutCubic);
    _ripple = _seg(0.42, 0.52, Curves.easeOut);
    _sweep = _seg(0.44, 0.60, Curves.easeInOut);
    _titleReveal = _seg(0.56, 0.72, Curves.easeOutCubic);
    _subtitleReveal = _seg(0.68, 0.82, Curves.easeOutCubic);
    _buttonReveal = _seg(0.80, 0.92, Curves.easeOutCubic);
    _glow = _seg(0.86, 0.98, Curves.easeInOut);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduceMotion) {
      _c.value = 1.0;
    } else {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _goNext() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LockPage()),
    );
  }

  Widget _buildHero() {
    const walletSize = 150.0;
    const coinSize = 88.0;
    const slotOffset = 37.5;

    return SizedBox(
      width: walletSize * 1.5,
      height: walletSize * 1.5,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _ripple,
            builder: (context, _) {
              final t = _ripple.value;
              if (t <= 0 || t >= 1) return const SizedBox.shrink();
              return Transform.scale(
                scale: 0.75 + t * 0.95,
                child: Opacity(
                  opacity: ((1 - t) * 0.6).clamp(0.0, 1.0).toDouble(),
                  child: Container(
                    width: walletSize,
                    height: walletSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.amber, width: 2.4),
                    ),
                  ),
                ),
              );
            },
          ),
          AnimatedBuilder(
            animation: Listenable.merge([_walletIn, _glow]),
            builder: (context, child) {
              final t = _walletIn.value;
              final glowT = _glow.value;
              final glow = (glowT > 0 && glowT < 1)
                  ? (1 - (glowT * 2 - 1).abs()) * 26
                  : 0.0;
              return Opacity(
                opacity: t.clamp(0.0, 1.0).toDouble(),
                child: Transform.scale(
                  scale: 0.72 + 0.28 * t,
                  child: Container(
                    width: walletSize,
                    height: walletSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        const BoxShadow(
                          color: Color(0x40000000),
                          blurRadius: 28,
                          offset: Offset(0, 12),
                        ),
                        if (glow > 0)
                          BoxShadow(
                            color: const Color(0x66FFC107),
                            blurRadius: glow,
                            spreadRadius: glow * 0.15,
                          ),
                      ],
                    ),
                    child: Icon(
                      Icons.account_balance_wallet_rounded,
                      size: walletSize * 0.5,
                      color: const Color(0xFF00695C),
                    ),
                  ),
                ),
              );
            },
          ),
          AnimatedBuilder(
            animation: _c,
            builder: (context, child) {
              final fall = _coinFall.value;
              final slot = _coinToSlot.value;
              final fade = _coinFade.value;

              final dy = -280.0 * (1 - fall);
              final rot = -0.55 * (1 - fall);

              final slotDx = slotOffset * slot;
              final slotDy = slotOffset * slot;
              final scale = 1.0 + (0.51 - 1.0) * slot;

              return Opacity(
                opacity: fade.clamp(0.0, 1.0).toDouble(),
                child: Transform.translate(
                  offset: Offset(slotDx, dy + slotDy),
                  child: Transform.rotate(
                    angle: rot,
                    child: Transform.scale(scale: scale, child: child),
                  ),
                ),
              );
            },
            child: Container(
              width: coinSize,
              height: coinSize,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFFFE082),
                    Color(0xFFFFC107),
                    Color(0xFFF9A825),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x55FFC107),
                    blurRadius: 24,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Text(
                '₪',
                style: TextStyle(
                  fontSize: coinSize * 0.46,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF004D40),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParticles() {
    return IgnorePointer(
      child: Stack(children: [for (var i = 0; i < 14; i++) _particle(i)]),
    );
  }

  Widget _particle(int i) {
    final fx = -0.85 + ((i * 53) % 100) / 100 * 1.7;
    final fy = 0.75 - ((i * 37) % 100) / 100 * 1.5;
    final dotSize = 3.0 + (i % 3) * 1.6;
    final delay = 0.04 + (i % 5) * 0.06;
    final baseOpacity = 0.12 + (i % 4) * 0.045;

    return Align(
      alignment: Alignment(fx, fy),
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final raw = (_c.value - delay) / 0.55;
          if (raw < 0) return const SizedBox.shrink();
          final t = raw % 1.0;
          final endFade = ((1.0 - _c.value) / 0.08).clamp(0.0, 1.0);
          final opacity =
              ((t < 0.5 ? t * 2 : (1 - t) * 2) * baseOpacity) * endFade;
          return Opacity(
            opacity: opacity.clamp(0.0, 1.0).toDouble(),
            child: Transform.translate(
              offset: Offset(0, -70 * t),
              child: Container(
                width: dotSize,
                height: dotSize,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSweep(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return IgnorePointer(
      child: Stack(
        children: [
          AnimatedBuilder(
            animation: _sweep,
            builder: (context, child) {
              final t = _sweep.value;
              if (t <= 0 || t >= 1) return const SizedBox.shrink();
              final x = -w * 0.9 + (w * 1.9) * t;
              return Transform.translate(offset: Offset(x, 0), child: child);
            },
            child: Transform.rotate(
              angle: -0.5,
              child: Container(
                width: 140,
                height: 900,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Color(0x00FFFFFF),
                      Color(0x22FFFFFF),
                      Color(0x00FFFFFF),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LangBuilder(
      builder: (context) => AppBackground(
        dark: true,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Stack(
              children: [
                Positioned.fill(child: _buildParticles()),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          TextButton(
                            onPressed: _goNext,
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.white70,
                            ),
                            child: Text(t('تخطي')),
                          ),
                          const Spacer(),
                          const LangToggle(labeled: true, color: Colors.white),
                        ],
                      ),
                      const Spacer(flex: 2),
                      _buildHero(),
                      const SizedBox(height: 24),
                      AnimatedBuilder(
                        animation: _titleReveal,
                        builder: (context, child) {
                          final t = _titleReveal.value.clamp(0.0, 1.0);
                          return ClipRect(
                            child: Align(
                              alignment: Alignment.center,
                              heightFactor: t.toDouble(),
                              child: Opacity(
                                opacity: t.toDouble(),
                                child: Transform.translate(
                                  offset: Offset(0, 18 * (1 - t)),
                                  child: child,
                                ),
                              ),
                            ),
                          );
                        },
                        child: Text(
                          t('DaftarMasroufi'),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.4,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      FadeTransition(
                        opacity: _subtitleReveal,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.3),
                            end: Offset.zero,
                          ).animate(_subtitleReveal),
                          child: Text(
                            t('تتبّع مصروفاتك بسهولة وخطّط لميزانيتك'),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16,
                              height: 1.45,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ),
                      const Spacer(flex: 3),
                      FadeTransition(
                        opacity: _buttonReveal,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.2),
                            end: Offset.zero,
                          ).animate(_buttonReveal),
                          child: SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: FilledButton(
                              style: FilledButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: const Color(0xFF004D40),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              onPressed: _goNext,
                              child: Text(
                                t('ابدأ'),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
                Positioned.fill(child: _buildSweep(context)),
                AnimatedBuilder(
                  animation: _sceneFadeIn,
                  builder: (context, _) {
                    final t = _sceneFadeIn.value.clamp(0.0, 1.0);
                    if (t >= 1) return const SizedBox.shrink();
                    return IgnorePointer(
                      child: Container(
                        color: Colors.black.withValues(alpha: 1 - t),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ───────────────────────── PIN lock (with biometrics) ─────────────────────────

class LockPage extends StatefulWidget {
  const LockPage({super.key});

  @override
  State<LockPage> createState() => _LockPageState();
}

class _LockPageState extends State<LockPage> {
  String? _savedPin;
  bool _loading = true;
  String _entry = '';
  String? _firstEntry;
  String? _error;
  final LocalAuthentication _auth = LocalAuthentication();
  bool _biometricAvailable = false;
  bool _biometricPrompted = false;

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
    if (_savedPin != null) {
      _checkBiometrics();
    }
  }

  Future<void> _checkBiometrics() async {
    try {
      final supported = await _auth.isDeviceSupported();
      final canCheck = await _auth.canCheckBiometrics;
      final enrolled = await _auth.getAvailableBiometrics();
      final available = supported && canCheck && enrolled.isNotEmpty;
      if (!mounted) return;
      setState(() => _biometricAvailable = available);
      if (available) _promptBiometric();
    } catch (_) {
      if (!mounted) return;
      setState(() => _biometricAvailable = false);
    }
  }

  Future<void> _promptBiometric() async {
    if (_biometricPrompted || !_biometricAvailable || _savedPin == null) return;
    _biometricPrompted = true;
    try {
      final ok = await _auth.authenticate(
        localizedReason: t('افتح القفل ببصمتك'),
        biometricOnly: true,
      );
      if (ok && mounted) _enter();
    } catch (_) {
      // أُلغيت المحاولة أو فشلت: تبقى شاشة PIN كما هي.
    }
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
              final theme = appTheme.value;
              final prefs = await SharedPreferences.getInstance();
              await prefs.clear();
              await prefs.setString('lang', lang);
              await prefs.setString('theme_mode', _themeModeToString(theme));
              if (!mounted || !ctx.mounted) return;
              Navigator.pop(ctx);
              setState(() {
                _savedPin = null;
                _entry = '';
                _firstEntry = null;
                _error = null;
                _biometricAvailable = false;
                _biometricPrompted = false;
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
                      if (_biometricAvailable && _savedPin != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: TextButton.icon(
                            onPressed: () {
                              _biometricPrompted = false;
                              _promptBiometric();
                            },
                            icon: const Icon(
                              Icons.fingerprint,
                              color: Colors.white,
                              size: 28,
                            ),
                            label: Text(
                              t('استخدم البصمة'),
                              style: const TextStyle(color: Colors.white),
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
  String _savedName = '';
  String _savedEmail = '';
  String _savedPhone = '';

  static final RegExp _emailRe = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final RegExp _phoneRe = RegExp(r'^\+?[0-9\s-]{7,15}$');

  bool get _emailValid {
    final v = _emailCtrl.text.trim();
    return v.isEmpty || _emailRe.hasMatch(v);
  }

  bool get _phoneValid {
    final v = _phoneCtrl.text.trim();
    return v.isEmpty || _phoneRe.hasMatch(v);
  }

  bool get _dirty =>
      _nameCtrl.text.trim() != _savedName ||
      _emailCtrl.text.trim() != _savedEmail ||
      _phoneCtrl.text.trim() != _savedPhone;

  bool get _canSave => _dirty && _emailValid && _phoneValid;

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
      _savedName = prefs.getString('profile_name') ?? '';
      _savedEmail = prefs.getString('profile_email') ?? '';
      _savedPhone = prefs.getString('profile_phone') ?? '';
      _nameCtrl.text = _savedName;
      _emailCtrl.text = _savedEmail;
      _phoneCtrl.text = _savedPhone;
    });
  }

  Future<void> _saveProfile() async {
    final name = _nameCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('profile_name', name);
    await prefs.setString('profile_email', email);
    await prefs.setString('profile_phone', phone);
    if (!mounted) return;
    setState(() {
      _savedName = name;
      _savedEmail = email;
      _savedPhone = phone;
    });
    FocusScope.of(context).unfocus();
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

  Future<void> _exportCsv() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('expenses');
    final list = raw == null
        ? <Expense>[]
        : (jsonDecode(raw) as List)
              .map((e) => Expense.fromJson(e as Map<String, dynamic>))
              .toList();
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);

    if (list.isEmpty) {
      messenger.showSnackBar(
        SnackBar(content: Text(t('لا توجد مصروفات للتصدير'))),
      );
      return;
    }

    list.sort((a, b) => a.date.compareTo(b.date));
    String q(String v) => '"' + v.replaceAll('"', '""') + '"';
    final buffer = StringBuffer('date,title,category,amount\n');
    for (final e in list) {
      buffer.writeln(
        [
          e.date.toIso8601String().substring(0, 16).replaceFirst('T', ' '),
          q(e.title),
          q(t(e.category)),
          e.amount.toString(),
        ].join(','),
      );
    }
    await Clipboard.setData(ClipboardData(text: buffer.toString()));
    messenger.showSnackBar(
      SnackBar(
        content: Text(t('تم نسخ المصروفات بصيغة CSV، الصقها في أي تطبيق')),
      ),
    );
  }

  InputDecoration _field(
    BuildContext context,
    String label,
    IconData icon, {
    String? errorText,
  }) => InputDecoration(
    labelText: label,
    errorText: errorText,
    prefixIcon: Icon(icon),
    border: const OutlineInputBorder(),
    filled: true,
    fillColor: Theme.of(context).colorScheme.surface,
  );

  Widget _sectionHeader(String text) => Padding(
    padding: const EdgeInsetsDirectional.only(start: 4, top: 24, bottom: 8),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Theme.of(context).colorScheme.primary,
      ),
    ),
  );

  Widget _buildIdentityHeader() {
    final name = _nameCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final initial = name.isNotEmpty ? name.characters.first : '؟';
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 44,
                backgroundColor: scheme.primaryContainer,
                child: name.isEmpty
                    ? Icon(
                        Icons.person,
                        size: 44,
                        color: scheme.onPrimaryContainer,
                      )
                    : Text(
                        initial.toUpperCase(),
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
              ),
              Positioned(
                bottom: -2,
                left: -2,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: scheme.primary,
                  child: Icon(Icons.edit, size: 16, color: scheme.onPrimary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            name.isEmpty ? t('اسمك') : name,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          if (email.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                email,
                style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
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
        return PopScope(
          canPop: !_dirty,
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop) return;
            final discard = await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: Text(t('تجاهل التغييرات؟')),
                content: Text(t('لديك تغييرات غير محفوظة.')),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx, false),
                    child: Text(t('البقاء')),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.pop(ctx, true),
                    child: Text(t('تجاهل')),
                  ),
                ],
              ),
            );
            if (discard == true && context.mounted) Navigator.pop(context);
          },
          child: AppBackground(
            child: Scaffold(
              backgroundColor: Colors.transparent,
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                scrolledUnderElevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.maybePop(context),
                ),
                title: Text(t('الملف الشخصي')),
              ),
              body: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    children: [
                      _buildIdentityHeader(),

                      // ── Account ──
                      _sectionHeader(t('الحساب')),
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          start: 4,
                          bottom: 12,
                        ),
                        child: Text(
                          t('يُحفظ هذا على جهازك فقط'),
                          style: TextStyle(
                            fontSize: 13,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant,
                          ),
                        ),
                      ),
                      TextField(
                        controller: _nameCtrl,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.name],
                        style: const TextStyle(fontSize: 16),
                        onChanged: (_) => setState(() {}),
                        decoration: _field(
                          context,
                          t('الاسم'),
                          Icons.person_outline,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.email],
                        style: const TextStyle(fontSize: 16),
                        onChanged: (_) => setState(() {}),
                        decoration: _field(
                          context,
                          t('البريد الإلكتروني'),
                          Icons.email_outlined,
                          errorText: _emailValid
                              ? null
                              : t('البريد الإلكتروني غير صالح'),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _phoneCtrl,
                        keyboardType: TextInputType.phone,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.telephoneNumber],
                        style: const TextStyle(fontSize: 16),
                        onChanged: (_) => setState(() {}),
                        decoration: _field(
                          context,
                          t('رقم الهاتف'),
                          Icons.phone_outlined,
                          errorText: _phoneValid
                              ? null
                              : t('رقم الهاتف غير صالح'),
                        ),
                      ),

                      // ── Preferences ──
                      _sectionHeader(t('التفضيلات')),
                      Card(
                        margin: EdgeInsets.zero,
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(Icons.translate),
                                      const SizedBox(width: 16),
                                      Text(
                                        t('اللغة'),
                                        style: const TextStyle(fontSize: 16),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  ValueListenableBuilder<String>(
                                    valueListenable: appLang,
                                    builder: (context, lang, _) =>
                                        SegmentedButton<String>(
                                          showSelectedIcon: false,
                                          segments: const [
                                            ButtonSegment<String>(
                                              value: 'ar',
                                              label: Text('العربية'),
                                            ),
                                            ButtonSegment<String>(
                                              value: 'en',
                                              label: Text('English'),
                                            ),
                                          ],
                                          selected: {lang},
                                          onSelectionChanged: (s) =>
                                              setLang(s.first),
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(height: 1),
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(Icons.brightness_6_outlined),
                                      const SizedBox(width: 16),
                                      Text(
                                        t('المظهر'),
                                        style: const TextStyle(fontSize: 16),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  ValueListenableBuilder<ThemeMode>(
                                    valueListenable: appTheme,
                                    builder: (context, mode, _) =>
                                        SegmentedButton<ThemeMode>(
                                          showSelectedIcon: false,
                                          segments: [
                                            ButtonSegment<ThemeMode>(
                                              value: ThemeMode.light,
                                              icon: const Icon(
                                                Icons.light_mode_outlined,
                                              ),
                                              label: Text(t('فاتح')),
                                            ),
                                            ButtonSegment<ThemeMode>(
                                              value: ThemeMode.dark,
                                              icon: const Icon(
                                                Icons.dark_mode_outlined,
                                              ),
                                              label: Text(t('داكن')),
                                            ),
                                            ButtonSegment<ThemeMode>(
                                              value: ThemeMode.system,
                                              icon: const Icon(
                                                Icons.brightness_auto_outlined,
                                              ),
                                              label: Text(t('النظام')),
                                            ),
                                          ],
                                          selected: {mode},
                                          onSelectionChanged: (s) =>
                                              setThemeMode(s.first),
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ── Security ──
                      _sectionHeader(t('الأمان')),
                      Card(
                        margin: EdgeInsets.zero,
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          children: [
                            ListTile(
                              leading: const Icon(Icons.lock_outline),
                              title: Text(
                                t('تغيير رمز القفل'),
                                style: const TextStyle(fontSize: 16),
                              ),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: _changePin,
                            ),
                            const Divider(height: 1),
                            ListTile(
                              leading: Icon(
                                Icons.logout,
                                color: Theme.of(context).colorScheme.error,
                              ),
                              title: Text(
                                t('قفل التطبيق'),
                                style: const TextStyle(fontSize: 16),
                              ),
                              subtitle: Text(
                                t('يعيدك إلى شاشة القفل فوراً'),
                                style: const TextStyle(fontSize: 13),
                              ),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: _lock,
                            ),
                          ],
                        ),
                      ),

                      // ── Data ──
                      _sectionHeader(t('البيانات')),
                      Card(
                        margin: EdgeInsets.zero,
                        clipBehavior: Clip.antiAlias,
                        child: ListTile(
                          leading: const Icon(Icons.file_download_outlined),
                          title: Text(
                            t('تصدير المصروفات (CSV)'),
                            style: const TextStyle(fontSize: 16),
                          ),
                          subtitle: Text(
                            t('ينسخ كل المصروفات إلى الحافظة'),
                            style: const TextStyle(fontSize: 13),
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: _exportCsv,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              bottomNavigationBar: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                  child: Align(
                    heightFactor: 1,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 560),
                      child: SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: FilledButton(
                          onPressed: _canSave ? _saveProfile : null,
                          style: FilledButton.styleFrom(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          child: Text(t('حفظ التغييرات')),
                        ),
                      ),
                    ),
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

// ───────────────────────── Search & history ─────────────────────────

class SearchPage extends StatefulWidget {
  final List<Expense> expenses;
  const SearchPage({super.key, required this.expenses});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String _query = '';
  String? _category;

  List<Expense> get _results {
    final q = _query.trim().toLowerCase();
    final list = widget.expenses.where((e) {
      if (_category != null && e.category != _category) return false;
      if (q.isEmpty) return true;
      return e.title.toLowerCase().contains(q) ||
          t(e.category).toLowerCase().contains(q);
    }).toList();
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return LangBuilder(
      builder: (context) {
        final results = _results;
        final total = results.fold<double>(0, (sum, e) => sum + e.amount);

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
              title: Text(t('بحث وسجل المصروفات')),
              actions: const [LangToggle()],
            ),
            body: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: TextField(
                    onChanged: (v) => setState(() => _query = v),
                    decoration: InputDecoration(
                      hintText: t('ابحث بالوصف أو التصنيف'),
                      prefixIcon: const Icon(Icons.search),
                      border: const OutlineInputBorder(),
                      filled: true,
                      fillColor: Theme.of(context).colorScheme.surface,
                    ),
                  ),
                ),
                SizedBox(
                  height: 48,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.only(end: 8),
                        child: ChoiceChip(
                          label: Text(t('الكل')),
                          selected: _category == null,
                          onSelected: (_) => setState(() => _category = null),
                        ),
                      ),
                      for (final c in categories.keys)
                        Padding(
                          padding: const EdgeInsetsDirectional.only(end: 8),
                          child: ChoiceChip(
                            label: Text(t(c)),
                            selected: _category == c,
                            onSelected: (_) => setState(() => _category = c),
                          ),
                        ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${results.length} ${t('نتيجة')}'),
                      Text(
                        '${total.toStringAsFixed(2)} ₪',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: results.isEmpty
                      ? Center(child: Text(t('لا توجد نتائج')))
                      : ListView.builder(
                          itemCount: results.length,
                          itemBuilder: (context, i) {
                            final e = results[i];
                            return ListTile(
                              leading: Icon(
                                categories[e.category] ?? Icons.more_horiz,
                              ),
                              title: Text(e.title),
                              subtitle: Text(
                                '${t(e.category)} • ${fmtDate(e.date)}',
                              ),
                              trailing: Text(
                                '${e.amount.toStringAsFixed(2)} ₪',
                              ),
                            );
                          },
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
