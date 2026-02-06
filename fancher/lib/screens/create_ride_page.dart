import 'package:flutter/material.dart';
import '../models/ride_post.dart';

class CreateRidePage extends StatefulWidget {
  const CreateRidePage({super.key});

  @override
  State<CreateRidePage> createState() => _CreateRidePageState();
}

class _CreateRidePageState extends State<CreateRidePage> {
  final _formKey = GlobalKey<FormState>();

  // mock concerts（之後可換成你活動資料）
  final _concerts = const [
    'BORN PINK World Tour',
    'THE DREAM SHOW 3',
    'BTS Live Showcase',
    'TWICE World Tour',
  ];

  String? _concert;
  TripType _tripType = TripType.go;

  final _hostCtrl = TextEditingController();
  final _totalCtrl = TextEditingController(text: '4');

  // 先簡化路線（可改成 dropdown）
  final _fromCtrl = TextEditingController(text: '台中');
  final _toCtrl = TextEditingController(text: '台北小巨蛋');

  final _dateCtrl = TextEditingController(text: '2月15日 14:00');

  @override
  void dispose() {
    _hostCtrl.dispose();
    _totalCtrl.dispose();
    _fromCtrl.dispose();
    _toCtrl.dispose();
    _dateCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    if (_concert == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('請選擇演唱會')),
      );
      return;
    }

    final total = int.tryParse(_totalCtrl.text.trim()) ?? 0;
    if (total <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('人數請輸入有效數字')),
      );
      return;
    }

    // 你要的欄位都齊了，組成 RidePost 回傳給 HomePage
    final post = RidePost(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      concert: _concert!,
      hostName: _hostCtrl.text.trim(),
      currentPeople: 1,
      totalPeople: total,
      tripType: _tripType,
      groupTag: _inferGroupTag(_concert!), // 先用簡單推斷
      from: _fromCtrl.text.trim(),
      to: _toCtrl.text.trim(),
      dateTime: _dateCtrl.text.trim(),
      avatarUrl: 'https://randomuser.me/api/portraits/lego/1.jpg',
    );

    Navigator.pop(context, post);
  }

  String _inferGroupTag(String concert) {
    // 先用簡易規則，你也可以直接做 dropdown 選團名
    if (concert.contains('PINK')) return 'BLACKPINK';
    if (concert.contains('DREAM')) return 'NCT DREAM';
    if (concert.contains('BTS')) return 'BTS';
    if (concert.contains('TWICE')) return 'TWICE';
    return 'K-POP';
  }

  // ✅ 點時間欄位 -> 先選日期 -> 再選時間 -> 寫回 _dateCtrl
  Future<void> _pickDateTime() async {
    final now = DateTime.now();

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 3),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: const Color(0xFF8E2DE2),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate == null) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(now),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: const Color(0xFF8E2DE2),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedTime == null) return;

    final m = pickedDate.month;
    final d = pickedDate.day;
    final hh = pickedTime.hour.toString().padLeft(2, '0');
    final mm = pickedTime.minute.toString().padLeft(2, '0');

    setState(() {
      _dateCtrl.text = '${m}月${d}日 $hh:$mm';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F2FB),
      appBar: AppBar(
        title: const Text('揪一場拼車', style: TextStyle(color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _purpleHeaderCard(),
            const SizedBox(height: 14),
            _formCard(context),
            const SizedBox(height: 16),
            _submitButton(),
          ],
        ),
      ),
    );
  }

  Widget _purpleHeaderCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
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
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '快速發起拼車',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
          SizedBox(height: 6),
          Text(
            '填完就能在「拼車活動」看到你新增的貼文',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _formCard(BuildContext context) {
    InputDecoration deco(String hint, {IconData? icon}) {
      return InputDecoration(
        hintText: hint,
        prefixIcon: icon == null ? null : Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      );
    }

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('演唱會', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _concert,
                decoration: deco('選擇演唱會', icon: Icons.music_note),
                items: _concerts
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => _concert = v),
              ),
              const SizedBox(height: 14),

              const Text('主揪姓名', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _hostCtrl,
                decoration: deco('例如：BLINK_Amy', icon: Icons.person),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return '請輸入主揪姓名';
                  return null;
                },
              ),
              const SizedBox(height: 14),

              const Text('需求人數', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _totalCtrl,
                keyboardType: TextInputType.number,
                decoration: deco('例如：4', icon: Icons.people),
                validator: (v) {
                  final n = int.tryParse((v ?? '').trim());
                  if (n == null || n <= 0) return '請輸入有效人數';
                  return null;
                },
              ),
              const SizedBox(height: 14),

              const Text('行程類型', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _tripTypeChips(),
              const SizedBox(height: 14),

              const Text('出發 / 抵達', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _fromCtrl,
                      decoration: deco('出發地', icon: Icons.trip_origin),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return '請輸入出發地';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      controller: _toCtrl,
                      decoration: deco('目的地', icon: Icons.location_on),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return '請輸入目的地';
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              const Text('時間', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),

              // ✅ 只有這邊改成「點一下跳日曆＋時間」
              TextFormField(
                controller: _dateCtrl,
                readOnly: true,
                decoration: deco('點一下選擇日期與時間', icon: Icons.calendar_month),
                onTap: _pickDateTime,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return '請選擇時間';
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tripTypeChips() {
    Widget chip(String label, TripType t) {
      final selected = _tripType == t;
      return ChoiceChip(
        label: Text(label),
        selected: selected,
        selectedColor: Colors.purple.withOpacity(0.15),
        backgroundColor: const Color(0xFFF3EFFF),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        onSelected: (_) => setState(() => _tripType = t),
      );
    }

    return Wrap(
      spacing: 8,
      children: [
        chip('去程', TripType.go),
        chip('回程', TripType.back),
        chip('來回', TripType.roundTrip),
      ],
    );
  }

  Widget _submitButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: _submit,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.purple,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          elevation: 4,
        ),
        child: const Text(
          '送出發起',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
        ),
      ),
    );
  }
}
