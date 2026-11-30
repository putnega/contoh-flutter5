import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 12,
          children: [
            CircleAvatar(
              foregroundImage: AssetImage('assets/images/profile.jpg'),
            ),
            const Text('Hi, Putera Prawira Negara!'),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(onPressed: () {}, icon: Icon(Icons.notifications_none)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            _MetricHomeSection(),
            _QuickHomeSection(),
            Text(
              'OPERASIONAL TOKO',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            _TodayHomeSection(),
            _StockHomeSection(),
            _OrderHomeSection(),
          ],
        ),
      ),
    );
  }
}

class _MetricHomeSection extends StatelessWidget {
  const _MetricHomeSection();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Penjualan Hari Ini', style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 8),
                  Text('Rp 0', style: Theme.of(context).textTheme.titleLarge),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Transaksi', style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 8),
                  Text('0', style: Theme.of(context).textTheme.titleLarge),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickHomeSection extends StatelessWidget {
  const _QuickHomeSection();

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}

class _TodayHomeSection extends StatelessWidget {
  const _TodayHomeSection();

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}

class _StockHomeSection extends StatelessWidget {
  const _StockHomeSection();

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}

class _OrderHomeSection extends StatelessWidget {
  const _OrderHomeSection();

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}