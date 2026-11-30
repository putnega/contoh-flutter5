import 'package:kasirku51/extensions/currency_extension.dart';

import '../models/product_model.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../colors.dart';



class CardProduct extends StatelessWidget {
  const CardProduct({
    super.key,
    this.isProductPage = false,
    required this.data,
    this.qty = 1,
  });

  final bool isProductPage;
  final ProductModel data;
  final double qty;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(
          color: Appcolors.secondary ?? const Color(0x00000000),
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(
                  color:
                      (Appcolors.secondary ?? const Color(0xFF000000)).withValues(alpha: .3),
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(data.image, fit: BoxFit.cover),
              ),
            ),
          ),
          SizedBox(height: 4),
          Text(
            data.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.start,
          ),
          SizedBox(height: 2),
          Text('${data.price.currency} / ${data.unit}'),
          SizedBox(height: 8),
          isProductPage
              ? SizedBox(
                  height: 32,
                  child: Row(
                    spacing: 12,
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(8),
                            ),
                            backgroundColor: Appcolors.danger,
                          ),
                          child: Text('Hapus', style: TextStyle(fontSize: 12)),
                        ),
                      ),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return ManagePage(produk: data.name);
                                },
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(8),
                            ),
                          ),
                          child: Text('Edit', style: TextStyle(fontSize: 12)),
                        ),
                      ),
                    ],
                  ),
                )
              : qty > 0
              ? Container(
                  height: 32,
                  decoration: BoxDecoration(
                    color: Appcolors.secondary?.withValues(alpha: .3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          minimumSize: Size(32, 36),
                          padding: EdgeInsets.all(6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                            Provider.of<CartProvider>(context, listen: false)
                              .removeFromCart(data);
                        },
                        child: Icon(LucideIcons.minus),
                      ),
                      Expanded(
                        child: Text('$qty', textAlign: TextAlign.center),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(32, 36),
                          padding: EdgeInsets.all(6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                            Provider.of<CartProvider>(context, listen: false)
                              .addToCart(data);
                        },
                        child: Icon(LucideIcons.plus),
                      ),
                    ],
                  ),
                )
              : SizedBox(
                  height: 32,
                  child: ElevatedButton(
                    onPressed: () {
                        Provider.of<CartProvider>(context, listen: false)
                          .addToCart(data);
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(8),
                      ),
                    ),
                    child: Text('Tambah', style: TextStyle(fontSize: 12)),
                  ),
                ),
        ],
      ),
    );
  }
}

class ManagePage extends StatelessWidget {
  const ManagePage({super.key, required this.produk});

  final String produk;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kelola Produk')),
      body: Center(child: Text(produk)),
    );
  }
}

class CartProvider {
  final Map<ProductModel, double> _items = {};

  void addToCart(ProductModel product) {
    _items.update(product, (quantity) => quantity + 1, ifAbsent: () => 1);
  }

  void removeFromCart(ProductModel product) {
    final quantity = _items[product];
    if (quantity == null) return;

    if (quantity <= 1) {
      _items.remove(product);
    } else {
      _items[product] = quantity - 1;
    }
  }
}