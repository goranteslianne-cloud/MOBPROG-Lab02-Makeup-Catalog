import 'package:flutter/material.dart';

import '../data/sample_products.dart';
import '../widgets/product_widget.dart';
import 'product_detail_page.dart';

class CatalogPage extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const CatalogPage({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  void openProduct(BuildContext context, product) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProductDetailPage(product: product)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Glam Beauty',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: onToggleTheme,
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            tooltip: 'Toggle Theme',
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          if (width < 600) {
            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: sampleProducts.length,
              itemBuilder: (context, index) {
                final product = sampleProducts[index];

                return SizedBox(
                  height: 145,
                  child: ProductWidget(
                    product: product,
                    isList: true,
                    onTap: () => openProduct(context, product),
                  ),
                );
              },
            );
          }

          final columns = width < 840 ? 2 : 3;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: sampleProducts.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.72,
            ),
            itemBuilder: (context, index) {
              final product = sampleProducts[index];

              return ProductWidget(
                product: product,
                onTap: () => openProduct(context, product),
              );
            },
          );
        },
      ),
    );
  }
}
