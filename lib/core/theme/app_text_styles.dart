import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const headline = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 22,
    height: 28 / 22,
    fontWeight: FontWeight.w600,
    color: AppColors.onBackground,
  );

  static const title = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 18,
    height: 24 / 18,
    fontWeight: FontWeight.w600,
    color: AppColors.onBackground,
  );

  static const body = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurfaceVariant,
  );

  static const label = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w600,
  );
}
