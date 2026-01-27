import 'package:flutter/material.dart';

enum ProductNutriscore { A, B, C, D, E }
enum ProductNovaScore { group1, group2, group3, group4 }
enum ProductGreenScore { A, B, C, D, E, F }

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const _ProductPicture(),
          Positioned(
            top: 250.0,
            left: 0.0,
            right: 0.0,
            bottom: 0.0,
            child: const _ProductDetailsCard(),
          ),
        ],
      ),
    );
  }
}

class _ProductPicture extends StatelessWidget {
  const _ProductPicture({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?q=80&w=1310&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      height: 350,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }
}

class _ProductDetailsCard extends StatelessWidget {
  const _ProductDetailsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 30, left: 20, right: 20, bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 90,
              child: Row(
                children: [
                  const Expanded(
                    flex: 44,
                    child: NutriScoreWidget(score: ProductNutriscore.A),
                  ),
                  const AppDivider(axis: Axis.vertical),
                  const Expanded(
                    flex: 56,
                    child: Padding(
                      padding: EdgeInsets.only(left: 10),
                      child: NovaScoreWidget(score: ProductNovaScore.group1),
                    ),
                  ),
                ],
              ),
            ),
            const AppDivider(axis: Axis.horizontal),
            const GreenScoreWidget(score: ProductGreenScore.A),
            const AppDivider(axis: Axis.horizontal),
            const ProductDataRow(label: "Quantité", value: "200 g"),
            const ProductDataRow(label: "Vendu", value: "France", showDivider: false),
          ],
        ),
      ),
    );
  }
}

class AppDivider extends StatelessWidget {
  final Axis axis;
  const AppDivider({super.key, required this.axis});

  @override
  Widget build(BuildContext context) {
    return axis == Axis.horizontal
        ? const Divider(height: 30, thickness: 1, color: Colors.grey)
        : const VerticalDivider(width: 1, thickness: 1, color: Colors.grey);
  }
}

class NutriScoreWidget extends StatelessWidget {
  final ProductNutriscore score;
  const NutriScoreWidget({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[200],
      alignment: Alignment.center,
      child: Text('Nutri-Score ${score.name}'),
    );
  }
}

class NovaScoreWidget extends StatelessWidget {
  final ProductNovaScore score;
  const NovaScoreWidget({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Groupe 1 - Aliments non transformés ou transformés minimalement",
      style: TextStyle(fontSize: 13),
    );
  }
}

class GreenScoreWidget extends StatelessWidget {
  final ProductGreenScore score;
  const GreenScoreWidget({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Icon(Icons.eco, color: Colors.green),
        SizedBox(width: 10),
        Expanded(child: Text("A+ : Très faible impact environnemental")),
      ],
    );
  }
}

class ProductDataRow extends StatelessWidget {
  final String label;
  final String value;
  final bool showDivider;
  const ProductDataRow({super.key, required this.label, required this.value, this.showDivider = true});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text(label), Text(value, style: const TextStyle(fontWeight: FontWeight.bold))],
          ),
        ),
        if (showDivider) const Divider(height: 1),
      ],
    );
  }
}