import 'package:flutter/material.dart';

void main() => runApp(const NexaApp());

const ink = Color(0xFF101828);
const navy = Color(0xFF17243A);
const teal = Color(0xFF18A999);
const muted = Color(0xFF667085);
const canvas = Color(0xFFF5F7FA);

class NexaApp extends StatelessWidget {
  const NexaApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'NEXA',
    theme: ThemeData(useMaterial3: true, scaffoldBackgroundColor: canvas,
      colorScheme: ColorScheme.fromSeed(seedColor: teal)),
    home: const Directionality(textDirection: TextDirection.rtl, child: Shell()),
  );
}

class Shell extends StatefulWidget {
  const Shell({super.key});
  @override State<Shell> createState() => _ShellState();
}
class _ShellState extends State<Shell> {
  int index = 0;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: IndexedStack(index: index, children: const [
      HomePage(), AssistantPage(), ActivityPage(), AccountPage()
    ])),
    bottomNavigationBar: NavigationBar(
      selectedIndex: index, onDestinationSelected: (v) => setState(() => index = v),
      backgroundColor: Colors.white, indicatorColor: teal.withOpacity(.13),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
        NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), selectedIcon: Icon(Icons.auto_awesome), label: 'NEXA'),
        NavigationDestination(icon: Icon(Icons.history), label: 'نشاطي'),
        NavigationDestination(icon: Icon(Icons.person_outline), label: 'حسابي'),
      ],
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(20, 15, 20, 28), children: [
    Row(children: [
      Container(width: 46, height: 46, decoration: BoxDecoration(color: navy, borderRadius: BorderRadius.circular(15)),
        child: const Icon(Icons.all_inclusive_rounded, color: teal, size: 29)),
      const SizedBox(width: 11),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('NEXA', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900, color: ink, letterSpacing: 1.2)),
        Text('مساعدك الذكي للحياة اليومية', style: TextStyle(fontSize: 11, color: muted)),
      ])),
      IconButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('التنبيهات قريباً'))),
        icon: const Icon(Icons.notifications_none_rounded, color: ink)),
    ]),
    const SizedBox(height: 25),
    Container(padding: const EdgeInsets.all(21), decoration: BoxDecoration(
      gradient: const LinearGradient(colors: [navy, Color(0xFF294766)], begin: Alignment.topRight, end: Alignment.bottomLeft),
      borderRadius: BorderRadius.circular(25), boxShadow: [BoxShadow(color: navy.withOpacity(.15), blurRadius: 22, offset: const Offset(0, 9))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
          decoration: BoxDecoration(color: Colors.white.withOpacity(.12), borderRadius: BorderRadius.circular(30)),
          child: const Text('SMART ASSISTANT', style: TextStyle(color: Color(0xFF9CE8DC), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: .7))),
        const SizedBox(height: 16),
        const Text('خلّ مشكلتك\nعلينا.', style: TextStyle(color: Colors.white, fontSize: 31, height: 1.2, fontWeight: FontWeight.w900)),
        const SizedBox(height: 9),
        const Text('اشرح شنو تحتاج، وNEXA يرتّبلك الخطوات ويجهزلك النتيجة.', style: TextStyle(color: Color(0xFFD4DCE6), fontSize: 13, height: 1.6)),
        const SizedBox(height: 18),
        SizedBox(width: double.infinity, child: FilledButton.icon(
          style: FilledButton.styleFrom(backgroundColor: teal, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AssistantPage())),
          icon: const Icon(Icons.arrow_back_rounded), label: const Text('ابدأ ويا NEXA', style: TextStyle(fontWeight: FontWeight.bold)))),
      ]),
    ),
    const SizedBox(height: 27),
    const Text('شنو نكدر ننجزلك؟', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: ink)),
    const SizedBox(height: 5),
    const Text('اختار خدمة حتى نبدأ بمشكلتك', style: TextStyle(fontSize: 12, color: muted)),
    const SizedBox(height: 14),
    GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 2,
      crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.18,
      children: const [
        ServiceCard(icon: Icons.document_scanner_outlined, title: 'افهم مستند', desc: 'شرح الأوراق والمحتوى', color: Color(0xFF3977D5), prompt: 'أريد أفهم مستند عندي.'),
        ServiceCard(icon: Icons.edit_note_rounded, title: 'جهّز طلب', desc: 'صياغة طلب أو اعتراض', color: Color(0xFF8A61C2), prompt: 'أريد أجهز طلب رسمي.'),
        ServiceCard(icon: Icons.receipt_long_outlined, title: 'حلّل فاتورة', desc: 'فهم البنود والمبالغ', color: Color(0xFFDC8A35), prompt: 'أريد تحليل فاتورة.'),
        ServiceCard(icon: Icons.lightbulb_outline_rounded, title: 'حل مشكلة', desc: 'رتّبلي الحل خطوة بخطوة', color: teal, prompt: 'عندي مشكلة وأريد حل.'),
      ]),
    const SizedBox(height: 20),
    Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE7ECF2))),
      child: const Row(children: [
        Icon(Icons.lock_outline_rounded, color: teal, size: 23), SizedBox(width: 11),
        Expanded(child: Text('نسخة تجريبية: لا تدخل أرقام بطاقات أو كلمات مرور أو بيانات شديدة الحساسية.', style: TextStyle(color: muted, fontSize: 11, height: 1.5))),
      ])),
    const SizedBox(height: 13),
    const Center(child: Text('NEXA • Prototype 0.2', style: TextStyle(color: Color(0xFF98A2B3), fontSize: 10))),
  ]);
}

class ServiceCard extends StatelessWidget {
  final IconData icon; final String title, desc, prompt; final Color color;
  const ServiceCard({super.key, required this.icon, required this.title, required this.desc, required this.color, required this.prompt});
  @override
  Widget build(BuildContext context) => Material(color: Colors.white, borderRadius: BorderRadius.circular(19),
    child: InkWell(borderRadius: BorderRadius.circular(19),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AssistantPage(initialText: prompt))),
      child: Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(borderRadius: BorderRadius.circular(19), border: Border.all(color: const Color(0xFFE7ECF2))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(width: 39, height: 39, decoration: BoxDecoration(color: color.withOpacity(.11), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color, size: 21)),
          const SizedBox(height: 11), Text(title, style: const TextStyle(color: ink, fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 4), Text(desc, style: const TextStyle(color: muted, fontSize: 10)),
        ]))));
}

class AssistantPage extends StatefulWidget {
  final String? initialText;
  const AssistantPage({super.key, this.initialText});
  @override State<AssistantPage> createState() => _AssistantPageState();
}
class _AssistantPageState extends State<AssistantPage> {
  final input = TextEditingController();
  final scroll = ScrollController();
  final List<Map<String, String>> messages = [];
  bool busy = false;
  @override void initState() { super.initState(); input.text = widget.initialText ?? ''; }
  @override void dispose() { input.dispose(); scroll.dispose(); super.dispose(); }

  void send() {
    final text = input.text.trim(); if (text.isEmpty || busy) return;
    setState(() { messages.add({'role':'user','text':text}); busy = true; input.clear(); });
    Future.delayed(const Duration(milliseconds: 650), () {
      if (!mounted) return;
      setState(() {
        messages.add({'role':'assistant','text':'استلمت طلبك.\\n\\nحتى أساعدك بشكل دقيق، اكتبلي التفاصيل الأساسية: شنو الموضوع؟ شنو النتيجة اللي تريد توصللها؟ وهل عندك مستند أو معلومات إضافية؟\\n\\nملاحظة: هذا رد تجريبي محلي، وربط الذكاء الاصطناعي الحقيقي راح يكون بالمرحلة القادمة.'});
        busy = false;
      });
      if (scroll.hasClients) scroll.animateTo(scroll.position.maxScrollExtent + 180, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(backgroundColor: canvas,
    appBar: AppBar(title: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('NEXA', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
      Text('مساعدك الذكي', style: TextStyle(fontSize: 10, color: muted)),
    ]), leading: IconButton(icon: const Icon(Icons.arrow_forward), onPressed: () => Navigator.maybePop(context))),
    body: Column(children: [
      Expanded(child: messages.isEmpty
        ? Center(child: Padding(padding: const EdgeInsets.all(28), child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 66, height: 66, decoration: BoxDecoration(color: teal.withOpacity(.12), borderRadius: BorderRadius.circular(22)), child: const Icon(Icons.auto_awesome, color: teal, size: 32)),
            const SizedBox(height: 17), const Text('احچيلي شنو تحتاج', style: TextStyle(color: ink, fontSize: 20, fontWeight: FontWeight.w900)),
            const SizedBox(height: 8), const Text('اشرح المشكلة بكلامك العادي. نرتّبها سوه خطوة بخطوة.', textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 12, height: 1.6)),
          ])))
        : ListView.builder(controller: scroll, padding: const EdgeInsets.all(16), itemCount: messages.length + (busy ? 1 : 0), itemBuilder: (context, i) {
            if (i == messages.length) return const Align(alignment: Alignment.centerRight, child: Padding(padding: EdgeInsets.all(12), child: SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: teal))));
            final m = messages[i]; final user = m['role'] == 'user';
            return Align(alignment: user ? Alignment.centerLeft : Alignment.centerRight, child: Container(
              constraints: const BoxConstraints(maxWidth: 310), margin: const EdgeInsets.only(bottom: 11), padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: user ? navy : Colors.white, borderRadius: BorderRadius.circular(17), border: user ? null : Border.all(color: const Color(0xFFE7ECF2))),
              child: Text(m['text']!, style: TextStyle(color: user ? Colors.white : ink, height: 1.6, fontSize: 13))));
          })),
      Container(color: Colors.white, padding: const EdgeInsets.fromLTRB(13, 10, 13, 14), child: Row(children: [
        Expanded(child: TextField(controller: input, minLines: 1, maxLines: 4, decoration: InputDecoration(hintText: 'اكتب مشكلتك هنا...', filled: true, fillColor: canvas, border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none), contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13)))),
        const SizedBox(width: 8), IconButton.filled(onPressed: send, style: IconButton.styleFrom(backgroundColor: teal, foregroundColor: Colors.white, fixedSize: const Size(49,49)), icon: const Icon(Icons.arrow_upward_rounded)),
      ])),
    ]));
}

class ActivityPage extends StatelessWidget {
  const ActivityPage({super.key});
  @override Widget build(BuildContext context) => const EmptyPage(icon: Icons.history, title: 'نشاطك راح يظهر هنا', body: 'طلباتك ونتائجك السابقة راح تنحفظ هنا بعد تفعيل الحساب والتخزين.');
}
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});
  @override Widget build(BuildContext context) => const EmptyPage(icon: Icons.person_outline, title: 'حساب NEXA', body: 'إعدادات الحساب والخصوصية راح تتوفر بالإصدار القادم.');
}
class EmptyPage extends StatelessWidget {
  final IconData icon; final String title, body;
  const EmptyPage({super.key, required this.icon, required this.title, required this.body});
  @override Widget build(BuildContext context) => Center(child: Padding(padding: const EdgeInsets.all(30), child: Column(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, color: teal, size: 52), const SizedBox(height: 15),
    Text(title, style: const TextStyle(color: ink, fontWeight: FontWeight.w900, fontSize: 19)),
    const SizedBox(height: 7), Text(body, textAlign: TextAlign.center, style: const TextStyle(color: muted, height: 1.6, fontSize: 12)),
  ])));
}
