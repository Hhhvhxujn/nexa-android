import 'package:flutter/material.dart';

void main() => runApp(const NexaApp());

const navy = Color(0xFF17243A);
const teal = Color(0xFF18A999);
const ink = Color(0xFF101828);
const canvas = Color(0xFFF5F7FA);

class NexaApp extends StatelessWidget {
  const NexaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NEXA',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        colorScheme: ColorScheme.fromSeed(seedColor: teal),
        fontFamily: 'Arial',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomePage(),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;

  final services = [
    ['فهم المستندات', Icons.description_outlined],
    ['حل المشاكل', Icons.lightbulb_outline],
    ['تحليل الفواتير', Icons.receipt_long_outlined],
    ['كتابة الطلبات', Icons.edit_document],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text('NEXA',
            style: TextStyle(fontWeight: FontWeight.bold)),
        actions: const [
          Padding(
            padding: EdgeInsets.all(14),
            child: Icon(Icons.notifications_none),
          )
        ],
      ),
      body: IndexedStack(
        index: index,
        children: [
          home(),
          const ChatPage(),
          const Center(child: Text('نشاطك سيظهر هنا')),
          const Center(child: Text('حسابك الشخصي')),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (v) => setState(() => index = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.smart_toy_outlined), label: 'المساعد'),
          NavigationDestination(icon: Icon(Icons.history), label: 'النشاط'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'حسابي'),
        ],
      ),
    );
  }

  Widget home() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: navy,
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('أهلاً بك في NEXA',
                  style: TextStyle(color: Colors.white, fontSize: 23,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              Text('مساعدك الذكي لإنجاز وفهم أمورك اليومية.',
                  style: TextStyle(color: Colors.white70, fontSize: 15)),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const Text('شنو تحتاج اليوم؟',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold,
                color: ink)),
        const SizedBox(height: 15),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: services.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.15,
          ),
          itemBuilder: (context, i) {
            return InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () => setState(() => index = 1),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.black12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(services[i][1] as IconData,
                        size: 34, color: teal),
                    const SizedBox(height: 12),
                    Text(services[i][0] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15)),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 25),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: teal,
            padding: const EdgeInsets.all(17),
          ),
          onPressed: () => setState(() => index = 1),
          icon: const Icon(Icons.chat),
          label: const Text('ابدأ محادثة مع NEXA'),
        ),
      ],
    );
  }
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final controller = TextEditingController();
  final messages = <String>[];

  void send() {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    setState(() {
      messages.add(value);
      messages.add('وصلني طلبك. هذه نسخة تجريبية من NEXA، وسيتم تطوير المساعد الذكي لاحقاً.');
    });
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(18),
          child: Text('مساعد NEXA',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: messages.length,
            itemBuilder: (context, i) => Align(
              alignment: i.isEven
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 6),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: i.isEven ? Colors.white : const Color(0xFFDDF5EF),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(messages[i]),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: 'اكتب مشكلتك هنا...',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: send,
                icon: const Icon(Icons.send, color: teal),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
