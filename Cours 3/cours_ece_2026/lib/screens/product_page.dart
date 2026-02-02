import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dio/dio.dart';
import 'package:formation_flutter/l10n/app_localizations.dart';
import 'package:formation_flutter/model/product.dart';
import 'package:formation_flutter/res/app_colors.dart';
import 'package:formation_flutter/res/app_icons.dart';
import 'package:formation_flutter/res/app_theme_extension.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProductChangeNotifier(),
      child: Scaffold(
        body: Consumer<ProductChangeNotifier>(
          builder: (context, notifier, child) {
            if (notifier.product == null) {
              return const MyLoadingWidget();
            } else {
              return const MyContentWidget();
            }
          },
        ),
      ),
    );
  }
}


class Scores extends StatelessWidget {
  const Scores({super.key});

  @override
  Widget build(BuildContext context) {
    final product = Provider.of<ProductChangeNotifier>(context).product!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 44,
                child: _Nutriscore(nutriscore: product.nutriScore ?? ProductNutriScore.unknown),
              ),
              const VerticalDivider(width: 20, indent: 5, endIndent: 5),
              Expanded(
                flex: 56,
                child: _NovaGroup(novaScore: product.novaScore ?? ProductNovaScore.unknown),
              ),
            ],
          ),
        ),
        const Divider(height: 30),
        _GreenScore(greenScore: product.greenScore ?? ProductGreenScore.unknown),
      ],
    );
  }
}

class _Nutriscore extends StatelessWidget {
  const _Nutriscore({required this.nutriscore});
  final ProductNutriScore nutriscore;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          AppLocalizations.of(context)!.nutriscore,
          style: context.theme.title3,
        ),
        const SizedBox(height: 5.0),
        Image.asset(_findAssetName(), height: 42.0),
      ],
    );
  }

  String _findAssetName() {
    return switch (nutriscore) {
      ProductNutriScore.A => 'res/drawables/nutriscore_a.png',
      ProductNutriScore.B => 'res/drawables/nutriscore_b.png',
      ProductNutriScore.C => 'res/drawables/nutriscore_c.png',
      ProductNutriScore.D => 'res/drawables/nutriscore_d.png',
      ProductNutriScore.E => 'res/drawables/nutriscore_e.png',
      _ => 'res/drawables/nutriscore_e.png',
    };
  }
}

class _NovaGroup extends StatelessWidget {
  const _NovaGroup({required this.novaScore});
  final ProductNovaScore novaScore;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          AppLocalizations.of(context)!.nova_group,
          style: context.theme.title3,
        ),
        const SizedBox(height: 5.0),
        Text(_findLabel(), style: const TextStyle(color: AppColors.grey2)),
      ],
    );
  }

  String _findLabel() {
    return switch (novaScore) {
      ProductNovaScore.group1 => 'Aliments non transformés',
      ProductNovaScore.group2 => 'Ingrédients culinaires',
      ProductNovaScore.group3 => 'Aliments transformés',
      ProductNovaScore.group4 => 'Produits ultra-transformés',
      _ => 'Score inconnu',
    };
  }
}

class _GreenScore extends StatelessWidget {
  const _GreenScore({required this.greenScore});
  final ProductGreenScore greenScore;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          AppLocalizations.of(context)!.greenscore,
          style: context.theme.title3,
        ),
        const SizedBox(height: 5.0),
        Row(
          children: <Widget>[
            Icon(_findIcon(), color: _findIconColor()),
            const SizedBox(width: 10.0),
            Expanded(
              child: Text(
                _findLabel(),
                style: const TextStyle(color: AppColors.grey2),
              ),
            ),
          ],
        ),
      ],
    );
  }

  IconData _findIcon() {
    return switch (greenScore) {
      ProductGreenScore.APlus => AppIcons.ecoscore_a_plus,
      ProductGreenScore.A => AppIcons.ecoscore_a,
      ProductGreenScore.B => AppIcons.ecoscore_b,
      ProductGreenScore.C => AppIcons.ecoscore_c,
      ProductGreenScore.D => AppIcons.ecoscore_d,
      ProductGreenScore.E => AppIcons.ecoscore_e,
      ProductGreenScore.F => AppIcons.ecoscore_f,
      _ => AppIcons.ecoscore_e,
    };
  }

  Color _findIconColor() {
    return switch (greenScore) {
      ProductGreenScore.APlus => AppColors.greenScoreAPlus,
      ProductGreenScore.A => AppColors.greenScoreA,
      ProductGreenScore.B => AppColors.greenScoreB,
      ProductGreenScore.C => AppColors.greenScoreC,
      ProductGreenScore.D => AppColors.greenScoreD,
      ProductGreenScore.E => AppColors.greenScoreE,
      ProductGreenScore.F => AppColors.greenScoreF,
      _ => Colors.grey,
    };
  }

  String _findLabel() {
    return switch (greenScore) {
      ProductGreenScore.APlus || ProductGreenScore.A => 'Très faible impact',
      ProductGreenScore.B => 'Faible impact',
      ProductGreenScore.C => 'Impact modéré',
      ProductGreenScore.D => 'Impact élevé',
      ProductGreenScore.E || ProductGreenScore.F => 'Impact très élevé',
      _ => 'Inconnu',
    };
  }
}

class MyLoadingWidget extends StatelessWidget {
  const MyLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}

class MyContentWidget extends StatelessWidget {
  const MyContentWidget({super.key});
  static const double imageHeight = 300.0;

  @override
  Widget build(BuildContext context) {
    final product = Provider.of<ProductChangeNotifier>(context).product!;

    return SizedBox.expand(
      child: Stack(
        children: [
          Positioned(
            top: 0.0,
            left: 0.0,
            right: 0.0,
            height: imageHeight,
            child: product.picture != null
                ? Image.network(product.picture!, fit: BoxFit.cover)
                : Container(color: Colors.grey),
          ),
          Positioned(
            top: imageHeight - 16.0,
            left: 0.0,
            right: 0.0,
            bottom: 0.0,
            child: Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
                color: Colors.white,
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.name ?? 'Nom inconnu', style: context.theme.title1),
                    Text(
                      product.brands != null && product.brands!.isNotEmpty
                          ? product.brands!.join(', ')
                          : 'Marque inconnue',
                      style: context.theme.title2,
                    ),
                    const SizedBox(height: 20),
                    const Scores(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductChangeNotifier extends ChangeNotifier {
  Product? _product;
  Product? get product => _product;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  ProductChangeNotifier() {
    loadProduct('5000159484695');
  }

  Future<void> loadProduct(String barcode) async {
    _isLoading = true;
    notifyListeners();

    try {
      final Response response = await Dio().get(
        'https://api.formation-flutter.fr/v2/getProduct',
        queryParameters: {'barcode': barcode},
      );

      final Map<String, dynamic> responseData = response.data;
      final Map<String, dynamic>? apiProduct = responseData['response'];

      if (apiProduct != null) {
        final Map<String, dynamic> compatibleMap = {
          'barcode': apiProduct['barcode'] ?? barcode,
          'name': apiProduct['name'],
          'picture': apiProduct['pictures']?['product'],
          'brands': apiProduct['brands'],
          'nutriScore': apiProduct['nutriScore'],
          'novaScore': apiProduct['novaScore'],
          'ecoScore': apiProduct['ecoScoreGrade'],
        };

        _product = Product.fromJSON(compatibleMap);
        debugPrint('Succès ! Produit chargé : ${_product?.name}');
      } else {
        debugPrint('Erreur : La clé [response] est introuvable dans le JSON');
      }
    } catch (e) {
      debugPrint('Erreur lors du mapping : $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

