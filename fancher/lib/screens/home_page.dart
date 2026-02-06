import 'package:flutter/material.dart';
import '../models/activity.dart';
import '../widgets/event_card.dart';
import '../widgets/group_ride_card.dart';
import '../models/ride_post.dart';
import 'create_ride_page.dart';

/// Home page showing search, category toggles, trending tags and a list
/// of upcoming K-pop events.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

enum HomeCategory { upcoming, group, weekly }

class _HomePageState extends State<HomePage> {
  HomeCategory _category = HomeCategory.upcoming;
  String _search = '';
  String _tag = '全部';

  static final List<Activity> sampleActivities = Activity.sampleActivities;

  late List<RidePost> _rides;

  @override
  void initState() {
    super.initState();
    _rides = [
      const RidePost(
        id: '1',
        concert: 'BORN PINK World Tour',
        hostName: 'BLINK_Amy',
        currentPeople: 2,
        totalPeople: 4,
        tripType: TripType.go,
        groupTag: 'BLACKPINK',
        from: '台中',
        to: '台北小巨蛋',
        dateTime: '2月15日 14:00',
        avatarUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
      ),
      const RidePost(
        id: '2',
        concert: 'BORN PINK World Tour',
        hostName: 'Pink_Forever',
        currentPeople: 1,
        totalPeople: 4,
        tripType: TripType.back,
        groupTag: 'BLACKPINK',
        from: '台北小巨蛋',
        to: '台中',
        dateTime: '2月15日 23:00',
        avatarUrl: 'https://randomuser.me/api/portraits/women/65.jpg',
      ),
      const RidePost(
        id: '3',
        concert: 'THE DREAM SHOW 3',
        hostName: 'NCTzen_Lin',
        currentPeople: 3,
        totalPeople: 5,
        tripType: TripType.go,
        groupTag: 'NCT DREAM',
        from: '台北',
        to: '高雄巨蛋',
        dateTime: '2月22日 10:00',
        avatarUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _applyFilters(sampleActivities);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            const SizedBox(height: 16),
            _buildSearch(),
            const SizedBox(height: 12),

            // ✅ 分類切換（同一頁切換內容）
            _buildCategoryRow(),

            const SizedBox(height: 20),

            // ✅ 熱門標籤只在「近期活動」顯示
            if (_category == HomeCategory.upcoming) ...[
              _buildTrending(context),
              const SizedBox(height: 24),
            ] else ...[
              const SizedBox(height: 12),
            ],

            // ✅ 不同分類顯示不同 UI 區塊
            _buildCategoryBody(context, filtered),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'fancher',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: Colors.purple,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '發現精彩 K-pop 活動',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildSearch() {
    return TextField(
      onChanged: (v) => setState(() => _search = v.trim()),
      decoration: InputDecoration(
        hintText: '搜尋活動、團體…',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
      ),
    );
  }

  /// ✅ segmented control
  Widget _buildCategoryRow() {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.purple.withOpacity(0.12)),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildCategoryButton(
              label: '近期活動',
              selected: _category == HomeCategory.upcoming,
              onTap: () => setState(() => _category = HomeCategory.upcoming),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _buildCategoryButton(
              label: '拼車活動',
              selected: _category == HomeCategory.group,
              onTap: () => setState(() => _category = HomeCategory.group),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _buildCategoryButton(
              label: '本週大事件',
              selected: _category == HomeCategory.weekly,
              onTap: () => setState(() => _category = HomeCategory.weekly),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryButton({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            gradient: selected
                ? const LinearGradient(
              colors: [
                Color(0xFF8E2DE2),
                Color(0xFF4A00E0),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
                : null,
            color: selected ? null : Colors.white,
            boxShadow: selected
                ? [
              BoxShadow(
                color: Colors.purple.withOpacity(0.25),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ]
                : [],
          ),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: selected ? Colors.white : Colors.purple,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTrending(BuildContext context) {
    final tags = [
      '全部',
      'BLACKPINK',
      'BTS',
      'TWICE',
      'NCT DREAM',
      'ENHYPEN',
      'aespa',
      'Stray Kids',
      'IVE',
      'NewJeans',
      'LE SSERAFIM',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.local_fire_department, color: Colors.purple),
            const SizedBox(width: 4),
            Text(
              '熱門標籤',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final t in tags)
              ChoiceChip(
                label: Text(t),
                selected: _tag == t,
                selectedColor: Colors.purple.withOpacity(0.15),
                backgroundColor: const Color(0xFFF3EFFF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                onSelected: (_) => setState(() => _tag = t),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryBody(BuildContext context, List<Activity> filtered) {
    switch (_category) {
      case HomeCategory.upcoming:
        return _buildUpcomingSection(context, filtered);
      case HomeCategory.group:
        return _buildGroupTicketSection(context);
      case HomeCategory.weekly:
        return _buildWeeklyHighlightsSection(context);
    }
  }

  Widget _buildUpcomingSection(BuildContext context, List<Activity> filtered) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '即將舉行',
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Column(
          children: [
            for (final activity in filtered) EventCard(activity: activity),
          ],
        ),
      ],
    );
  }

  /// ✅ 只在拼車分類顯示的長條按鈕
  Widget _buildCreateRideButton(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.22),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CreateRidePage()),
            );

            if (!mounted) return;
            if (result is! RidePost) return;

            setState(() {
              // 來回：拆兩筆（去程 + 回程）
              if (result.tripType == TripType.roundTrip) {
                _rides.insert(
                  0,
                  RidePost(
                    id: '${result.id}_go',
                    concert: result.concert,
                    hostName: result.hostName,
                    currentPeople: result.currentPeople,
                    totalPeople: result.totalPeople,
                    tripType: TripType.go,
                    groupTag: result.groupTag,
                    from: result.from,
                    to: result.to,
                    dateTime: result.dateTime,
                    avatarUrl: result.avatarUrl,
                  ),
                );
                _rides.insert(
                  0,
                  RidePost(
                    id: '${result.id}_back',
                    concert: result.concert,
                    hostName: result.hostName,
                    currentPeople: result.currentPeople,
                    totalPeople: result.totalPeople,
                    tripType: TripType.back,
                    groupTag: result.groupTag,
                    from: result.to,
                    to: result.from,
                    dateTime: result.dateTime,
                    avatarUrl: result.avatarUrl,
                  ),
                );
              } else {
                _rides.insert(0, result);
              }
            });
          },
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Icon(Icons.add_circle_outline, color: Colors.white),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '揪一場拼車',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ✅ 拼車活動：標題 + 長條按鈕 + 卡片列表
  Widget _buildGroupTicketSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '拼車活動',
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),

        _buildCreateRideButton(context),
        const SizedBox(height: 12),

        for (final r in _rides)
          GroupRideCard(
            type: r.tripType == TripType.go ? '去程' : '回程',
            group: r.groupTag,
            title: r.concert,
            from: r.from,
            to: r.to,
            dateTime: r.dateTime,
            current: r.currentPeople,
            total: r.totalPeople,
            owner: r.hostName,
            avatarUrl: r.avatarUrl,
          ),
      ],
    );
  }

  /// ✅ 本週大事件（banner + list）
  Widget _buildWeeklyHighlightsSection(BuildContext context) {
    final mock = [
      {'title': 'BTS 新專輯預告釋出', 'subtitle': '今晚 9 點官方頻道首播'},
      {'title': 'TWICE 世界巡迴加場', 'subtitle': '台北場追加開賣時間更新'},
      {'title': 'aespa 官方周邊上架', 'subtitle': '限量預購，含會員折扣'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '本週大事件',
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.purple.withOpacity(0.85),
                Colors.purple.withOpacity(0.35),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '🔥 本週追星提醒',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 6),
              Text(
                '搶票、直播、上架資訊一眼掌握',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        for (final item in mock) _weeklyItem(context, item),
      ],
    );
  }

  Widget _weeklyItem(BuildContext context, Map<String, String> item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: const Icon(Icons.campaign, color: Colors.purple),
        title: Text(
          item['title']!,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(item['subtitle']!),
        onTap: () {},
      ),
    );
  }

  List<Activity> _applyFilters(List<Activity> items) {
    return items.where((a) {
      final hitSearch = _search.isEmpty ||
          a.title.toLowerCase().contains(_search.toLowerCase()) ||
          a.subtitle.toLowerCase().contains(_search.toLowerCase());

      final hitTag =
          _tag == '全部' || a.title.contains(_tag) || a.subtitle.contains(_tag);

      return hitSearch && hitTag;
    }).toList();
  }
}
