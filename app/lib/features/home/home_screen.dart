import 'package:flutter/material.dart';
import 'package:characters/characters.dart';

const _green = Color(0xFF087F5B);

class _Chat {
  _Chat(this.name, this.message, this.time, this.color, {this.unread = 0, this.online = false, this.verified = false});
  final String name;
  String message;
  String time;
  final Color color;
  int unread;
  final bool online;
  final bool verified;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;
  String _filter = 'الكل';
  String _query = '';
  final _search = TextEditingController();
  final List<_Chat> _chats = [
    _Chat('أحمد محمد', 'تمام، أشوفك باچر إن شاء الله', '10:42', const Color(0xFF347D9B), unread: 2, online: true),
    _Chat('مجموعة الأصدقاء', 'علي: وصلت الصور؟', '09:58', const Color(0xFF9A6B39), unread: 5),
    _Chat('سارة', 'شكراً جزيلاً 🌹', 'أمس', const Color(0xFFB46D8C), online: true),
    _Chat('قناة أخبار ميسان', 'آخر الأخبار المحلية لهذا اليوم', 'أمس', const Color(0xFF16856D), verified: true),
    _Chat('حيدر كريم', 'أرسل ملفاً', 'الثلاثاء', const Color(0xFF7568A8)),
    _Chat('قناة عراقي الرسمية', 'أهلاً بكم في مجتمع عراقي', 'الاثنين', const Color(0xFFB18A36), verified: true),
  ];

  @override
  void dispose() { _search.dispose(); super.dispose(); }

  List<_Chat> get _visibleChats {
    return _chats.where((c) {
      final matches = c.name.contains(_query) || c.message.contains(_query);
      final type = _filter == 'الكل' || (_filter == 'غير مقروءة' && c.unread > 0) || (_filter == 'شخصية' && !c.name.contains('قناة') && !c.name.contains('مجموعة')) || (_filter == 'مجموعات' && c.name.contains('مجموعة')) || (_filter == 'قنوات' && c.name.contains('قناة'));
      return matches && type;
    }).toList();
  }

  void _newChat() {
    final name = TextEditingController();
    showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.white, builder: (ctx) => Padding(
      padding: EdgeInsets.only(left: 20, right: 20, top: 22, bottom: MediaQuery.of(ctx).viewInsets.bottom + 24),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('محادثة جديدة', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        TextField(controller: name, autofocus: true, decoration: const InputDecoration(prefixIcon: Icon(Icons.alternate_email), labelText: 'اسم المستخدم أو الاسم', hintText: '@username', border: OutlineInputBorder())),
        const SizedBox(height: 14),
        SizedBox(width: double.infinity, child: FilledButton(onPressed: () {
          final n = name.text.trim().replaceFirst('@', '');
          if (n.isEmpty) return;
          setState(() { _chats.insert(0, _Chat(n.startsWith('@') ? n : '@$n', 'ابدأ محادثتك الآن', 'الآن', const Color(0xFF4D8C76), online: true)); _tab = 0; _filter = 'الكل'; });
          Navigator.pop(ctx);
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('أُنشئت محادثة تجريبية على هذا الجهاز')));
        }, child: const Text('إنشاء محادثة'))),
      ]),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final titles = ['المحادثات', 'جهات الاتصال', 'المكالمات', 'الإعدادات'];
    return Scaffold(
      appBar: AppBar(toolbarHeight: 68, titleSpacing: 16, title: Row(children: [
        Container(width: 42, height: 42, decoration: BoxDecoration(color: _green, borderRadius: BorderRadius.circular(14)), child: const Center(child: Text('ع', style: TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.w900)))),
        const SizedBox(width: 10), const Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [Text('عراقي', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 21, height: 1.1)), Text('IRAQI • تواصل يجمعنا', style: TextStyle(fontSize: 10, color: _green, letterSpacing: .5))]),
      ]), actions: [IconButton(onPressed: () => setState(() => _tab = 3), icon: const Icon(Icons.qr_code_scanner_rounded)), const SizedBox(width: 4)]),
      body: IndexedStack(index: _tab, children: [
        _chatsPage(), _contactsPage(), _callsPage(), _settingsPage(),
      ]),
      floatingActionButton: _tab == 0 ? FloatingActionButton(onPressed: _newChat, backgroundColor: _green, foregroundColor: Colors.white, child: const Icon(Icons.edit_rounded)) : null,
      bottomNavigationBar: NavigationBar(height: 68, selectedIndex: _tab, onDestinationSelected: (i) => setState(() => _tab = i), destinations: const [
        NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble), label: 'المحادثات'),
        NavigationDestination(icon: Icon(Icons.people_outline), selectedIcon: Icon(Icons.people), label: 'جهات الاتصال'),
        NavigationDestination(icon: Icon(Icons.call_outlined), selectedIcon: Icon(Icons.call), label: 'المكالمات'),
        NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'الإعدادات'),
      ]),
    );
  }

  Widget _chatsPage() => Column(children: [
    Padding(padding: const EdgeInsets.fromLTRB(16, 8, 16, 10), child: TextField(controller: _search, onChanged: (v) => setState(() => _query = v.trim()), decoration: InputDecoration(hintText: 'بحث عن أشخاص أو محادثات', prefixIcon: const Icon(Icons.search), filled: true, fillColor: Colors.white, contentPadding: EdgeInsets.zero, border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none)))),
    SizedBox(height: 43, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 12), children: ['الكل', 'غير مقروءة', 'شخصية', 'مجموعات', 'قنوات'].map((f) => Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: ChoiceChip(label: Text(f), selected: _filter == f, onSelected: (_) => setState(() => _filter = f), selectedColor: const Color(0xFFD8EEE5), labelStyle: TextStyle(color: _filter == f ? _green : Colors.black87, fontWeight: FontWeight.w600)))).toList())),
    const SizedBox(height: 8),
    Expanded(child: _visibleChats.isEmpty ? const Center(child: Text('ماكو نتائج مطابقة')) : ListView.separated(itemCount: _visibleChats.length, separatorBuilder: (_, __) => const Divider(height: 1, indent: 84, endIndent: 14), itemBuilder: (ctx, i) {
      final c = _visibleChats[i];
      return ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5), leading: Stack(children: [CircleAvatar(radius: 27, backgroundColor: c.color, child: Text(c.name.characters.first, style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold))), if (c.online) Positioned(left: 0, bottom: 0, child: Container(width: 13, height: 13, decoration: BoxDecoration(color: const Color(0xFF2DBD76), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2))))]), title: Row(children: [Flexible(child: Text(c.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700))), if (c.verified) const Padding(padding: EdgeInsets.only(right: 4), child: Icon(Icons.verified, size: 15, color: _green))]), subtitle: Padding(padding: const EdgeInsets.only(top: 5), child: Text(c.message, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: c.unread > 0 ? Colors.black87 : Colors.grey[600]))), trailing: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [Text(c.time, style: TextStyle(fontSize: 11, color: c.unread > 0 ? _green : Colors.grey)), const SizedBox(height: 6), if (c.unread > 0) Container(padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3), decoration: const BoxDecoration(color: _green, shape: BoxShape.circle), child: Text('${c.unread}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))) ]), onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => _ChatPage(chat: c, onSend: (m) => setState(() { c.message = m; c.time = 'الآن'; c.unread = 0; _chats.remove(c); _chats.insert(0, c); })))));
    })),
  ]);

  Widget _contactsPage() => ListView(children: [const Padding(padding: EdgeInsets.all(18), child: Text('تواصل مع أصدقائك عبر اسم المستخدم', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))), ...['أحمد محمد', 'سارة', 'حيدر كريم', 'مصطفى علي'].map((n) => ListTile(leading: CircleAvatar(backgroundColor: _green.withOpacity(.12), child: const Icon(Icons.person, color: _green)), title: Text(n), subtitle: Text('@${n.replaceAll(' ', '').toLowerCase()}'), trailing: const Icon(Icons.chat_bubble_outline), onTap: _newChat))]);

  Widget _callsPage() => ListView(padding: const EdgeInsets.all(16), children: [const Text('المكالمات', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)), const SizedBox(height: 12), ...['أحمد محمد', 'سارة'].map((n) => ListTile(leading: const CircleAvatar(child: Icon(Icons.person)), title: Text(n), subtitle: const Text('لا توجد مكالمات فعلية في النسخة التجريبية'), trailing: const Icon(Icons.call_outlined))) ]);

  Widget _settingsPage() => ListView(padding: const EdgeInsets.all(16), children: [Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: _green, borderRadius: BorderRadius.circular(20)), child: const Row(children: [CircleAvatar(radius: 27, backgroundColor: Colors.white, child: Icon(Icons.person, color: _green, size: 30)), SizedBox(width: 12), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('مستخدم تجريبي', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)), Text('@iraqi_user', style: TextStyle(color: Colors.white70))])])), const SizedBox(height: 12), _setting(Icons.person_outline, 'تعديل الملف الشخصي'), _setting(Icons.lock_outline, 'الخصوصية والأمان'), _setting(Icons.devices, 'الأجهزة'), _setting(Icons.notifications_none, 'الإشعارات'), _setting(Icons.language, 'اللغة'), _setting(Icons.info_outline, 'حول عراقي • إصدار تجريبي 0.2')]);

  Widget _setting(IconData icon, String title) => ListTile(leading: Icon(icon, color: _green), title: Text(title), trailing: const Icon(Icons.chevron_left));
}

class _ChatPage extends StatefulWidget {
  const _ChatPage({required this.chat, required this.onSend});
  final _Chat chat;
  final ValueChanged<String> onSend;
  @override
  State<_ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<_ChatPage> {
  final _controller = TextEditingController();
  final List<String> _messages = [];
  @override
  void dispose() { _controller.dispose(); super.dispose(); }
  void _send() { final value = _controller.text.trim(); if (value.isEmpty) return; setState(() => _messages.add(value)); widget.onSend(value); _controller.clear(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Row(children: [CircleAvatar(backgroundColor: widget.chat.color, child: Text(widget.chat.name.characters.first, style: const TextStyle(color: Colors.white))), const SizedBox(width: 10), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(widget.chat.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)), Text(widget.chat.online ? 'متصل الآن' : 'آخر ظهور مؤخراً', style: const TextStyle(fontSize: 11, color: _green))])]), actions: [IconButton(onPressed: () => _demoNotice(context), icon: const Icon(Icons.call_outlined)), IconButton(onPressed: () => _demoNotice(context), icon: const Icon(Icons.more_vert))]),
    body: Container(decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFF1F6F2), Color(0xFFE9F1EC)])), child: Column(children: [Expanded(child: ListView(padding: const EdgeInsets.all(16), children: [Center(child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Colors.white.withOpacity(.8), borderRadius: BorderRadius.circular(20)), child: const Text('اليوم', style: TextStyle(fontSize: 11, color: Colors.grey)))), const SizedBox(height: 12), _bubble(widget.chat.message, false), ..._messages.map((m) => _bubble(m, true))])), Container(color: Colors.white, padding: const EdgeInsets.fromLTRB(10, 8, 10, 12), child: Row(children: [IconButton(onPressed: () => _demoNotice(context), icon: const Icon(Icons.attach_file, color: _green)), Expanded(child: TextField(controller: _controller, minLines: 1, maxLines: 4, textInputAction: TextInputAction.send, onSubmitted: (_) => _send(), decoration: InputDecoration(hintText: 'اكتب رسالة...', filled: true, fillColor: const Color(0xFFF2F4F3), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none)))), const SizedBox(width: 6), CircleAvatar(backgroundColor: _green, child: IconButton(onPressed: _send, icon: const Icon(Icons.send_rounded, color: Colors.white, size: 19))) ]))])),
  );
  Widget _bubble(String text, bool mine) => Align(alignment: mine ? Alignment.centerLeft : Alignment.centerRight, child: Container(margin: const EdgeInsets.only(bottom: 9), padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10), constraints: const BoxConstraints(maxWidth: 290), decoration: BoxDecoration(color: mine ? const Color(0xFFD8F1E3) : Colors.white, borderRadius: BorderRadius.circular(16)), child: Text(text, style: const TextStyle(fontSize: 15))));
  void _demoNotice(BuildContext context) => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('هذه الميزة ستُفعّل عند ربط الخادم في المرحلة التالية')));
}
