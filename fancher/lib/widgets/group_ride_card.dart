import 'package:flutter/material.dart';

class GroupRideCard extends StatelessWidget {
  final String type; // 去程 / 回程
  final String group; // BLACKPINK
  final String title;

  final String from;
  final String to;

  final String dateTime;
  final int current;
  final int total;

  final String owner;
  final String avatarUrl;

  const GroupRideCard({
    super.key,
    required this.type,
    required this.group,
    required this.title,
    required this.from,
    required this.to,
    required this.dateTime,
    required this.current,
    required this.total,
    required this.owner,
    required this.avatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    final progress = current / total;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ---------- Header ----------
          Row(
            children: [
              _buildTag(),
              const SizedBox(width: 10),
              Text(
                group,
                style: const TextStyle(
                  color: Colors.deepPurple,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(avatarUrl),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ---------- Title ----------
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          // ---------- Route ----------
          _infoRow(
            Icons.location_on,
            '$from → $to',
            Colors.pink,
          ),

          const SizedBox(height: 6),

          _infoRow(
            Icons.access_time,
            dateTime,
            Colors.grey,
            trailing: Row(
              children: [
                const Icon(Icons.people, size: 18),
                const SizedBox(width: 4),
                Text('$current / $total 人'),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ---------- Progress ----------
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: Colors.grey[200],
              valueColor:
              const AlwaysStoppedAnimation(Colors.deepPurple),
            ),
          ),

          const SizedBox(height: 16),

          // ---------- Footer ----------
          Row(
            children: [
              Text(
                '發起人：$owner',
                style: const TextStyle(color: Colors.grey),
              ),
              const Spacer(),
              _joinButton(),
            ],
          ),
        ],
      ),
    );
  }

  // ===== Components =====

  Widget _buildTag() {
    final isGo = type == '去程';

    // 你指定的顏色
    const goColor = Color(0xFF8B008B);   // 綠色
    const backColor = Color(0xFF8B008B); // 深紫

    final mainColor = isGo ? goColor : backColor;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        // 淡底色
        color: mainColor.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: mainColor),
      ),
      child: Text(
        type,
        style: TextStyle(
          color: mainColor,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }


  Widget _infoRow(
      IconData icon,
      String text,
      Color color, {
        Widget? trailing,
      }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 6),
        Text(text),
        const Spacer(),
        if (trailing != null) trailing,
      ],
    );
  }

  Widget _joinButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.purple, Colors.pink],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {},
          child: const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 8,
            ),
            child: Text(
              '加入',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
