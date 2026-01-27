import 'package:flutter/material.dart';
import 'package:formation_flutter/res/app_colors.dart';
import 'package:formation_flutter/res/app_icons.dart';
import 'package:formation_flutter/res/app_images.dart';

enum ProductNutriscore { A, B, C, D, E }

enum ProductNovaScore { group1, group2, group3, group4 }

enum ProductGreenScore { A, B, C, D, E, F }

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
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
      ),
    );
  }
}

class _ProductPicture extends StatelessWidget {
  const _ProductPicture({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?q=80&w=1310&auto=format&fit=crop',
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
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      padding: const EdgeInsets.only(top: 30, left: 20, right: 20, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Petits pois et carottes",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.blue,
            ),
          ),
          const Text(
            "Cassegrain",
            style: TextStyle(fontSize: 16, color: AppColors.grey2),
          ),
          const SizedBox(height: 20),
          Row(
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
          const AppDivider(axis: Axis.horizontal),
          const GreenScoreWidget(score: ProductGreenScore.A),
          const AppDivider(axis: Axis.horizontal),
          const ProductDataRow(label: "Quantité", value: "200 g"),
          const ProductDataRow(
            label: "Vendu",
            value: "France",
            showDivider: false,
          ),
        ],
      ),
    );
  }
}

// --- WIDGETS AVEC FONCTIONS DE LOGIQUE ---

class NutriScoreWidget extends StatelessWidget {
  final ProductNutriscore score;

  const NutriScoreWidget({super.key, required this.score});

  // FONCTION : Récupère l'image selon le score
  String _getAsset() {
    switch (score) {
      case ProductNutriscore.B:
        return AppImages.nutriscoreB;
      case ProductNutriscore.C:
        return AppImages.nutriscoreC;
      case ProductNutriscore.D:
        return AppImages.nutriscoreD;
      case ProductNutriscore.E:
        return AppImages.nutriscoreE;
      default:
        return AppImages.nutriscoreA;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Image.asset(_getAsset(), height: 60);
  }
}

class NovaScoreWidget extends StatelessWidget {
  final ProductNovaScore score;

  const NovaScoreWidget({super.key, required this.score});

  // FONCTION : Récupère le texte selon le groupe
  String _getLabel() {
    switch (score) {
      case ProductNovaScore.group1:
        return "Groupe 1 - Aliments non transformés";
      case ProductNovaScore.group2:
        return "Groupe 2 - Ingrédients culinaires";
      case ProductNovaScore.group3:
        return "Groupe 3 - Aliments transformés";
      case ProductNovaScore.group4:
        return "Groupe 4 - Produits ultra-transformés";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _getLabel(),
      style: const TextStyle(fontSize: 13, color: AppColors.grey3),
    );
  }
}

class GreenScoreWidget extends StatelessWidget {
  final ProductGreenScore score;

  const GreenScoreWidget({super.key, required this.score});

  // FONCTION : Récupère l'icône et le texte
  Map<String, dynamic> _getData() {
    if (score == ProductGreenScore.A) {
      return {
        'icon': AppIcons.ecoscore_a_plus,
        'label': "A+ : Très faible impact",
      };
    }
    return {'icon': AppIcons.ecoscore_b, 'label': "B : Faible impact"};
  }

  @override
  Widget build(BuildContext context) {
    final data = _getData();
    return Row(
      children: [
        Icon(data['icon'], color: AppColors.greenScoreA, size: 32),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            data['label'],
            style: const TextStyle(color: AppColors.grey3),
          ),
        ),
      ],
    );
  }
}

// --- COMPOSANTS DE STRUCTURE ---

class AppDivider extends StatelessWidget {
  final Axis axis;

  const AppDivider({super.key, required this.axis});

  @override
  Widget build(BuildContext context) {
    return axis == Axis.horizontal
        ? const Divider(height: 30, thickness: 1, color: AppColors.grey1)
        : const VerticalDivider(width: 1, thickness: 1, color: AppColors.grey1);
  }
}

class ProductDataRow extends StatelessWidget {
  final String label;
  final String value;
  final bool showDivider;

  const ProductDataRow({
    super.key,
    required this.label,
    required this.value,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(color: AppColors.grey3)),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.blue,
                ),
              ),
            ],
          ),
        ),
        if (showDivider) const Divider(height: 1, color: AppColors.grey1),
      ],
    );
  }
}
