import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kasirku51/models/product_model.dart';
import 'package:kasirku51/pages/checkout.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../components/regular_form_input.dart';
import 'package:kasirku51/colors.dart';

class CashierPage extends StatefulWidget {
  const CashierPage({super.key});

  @override
  State<CashierPage> createState() => _CashierPageState();
}

final List<ProductModel> products = [
  ProductModel(
    id: '1',
    image: 'https://picsum.org/id/1001538861/800/600.webp',
    name: 'Pizza Italiano',
    price: 50000,
    unit: 'pcs',
  ),
  ProductModel(
    id: '2',
    image: 'https://picsum.org/id/1000886566/800/600.webp',
    name: 'Pizza Americano',
    price: 50000,
    unit: 'pcs',
  ),
  ProductModel(
    id: '3',
    image: 'https://picsum.org/id/1000743419/800/600.webp',
    name: 'Pizza Indonesiano',
    price: 50000,
    unit: 'pcs',
  ),
  ProductModel(
    id: '4',
    image: 'https://picsum.org/id/1000710678/800/600.webp',
    name: 'Pizza Javano',
    price: 50000,
    unit: 'pcs',
  ),
];

class _CashierPageState extends State<CashierPage> {
  final SearchController controller = SearchController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        title: Text(
          'Silahkan Pesan...',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Appcolors.primary,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: RegularFormInput(
              controller: controller,
              hintText: 'Search by product name or SKU',
              icon: Icon(LucideIcons.search, size : 22),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 100),
              itemCount: 4,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 3 / 4,
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                return Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Appcolors.primary),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 8,
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border.all(color: Appcolors.primary),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              product.image,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Text(
                        product.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(NumberFormat.currency(
                        locale: 'id',
                        symbol: 'Rp ',
                        decimalDigits: 0,
                      ).format(product.price)),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          fixedSize: const Size(double.infinity, 28),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Tambah',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SizedBox(
          width: double.infinity,
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CheckoutPage()),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Appcolors.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                spacing: 16,
                children: [
                  Icon(LucideIcons.shoppingCart, color: Appcolors.whites),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '4 item',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Appcolors.whites,
                          ),
                        ),
                        Text(
                          NumberFormat.currency(locale: 'id', symbol: 'Rp ').format(200000),
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Appcolors.whites,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(LucideIcons.chevronsRight, color: Appcolors.whites),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}