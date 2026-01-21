import 'package:flutter/material.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Feed'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.local_fire_department),
            tooltip: 'Spotlight',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(
            spacing: 8,
            children: const [
              FilterChip(label: Text('#Voice'), selected: true),
              FilterChip(label: Text('#Art'), selected: false),
              FilterChip(label: Text('#Magic'), selected: false),
              FilterChip(label: Text('#Sports'), selected: false),
            ],
          ),
          const SizedBox(height: 24),
          _TalentCard(
            title: 'Neon Strings Challenge',
            category: 'Guitar',
            votes: 1420,
            rewardPool: 3200,
          ),
          const SizedBox(height: 16),
          _TalentCard(
            title: 'Midnight Freestyle',
            category: 'Rap',
            votes: 980,
            rewardPool: 2100,
          ),
          const SizedBox(height: 16),
          _TalentCard(
            title: 'Golden Buzzer Moment',
            category: 'Magic',
            votes: 2310,
            rewardPool: 5400,
          ),
        ],
      ),
    );
  }
}

class _TalentCard extends StatelessWidget {
  const _TalentCard({
    required this.title,
    required this.category,
    required this.votes,
    required this.rewardPool,
  });

  final String title;
  final String category;
  final int votes;
  final int rewardPool;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [
            Colors.deepPurple.withOpacity(0.5),
            Colors.black.withOpacity(0.7),
          ],
        ),
        border: Border.all(
          color: const Color(0xFFFFD56A).withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 6),
          Text(
            category,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white70,
                ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.star, size: 16, color: Color(0xFFFFD56A)),
              const SizedBox(width: 6),
              Text('$votes votes'),
              const SizedBox(width: 16),
              const Icon(Icons.monetization_on, size: 16, color: Colors.greenAccent),
              const SizedBox(width: 6),
              Text('$rewardPool Gems'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              FilledButton(
                onPressed: () {},
                child: const Text('Battle Now'),
              ),
              const SizedBox(width: 12),
              OutlinedButton(
                onPressed: () {},
                child: const Text('Boost'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
