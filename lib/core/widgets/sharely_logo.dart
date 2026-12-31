import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class SharelyLogo extends StatelessWidget {
  const SharelyLogo({super.key, this.iconSize = 40, this.showName = true});

  final double iconSize;
  final bool showName;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: iconSize,
          height: iconSize,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(iconSize * 0.28),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1A111116),
                blurRadius: 6,
                offset: Offset(0, 2),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            'S',
            style: TextStyle(
              color: AppColors.violet,
              fontSize: iconSize * 0.48,
              height: 1,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        if (showName) ...[
          SizedBox(width: iconSize * 0.22),
          Text(
            'Sharely',
            style: TextStyle(
              color: Colors.white,
              fontSize: iconSize * 0.58,
              height: 1,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ],
    );
  }
}
