import 'package:flutter/material.dart';
import 'package:kasirku51/colors.dart';
import 'package:kasirku51/components/regular_text.dart';
import 'package:kasirku51/components/subtitle_text.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          'Daftar Pesanan',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Appcolors.primary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 12,
              children: [
                SubtitleText(text: 'Pesanan'),
                InkWell(
                  child: SubtitleText(
                    text: '+ Diskon',
                    color: Appcolors.primary,
                  ),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (context) {
                        return _BottomSheetDiscountSection();
                      },
                    );
                  },
                ),
              ],
            ),
            Divider(),
            _ItemCheckoutSection(),
            Divider(),
            SubtitleText(text: 'Detail Transaksi'),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('(1x) Pizza Italiano'),
                  SizedBox(width: 32),
                  Text('Rp 50.000'),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('(1x) Pizza Americano'),
                  SizedBox(width: 32),
                  Text('Rp 50.000'),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('(1x) Pizza Indonesiano'),
                  SizedBox(width: 32),
                  Text('Rp 50.000'),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('(1x) Pizza Javano'),
                  SizedBox(width: 32),
                  Text('Rp 50.000'),
                ],
              ),
            Divider(),
            Column(
              spacing: 8,
              children: [
                _buildTile(title: 'Jumlah pesanan', value: '4'),
                _buildTile(title: 'Subtotal', value: 'Rp 200.000'),
                _buildTile(title: 'Pajak', value: 'Rp 22.000'),
                _buildTile(title: 'Diskon', value: 'Rp 10.000'),
              ],
            ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 12,
              children: [
                RegularText.semiBold('Total Pembayaran'),
                RegularText.semiBold('Rp 212.000'),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            spacing: 12,
            children: [
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: Text('Batalkan'),
                    ),
                  ),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: Text('Draft'),
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (context) {
                      return _BottomSheetPaymentSection();
                    },
                  );
                },
                child: Text('Lanjutkan'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTile({required String title, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 12,
      children: [
        RegularText(text: title),
        RegularText(text: value),
      ],
    );
  }
}

class _BottomSheetDiscountSection extends StatelessWidget {
  const _BottomSheetDiscountSection();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Text('Diskon 5%'),
    );
  }
}

class _ItemCheckoutSection extends StatelessWidget {
  const _ItemCheckoutSection();

  @override
  Widget build(BuildContext context) {
    return const ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text('Pesanan'),
      subtitle: Text('4 item'),
    );
  }
}

class _BottomSheetPaymentSection extends StatelessWidget {
  const _BottomSheetPaymentSection();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Text('Pembayaran Rp. 212.000'),
    );
  }
}