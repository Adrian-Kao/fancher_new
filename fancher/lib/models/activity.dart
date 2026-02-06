class Activity {
  final String id;
  final String type;
  final String title;
  final String subtitle;
  final String displayDate;
  final String imageUrl;
  final DateTime performanceTime;
  final DateTime bookingTime;
  final String location;
  final bool isAsset;

  Activity({
    String? id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.displayDate,
    required this.imageUrl,
    required this.performanceTime,
    required this.bookingTime,
    required this.location,
    this.isAsset = false,
  }) : id = id ?? '${title}_${performanceTime.millisecondsSinceEpoch}';

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'title': title,
      'subtitle': subtitle,
      'displayDate': displayDate,
      'imageUrl': imageUrl,
      'performanceTime': performanceTime.millisecondsSinceEpoch,
      'bookingTime': bookingTime.millisecondsSinceEpoch,
      'location': location,
      'isAsset': isAsset ? 1 : 0,
    };
  }

  factory Activity.fromMap(Map<String, dynamic> map) {
    return Activity(
      id: map['id'],
      type: map['type'],
      title: map['title'],
      subtitle: map['subtitle'],
      displayDate: map['displayDate'],
      imageUrl: map['imageUrl'],
      performanceTime: DateTime.fromMillisecondsSinceEpoch(map['performanceTime']),
      bookingTime: DateTime.fromMillisecondsSinceEpoch(map['bookingTime']),
      location: map['location'],
      isAsset: map['isAsset'] == 1,
    );
  }

  static final List<Activity> sampleActivities = [
    Activity(
      type: '演唱會',
      title: 'BLACKPINK WORLD TOUR',
      subtitle: 'BORN PINK 世界巡迴',
      displayDate: '2月14日 ・台北小巨蛋',
      imageUrl: 'assets/images/kpop_concert.png',
      performanceTime: DateTime(2026, 2, 14, 19, 30),
      bookingTime: DateTime(2026, 1, 15, 12, 00),
      location: '台北小巨蛋',
      isAsset: true,
    ),
    Activity(
      type: '演唱會',
      title: 'NCT DREAM',
      subtitle: 'THE DREAM SHOW 3',
      displayDate: '2月21日 ・高雄巨蛋',
      imageUrl: 'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?auto=format&fit=crop&w=800&q=60',
      performanceTime: DateTime(2026, 2, 21, 18, 00),
      bookingTime: DateTime(2026, 1, 20, 11, 00),
      location: '高雄巨蛋',
    ),
    Activity(
      type: '見面會',
      title: 'ENHYPEN 見面會',
      subtitle: '亞巡首站',
      displayDate: '3月10日 ・台北南港展覽館',
      imageUrl: 'assets/images/enhypen_fan_meeting.png',
      performanceTime: DateTime(2026, 3, 10, 17, 00),
      bookingTime: DateTime(2026, 2, 10, 10, 00),
      location: '台北南港展覽館',
      isAsset: true,
    ),
  ];
}
