import 'package:flutter/material.dart';

void main() => runApp(const AdminModeApp());

class AdminModeApp extends StatelessWidget {
  const AdminModeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF0878E8);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'التطبيق',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool adminMode = false;
  static const adminPassword = '1234'; // كلمة مرور تجريبية محلية وليست حماية إنتاجية.

  Future<void> _login() async {
    final controller = TextEditingController();
    var obscure = true;
    final password = await showDialog<String>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('دخول الأدمن', textAlign: TextAlign.right),
          content: TextField(
            controller: controller,
            autofocus: true,
            obscureText: obscure,
            textDirection: TextDirection.ltr,
            decoration: InputDecoration(
              labelText: 'كلمة المرور',
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                onPressed: () => setDialogState(() => obscure = !obscure),
                icon: Icon(obscure ? Icons.visibility : Icons.visibility_off),
              ),
            ),
            onSubmitted: (value) => Navigator.pop(dialogContext, value),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, controller.text),
              child: const Text('دخول'),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
    if (!mounted || password == null) return;
    if (password == adminPassword) {
      setState(() => adminMode = true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('كلمة المرور غير صحيحة')),
      );
    }
  }

  void _toggleAdmin() {
    if (adminMode) {
      setState(() => adminMode = false);
    } else {
      _login();
    }
  }

  @override
  Widget build(BuildContext context) {
    final background = adminMode ? const Color(0xFF171717) : const Color(0xFFF1F3F6);
    final surface = adminMode ? const Color(0xFF292929) : Colors.white;
    final accent = adminMode ? const Color(0xFF35E66B) : const Color(0xFF0878E8);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: background,
        appBar: AppBar(
          backgroundColor: surface,
          foregroundColor: adminMode ? Colors.white : Colors.black87,
          title: Text(adminMode ? 'وضع الأدمن' : 'التطبيق'),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 650),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.all(18),
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(22),
                  border: adminMode ? Border.all(color: accent, width: 1.2) : null,
                  boxShadow: [
                    BoxShadow(
                      color: adminMode ? accent.withValues(alpha: .10) : Colors.black.withValues(alpha: .07),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(
                        adminMode ? Icons.admin_panel_settings_rounded : Icons.waving_hand_rounded,
                        size: 54,
                        color: accent,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        adminMode ? 'وضع الأدمن مفعل' : 'مرحباً بك في التطبيق',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: adminMode ? accent : const Color(0xFF0878E8),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        adminMode
                            ? 'أنت الآن في لوحة التحكم التجريبية.'
                            : 'هذه هي الواجهة الرئيسية التي تظهر للمستخدم.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: adminMode ? Colors.white70 : Colors.black54, fontSize: 16),
                      ),
                      if (adminMode) ...[
                        const SizedBox(height: 26),
                        const Divider(color: Color(0xFF555555)),
                        const SizedBox(height: 12),
                        const Text(
                          'لوحة تحكم الأدمن',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'الأرقام التالية بيانات توضيحية تجريبية وليست إحصاءات حقيقية.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white60, fontSize: 12),
                        ),
                        const SizedBox(height: 16),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final columns = constraints.maxWidth > 440 ? 3 : 1;
                            return GridView.count(
                              crossAxisCount: columns,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: columns == 3 ? 1.12 : 2.4,
                              children: const [
                                _StatCard(title: 'عدد المستخدمين', value: '1,240', icon: Icons.people_alt_rounded),
                                _StatCard(title: 'الأرباح اليوم', value: r'$540', icon: Icons.payments_rounded),
                                _StatCard(title: 'حالة الخادم', value: 'تجريبي', icon: Icons.dns_rounded),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 20),
                        FilledButton.icon(
                          onPressed: _toggleAdmin,
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFE54848),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          icon: const Icon(Icons.logout),
                          label: const Text('خروج من وضع الأدمن'),
                        ),
                      ] else ...[
                        const SizedBox(height: 24),
                        const Icon(Icons.check_circle_outline, color: Color(0xFF16A36A), size: 34),
                        const SizedBox(height: 8),
                        const Text('التطبيق يعمل بشكل طبيعي', textAlign: TextAlign.center),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        floatingActionButton: adminMode
            ? null
            : FloatingActionButton.small(
                tooltip: 'دخول الأدمن',
                backgroundColor: const Color(0xFF0878E8),
                foregroundColor: Colors.white,
                onPressed: _toggleAdmin,
                child: const Icon(Icons.lock_outline),
              ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.title, required this.value, required this.icon});
  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF353535),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF555555)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFF35E66B), size: 25),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 5),
            Text(value, style: const TextStyle(color: Color(0xFF35E66B), fontSize: 23, fontWeight: FontWeight.bold)),
          ],
        ),
      );
}
