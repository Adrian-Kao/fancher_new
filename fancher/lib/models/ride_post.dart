enum TripType { go, back, roundTrip }

class RidePost {
  final String id;
  final String concert;     // 演唱會/活動
  final String hostName;    // 主揪
  final int currentPeople;  // 目前人數（先用 1）
  final int totalPeople;    // 需求人數
  final TripType tripType;  // 去 / 回 / 來回
  final String groupTag;    // 團名標籤（可先用 concert 推）
  final String from;
  final String to;
  final String dateTime;    // 先用字串（之後可換 DateTime）
  final String avatarUrl;

  const RidePost({
    required this.id,
    required this.concert,
    required this.hostName,
    required this.currentPeople,
    required this.totalPeople,
    required this.tripType,
    required this.groupTag,
    required this.from,
    required this.to,
    required this.dateTime,
    required this.avatarUrl,
  });
}
