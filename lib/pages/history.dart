import 'package:flutter/material.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  String tabActive = 'semua';

  final List<String> tabs = [
    'semua',
    'menunggu',
    'diproses',
    'selesai',
    'dibatalkan',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Riwayat')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 12,
              children: tabs.map((item) {
                final isActive = tabActive == item;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      tabActive = item;
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: isActive
                            ? Theme.of(context).colorScheme.primary
                            : Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(8),
                        color: isActive
                          ? Theme.of(context).colorScheme.primary
                          : null,
                    ),
                    child: Text(
                      '${item[0].toUpperCase()}${item.substring(1)}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isActive ? Colors.white : null,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    spacing: 8,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 2,
                          children: [
                            Text(
                              '#ORD-024',
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            Text('Tunai · 21-05-26 09.50'),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        spacing: 4,
                        children: [
                          _buildStatus(color: Colors.green),
                          Text(
                            'Rp 85.000',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) => Divider(),
              itemCount: 7,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatus({required Color color}) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        'Selesai',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}