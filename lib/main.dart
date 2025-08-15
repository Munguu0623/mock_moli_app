
import 'package:flutter/material.dart';

void main() {
  runApp(const CareerGuideApp());
}

class CareerGuideApp extends StatelessWidget {
  const CareerGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Мэргэжил Сонгох',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF2563EB),
        brightness: Brightness.light,
        textTheme: const TextTheme(
          headlineLarge: TextStyle(fontWeight: FontWeight.w800),
          headlineMedium: TextStyle(fontWeight: FontWeight.w700),
          titleLarge: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: const RootShell(),
    );
  }
}

/// --------------------------- Root Shell ---------------------------
class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;

  final _pages = const [
    HomeScreen(),
    MentorsScreen(),
    ChatScreen(),
    UniversitiesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Нүүр'),
          NavigationDestination(icon: Icon(Icons.group_outlined), selectedIcon: Icon(Icons.group), label: 'Ментор'),
          NavigationDestination(icon: Icon(Icons.forum_outlined), selectedIcon: Icon(Icons.forum), label: 'Чат'),
          NavigationDestination(icon: Icon(Icons.school_outlined), selectedIcon: Icon(Icons.school), label: 'Их сургууль'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Профайл'),
        ],
      ),
    );
  }
}

/// --------------------------- Home ---------------------------
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            title: const Text('Мэргэжил сонгоход чинь туслая!'),
            actions: [
              IconButton(
                tooltip: 'Хайх',
                onPressed: () => showSearch(context: context, delegate: CareerSearchDelegate()),
                icon: const Icon(Icons.search),
              ),
              IconButton(
                tooltip: 'Профайл',
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProfileScreen())),
                icon: const CircleAvatar(radius: 14, child: Icon(Icons.person, size: 16)),
              )
            ],
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                const _BannerCarousel(),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      Text('Топ мэргэжил', style: Theme.of(context).textTheme.titleLarge),
                      const Spacer(),
                      TextButton(
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CareersAllScreen())),
                        child: const Text('Бүгд'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                _TopCareersGrid(colors: colors),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BannerCarousel extends StatefulWidget {
  const _BannerCarousel();

  @override
  State<_BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<_BannerCarousel> {
  final _controller = PageController(viewportFraction: 0.92);
  int _page = 0;

  final _banners = const [
    _BannerSlide(
      title: 'Ирээдүйн Мэргэжил',
      subtitle: 'Өөрт тохирох мэргэжлээ олцгооё',
      emoji: '🚀',
      gradient: [Color(0xFF6366F1), Color(0xFF22D3EE)],
    ),
    _BannerSlide(
      title: 'Ментор уулзалт',
      subtitle: 'Салбар бүрийн экспертүүдтэй',
      emoji: '👩‍🏫',
      gradient: [Color(0xFF10B981), Color(0xFF60A5FA)],
    ),
    _BannerSlide(
      title: 'Чат & Видео дуудлага',
      subtitle: 'Тодорхой бус зүйлээ асуу',
      emoji: '💬',
      gradient: [Color(0xFFF59E0B), Color(0xFFEF4444)],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _controller,
            onPageChanged: (i) => setState(() => _page = i),
            itemCount: _banners.length,
            itemBuilder: (context, i) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0),
              child: _banners[i],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _banners.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              height: 6,
              width: _page == i ? 18 : 6,
              decoration: BoxDecoration(
                color: _page == i ? Theme.of(context).colorScheme.primary : Colors.grey.shade400,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
          ),
        )
      ],
    );
  }
}

class _BannerSlide extends StatelessWidget {
  final String title;
  final String subtitle;
  final String emoji;
  final List<Color> gradient;
  const _BannerSlide({required this.title, required this.subtitle, required this.emoji, required this.gradient});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: gradient),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -10,
              bottom: -12,
              child: Opacity(
                opacity: 0.2,
                child: Icon(Icons.school, size: 180, color: Colors.white),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(emoji, style: const TextStyle(fontSize: 32)),
                  const SizedBox(height: 8),
                  Text(title, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(subtitle, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopCareersGrid extends StatelessWidget {
  final ColorScheme colors;
  const _TopCareersGrid({required this.colors});

  @override
  Widget build(BuildContext context) {
    final careers = sampleCareers.take(8).toList();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: careers.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.4,
        ),
        itemBuilder: (context, i) {
          final c = careers[i];
          return InkWell(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CareerDetailScreen(career: c))),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [colors.primaryContainer, colors.tertiaryContainer]),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(backgroundColor: Colors.white, child: Text(c.emoji, style: const TextStyle(fontSize: 18))),
                      const Spacer(),
                      const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.white)
                    ],
                  ),
                  const Spacer(),
                  Text(c.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text('${c.cluster} • ₮${c.avgSalary}+', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class CareersAllScreen extends StatelessWidget {
  const CareersAllScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Бүх мэргэжил')),
      body: ListView.separated(
        itemCount: sampleCareers.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) {
          final c = sampleCareers[i];
          return ListTile(
            leading: CircleAvatar(child: Text(c.emoji)),
            title: Text(c.name),
            subtitle: Text('${c.cluster} • ₮${c.avgSalary}+'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CareerDetailScreen(career: c))),
          );
        },
      ),
    );
  }
}

class CareerDetailScreen extends StatelessWidget {
  final Career career;
  const CareerDetailScreen({super.key, required this.career});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(career.name)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MentorsScreen())),
        label: const Text('Ментор хайх'),
        icon: const Icon(Icons.group),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Row(
              children: [
                CircleAvatar(radius: 26, child: Text(career.emoji, style: const TextStyle(fontSize: 24))),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(career.name, style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 4),
                      Text('Салбар: ${career.cluster}'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _ChipWrap(title: 'Шаардлагатай ур чадвар', chips: career.skills),
            const SizedBox(height: 12),
            _ChipWrap(title: 'Ашиглах хэрэгсэл', chips: career.tools),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.paid),
              title: Text('Дундаж цалин: ₮${career.avgSalary}'),
              subtitle: const Text('Туршлага, компаниас хамаарч нэмэгдэнэ'),
            ),
            const SizedBox(height: 8),
            Text('Товч тайлбар', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(career.description),
          ],
        ),
      ),
    );
  }
}

class _ChipWrap extends StatelessWidget {
  final String title;
  final List<String> chips;
  const _ChipWrap({required this.title, required this.chips});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: chips.map((e) => Chip(label: Text(e))).toList(),
        ),
      ],
    );
  }
}

/// --------------------------- Mentors ---------------------------
class MentorsScreen extends StatefulWidget {
  const MentorsScreen({super.key});

  @override
  State<MentorsScreen> createState() => _MentorsScreenState();
}

class _MentorsScreenState extends State<MentorsScreen> {
  String _q = '';
  String _filterCluster = 'Бүгд';

  @override
  Widget build(BuildContext context) {
    final clusters = ['Бүгд', ...{for (var m in sampleMentors) m.cluster}];
    final filtered = sampleMentors.where((m) {
      final byQ = m.name.toLowerCase().contains(_q.toLowerCase()) || m.job.toLowerCase().contains(_q.toLowerCase());
      final byCluster = _filterCluster == 'Бүгд' || m.cluster == _filterCluster;
      return byQ && byCluster;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Менторууд'),
        actions: [
          IconButton(
            tooltip: 'Миний захиалгууд',
            onPressed: () {},
            icon: const Icon(Icons.event_available),
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Нэр, мэргэжил...'),
                    onChanged: (v) => setState(() => _q = v),
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: _filterCluster,
                  items: clusters.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                  onChanged: (v) => setState(() => _filterCluster = v ?? 'Бүгд'),
                )
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              padding: const EdgeInsets.all(12),
              itemBuilder: (context, i) {
                final m = filtered[i];
                return _MentorCard(m: m);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _MentorCard extends StatelessWidget {
  final Mentor m;
  const _MentorCard({required this.m});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      color: colors.surfaceContainerHighest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(radius: 28, child: Text(m.emoji, style: const TextStyle(fontSize: 24))),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m.name, style: Theme.of(context).textTheme.titleMedium),
                      Text(m.job, style: const TextStyle(color: Colors.black54)),
                      const SizedBox(height: 4),
                      Wrap(spacing: 6, children: m.tags.map((e) => Chip(label: Text(e), visualDensity: VisualDensity.compact)).toList()),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Row(children: [const Icon(Icons.star, color: Colors.amber, size: 18), Text(m.rating.toStringAsFixed(1))]),
                    const SizedBox(height: 4),
                    Text('${m.pricePerHour}₮/цаг', style: const TextStyle(fontWeight: FontWeight.w600)),
                  ],
                )
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => _BookingDialog(mentor: m),
                      );
                    },
                    icon: const Icon(Icons.event),
                    label: const Text('Цаг авах'),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filledTonal(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatRoomScreen(peerName: m.name, peerEmoji: m.emoji))),
                  icon: const Icon(Icons.chat_bubble),
                  tooltip: 'Чат',
                ),
                const SizedBox(width: 8),
                IconButton.filledTonal(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Видео дуудлагын UI (демо)')));
                  },
                  icon: const Icon(Icons.video_call),
                  tooltip: 'Видео',
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _BookingDialog extends StatefulWidget {
  final Mentor mentor;
  const _BookingDialog({required this.mentor});

  @override
  State<_BookingDialog> createState() => _BookingDialogState();
}

class _BookingDialogState extends State<_BookingDialog> {
  DateTime? _date;
  TimeOfDay? _time;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Цаг авах - ${widget.mentor.name}'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: Text(_date == null ? 'Огноо сонгох' : _date!.toString().substring(0, 10)),
            onTap: () async {
              final now = DateTime.now();
              final picked = await showDatePicker(context: context, firstDate: now, lastDate: now.add(const Duration(days: 60)), initialDate: now);
              if (picked != null) setState(() => _date = picked);
            },
          ),
          ListTile(
            leading: const Icon(Icons.access_time),
            title: Text(_time == null ? 'Цаг сонгох' : _time!.format(context)),
            onTap: () async {
              final picked = await showTimePicker(context: context, initialTime: TimeOfDay.now());
              if (picked != null) setState(() => _time = picked);
            },
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Болих')),
        FilledButton(
          onPressed: _date != null && _time != null
              ? () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Цаг авах хүсэлт илгээгдлээ (UI демо)')));
                }
              : null,
          child: const Text('Илгээх'),
        )
      ],
    );
  }
}

/// --------------------------- Chat ---------------------------
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Миний чатууд')),
      body: ListView(
        children: sampleMentors.take(6).map((m) {
          return ListTile(
            leading: CircleAvatar(child: Text(m.emoji)),
            title: Text(m.name),
            subtitle: const Text('Сүүлийн мессеж...'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatRoomScreen(peerName: m.name, peerEmoji: m.emoji))),
          );
        }).toList(),
      ),
    );
  }
}

class ChatRoomScreen extends StatefulWidget {
  final String peerName;
  final String peerEmoji;
  const ChatRoomScreen({super.key, required this.peerName, required this.peerEmoji});

  @override
  State<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends State<ChatRoomScreen> {
  final _controller = TextEditingController();
  final List<_Msg> _messages = [
    _Msg(text: 'Сайн байна уу! Ямар мэргэжлээр сонирхож байна?', isMe: false),
  ];

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_Msg(text: text, isMe: true));
      _controller.clear();
    });
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _messages.add(_Msg(text: 'Ойлголоо, илүү дэлгэрэнгүй тайлбарлаарай 😊', isMe: false));
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(children: [CircleAvatar(child: Text(widget.peerEmoji)), const SizedBox(width: 8), Text(widget.peerName)]),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.video_call))],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _messages.length,
              itemBuilder: (context, i) {
                final m = _messages[i];
                final align = m.isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start;
                final bg = m.isMe ? Theme.of(context).colorScheme.primaryContainer : Theme.of(context).colorScheme.surfaceVariant;
                return Column(
                  crossAxisAlignment: align,
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
                      child: Text(m.text),
                    )
                  ],
                );
              },
            ),
          ),
          SafeArea(
            child: Row(
              children: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.add_circle_outline)),
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(hintText: 'Мессеж бичих...', border: InputBorder.none),
                    onSubmitted: (_) => _send(),
                  ),
                ),
                IconButton(onPressed: _send, icon: const Icon(Icons.send))
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _Msg {
  final String text;
  final bool isMe;
  _Msg({required this.text, required this.isMe});
}

/// --------------------------- Universities (MN) ---------------------------
class UniversitiesScreen extends StatefulWidget {
  const UniversitiesScreen({super.key});

  @override
  State<UniversitiesScreen> createState() => _UniversitiesScreenState();
}

class _UniversitiesScreenState extends State<UniversitiesScreen> {
  String _q = '';
  @override
  Widget build(BuildContext context) {
    final filtered = mongolianUniversities.where((u) => u.name.toLowerCase().contains(_q.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Монголын Их сургуулиуд')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Сургуулийн нэр...'),
              onChanged: (v) => setState(() => _q = v),
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: filtered.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final u = filtered[i];
                return ListTile(
                  leading: CircleAvatar(child: Text(u.emoji)),
                  title: Text(u.name),
                  subtitle: Text(u.city),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => showModalBottomSheet(
                    context: context,
                    showDragHandle: true,
                    isScrollControlled: true,
                    builder: (_) => _UniversitySheet(u: u),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _UniversitySheet extends StatelessWidget {
  final University u;
  const _UniversitySheet({required this.u});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [CircleAvatar(child: Text(u.emoji)), const SizedBox(width: 8), Text(u.name, style: Theme.of(context).textTheme.titleLarge)]),
          const SizedBox(height: 8),
          Wrap(spacing: 8, children: [Chip(label: Text(u.type)), Chip(label: Text(u.city))]),
          const SizedBox(height: 8),
          const Text('Танилцуулга'),
          const SizedBox(height: 4),
          Text(u.description),
          const SizedBox(height: 12),
          ListTile(leading: const Icon(Icons.star), title: Text('Элсэгчдэд: ${u.highlight}')),
          const SizedBox(height: 8),
          FilledButton.icon(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.check), label: const Text('Хаах')),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

/// --------------------------- Profile (+Settings inside) ---------------------------
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Профайл')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              const CircleAvatar(radius: 32, child: Icon(Icons.person, size: 32)),
              const SizedBox(width: 12),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                Text('Сурагч', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                Text('Grade 9', style: TextStyle(color: Colors.black54)),
              ])
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 8),
          const Text('Тохиргоо', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          SwitchListTile(
            value: false,
            onChanged: (v) {},
            title: const Text('Хүүхдийн горим (аймшиггүй өнгө, хялбар текст)'),
            secondary: const Icon(Icons.child_friendly),
          ),
          SwitchListTile(
            value: true,
            onChanged: (v) {},
            title: const Text('Мэдэгдэл авах'),
            secondary: const Icon(Icons.notifications_active),
          ),
          ListTile(
            leading: const Icon(Icons.color_lens_outlined),
            title: const Text('Өнгөний схем'),
            subtitle: const Text('Гоё өнгөлөг, ойлгомжтой интерфэйс'),
            onTap: () => _showThemeSheet(context),
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: const Text('Нууцлал'),
            subtitle: const Text('Эцэг эхийн зөвшөөрлийн бодлого'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Гарах'),
            onTap: () {},
          )
        ],
      ),
    );
  }
}

void _showThemeSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    showDragHandle: true,
    builder: (_) => Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Өнгөний сонголт', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            children: const [
              _ColorDot(Color(0xFF2563EB)),
              _ColorDot(Color(0xFF16A34A)),
              _ColorDot(Color(0xFFF97316)),
              _ColorDot(Color(0xFF9333EA)),
              _ColorDot(Color(0xFFEF4444)),
            ],
          ),
          const SizedBox(height: 12),
        ],
      ),
    ),
  );
}

class _ColorDot extends StatelessWidget {
  final Color color;
  const _ColorDot(this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

/// --------------------------- Search ---------------------------
class CareerSearchDelegate extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) => [
        IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear))
      ];

  @override
  Widget? buildLeading(BuildContext context) => IconButton(
        onPressed: () => close(context, null),
        icon: const Icon(Icons.arrow_back),
      );

  @override
  Widget buildResults(BuildContext context) {
    final results = sampleCareers.where((c) => c.name.toLowerCase().contains(query.toLowerCase())).toList();
    return ListView(
      children: results
          .map((c) => ListTile(
                leading: CircleAvatar(child: Text(c.emoji)),
                title: Text(c.name),
                subtitle: Text(c.cluster),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CareerDetailScreen(career: c))),
              ))
          .toList(),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) => buildResults(context);
}

/// --------------------------- Data Models + Sample Data ---------------------------
class Career {
  final String name;
  final String cluster;
  final String emoji;
  final int avgSalary; // MNT (mock)
  final List<String> skills;
  final List<String> tools;
  final String description;
  const Career({
    required this.name,
    required this.cluster,
    required this.emoji,
    required this.avgSalary,
    required this.skills,
    required this.tools,
    required this.description,
  });
}

class Mentor {
  final String name;
  final String job;
  final String emoji;
  final String cluster;
  final double rating;
  final int pricePerHour;
  final List<String> tags;
  const Mentor({
    required this.name,
    required this.job,
    required this.emoji,
    required this.cluster,
    required this.rating,
    required this.pricePerHour,
    required this.tags,
  });
}

class University {
  final String name;
  final String city;
  final String type; // Төрийн/Хувийн
  final String emoji;
  final String description;
  final String highlight;
  const University({
    required this.name,
    required this.city,
    required this.type,
    required this.emoji,
    required this.description,
    required this.highlight,
  });
}

const sampleCareers = <Career>[
  Career(
    name: 'Программист (Software Engineer)',
    cluster: 'Мэдээллийн технологи',
    emoji: '👨‍💻',
    avgSalary: 3500000,
    skills: ['Алгоритм', 'Flutter', 'Java', 'Git'],
    tools: ['VS Code', 'GitHub', 'Android Studio'],
    description: 'Апп, вэб болон программ хангамж хөгжүүлэх мэргэжил. Асуудал шийдэх, багт ажиллах чадвар чухал.'
  ),
  Career(
    name: 'Эмч (General Practitioner)',
    cluster: 'Эрүүл мэнд',
    emoji: '🩺',
    avgSalary: 2500000,
    skills: ['Анатоми', 'Оношилгоо', 'Харилцаа'],
    tools: ['Стетоскоп', 'EMR систем'],
    description: 'Иргэдийн эрүүл мэндийг хамгаалж, оношилж эмчилдэг. Хариуцлага өндөр, тасралтгүй суралцана.'
  ),
  Career(
    name: 'Санхүүгийн шинжээч',
    cluster: 'Санхүү, Бизнес',
    emoji: '💹',
    avgSalary: 2000000,
    skills: ['Excel', 'Статистик', 'Тайлагнал'],
    tools: ['Excel', 'Power BI'],
    description: 'Компани, салбарын санхүүгийн үзүүлэлтүүдийг шинжилж, зөвлөмж гаргана.'
  ),
  Career(
    name: 'Багш',
    cluster: 'Боловсрол',
    emoji: '👩‍🏫',
    avgSalary: 1600000,
    skills: ['Сургалтын арга зүй', 'Харилцаа'],
    tools: ['Google Classroom', 'Projector'],
    description: 'Сурагчдад мэдлэг олгож, хөгжлийг дэмжинэ.'
  ),
  Career(
    name: 'Барилгын инженер',
    cluster: 'Инженер, Техник',
    emoji: '🏗️',
    avgSalary: 2400000,
    skills: ['АвтоКАД', 'Тооцоолол', 'Чанар'],
    tools: ['AutoCAD', 'Revit'],
    description: 'Барилга бүтээц төлөвлөх, хяналт хийх, төсөл хэрэгжүүлэх ажил эрхэлнэ.'
  ),
  Career(
    name: 'Хуульч',
    cluster: 'Хууль, Нийгэм',
    emoji: '⚖️',
    avgSalary: 2200000,
    skills: ['Хууль зүй', 'Анализ', 'Илтгэх'],
    tools: ['Lexis', 'Office'],
    description: 'Иргэд, байгууллагад хууль зүйн зөвлөгөө өгөх, төлөөлөх.'
  ),
  Career(
    name: 'Сувилагч',
    cluster: 'Эрүүл мэнд',
    emoji: '🧑‍⚕️',
    avgSalary: 1500000,
    skills: ['Асаргаа', 'Эмчилгээний тусламж', 'Тэвчээр'],
    tools: ['EMR', 'Эмнэлгийн хэрэгсэл'],
    description: 'Өвчтөнд өдөр тутмын эмчилгээ, асаргаа үзүүлдэг гол мэргэжилтэн.'
  ),
  Career(
    name: 'График дизайнер',
    cluster: 'Урлаг, Дизайн',
    emoji: '🎨',
    avgSalary: 1700000,
    skills: ['Дизайн бодлого', 'Typography'],
    tools: ['Figma', 'Adobe Illustrator'],
    description: 'Лого, постер, UI/UX зэрэг визуал контент бүтээнэ.'
  ),
];

const sampleMentors = <Mentor>[
  Mentor(name: 'Б. Тэмүлэн', job: 'Flutter хөгжүүлэгч', emoji: '🧑‍💻', cluster: 'Мэдээллийн технологи', rating: 4.9, pricePerHour: 50000, tags: ['Flutter', 'Career'] ),
  Mentor(name: 'С. Энхжин', job: 'Эрүүл мэндийн зөвлөх', emoji: '🩺', cluster: 'Эрүүл мэнд', rating: 4.7, pricePerHour: 45000, tags: ['Эмчлэх', 'Сургалт'] ),
  Mentor(name: 'Н. Амарбаясгалан', job: 'Санхүү шинжээч', emoji: '💼', cluster: 'Санхүү, Бизнес', rating: 4.8, pricePerHour: 40000, tags: ['Excel', 'Ажлын ярилцлага'] ),
  Mentor(name: 'Ч. Урангоо', job: 'График дизайнер', emoji: '🎨', cluster: 'Урлаг, Дизайн', rating: 4.6, pricePerHour: 35000, tags: ['Figma', 'Портфолио'] ),
  Mentor(name: 'Д. Мөнх-Эрдэнэ', job: 'Барилгын инженер', emoji: '🏗️', cluster: 'Инженер, Техник', rating: 4.5, pricePerHour: 38000, tags: ['AutoCAD', 'Карьер'] ),
  Mentor(name: 'О. Оюун', job: 'Хуульч', emoji: '⚖️', cluster: 'Хууль, Нийгэм', rating: 4.7, pricePerHour: 52000, tags: ['Илтгэх', 'Баримт бичиг'] ),
];

const mongolianUniversities = <University>[
  University(
    name: 'Монгол Улсын Их Сургууль (МУИС)',
    city: 'Улаанбаатар',
    type: 'Төрийн',
    emoji: '🎓',
    description: 'Судалгаа, академик чиглэлээр тэргүүлэгч их сургууль.',
    highlight: 'Өргөн сонгон суралцах боломж'
  ),
  University(
    name: 'Шинжлэх Ухаан, Технологийн Их Сургууль (ШУТИС)',
    city: 'Улаанбаатар',
    type: 'Төрийн',
    emoji: '🛠️',
    description: 'Инженер, технологийн чиглэлээр мэргэшсэн.',
    highlight: 'Инженерийн мэргэжлүүд хүчтэй'
  ),
  University(
    name: 'АШУҮИС',
    city: 'Улаанбаатар',
    type: 'Төрийн',
    emoji: '🧬',
    description: 'Эрүүл мэндийн боловсрол, судалгаанд төвлөрсөн.',
    highlight: 'Эмнэлзүйн дадлага сайтай'
  ),
  University(
    name: 'СЭЗИС',
    city: 'Улаанбаатар',
    type: 'Хувийн',
    emoji: '💼',
    description: 'Санхүү, эдийн засаг, бизнесийн чиглэлээр дагнасан.',
    highlight: 'Салбар холбоос сайн'
  ),
  University(
    name: 'ХУИС',
    city: 'Улаанбаатар',
    type: 'Хувийн',
    emoji: '📚',
    description: 'Хүмүүнлэг, хууль, бизнесийн чиглэлүүд.',
    highlight: 'Олон улсын түншлэл'
  ),
];
