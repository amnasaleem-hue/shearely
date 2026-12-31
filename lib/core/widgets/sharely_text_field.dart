import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';

class SharelyTextField extends StatefulWidget {
  const SharelyTextField({
    super.key,
    required this.label,
    required this.hint,
    this.initialValue,
    this.obscureText = false,
    this.keyboardType,
  });

  final String label;
  final String hint;
  final String? initialValue;
  final bool obscureText;
  final TextInputType? keyboardType;

  @override
  State<SharelyTextField> createState() => _SharelyTextFieldState();
}

class _SharelyTextFieldState extends State<SharelyTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: AppTextStyles.body.copyWith(
            color: const Color(0xFF111116),
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          initialValue: widget.initialValue,
          obscureText: _obscureText,
          keyboardType: widget.keyboardType,
          decoration: InputDecoration(
            hintText: widget.hint,
            suffixIcon: widget.obscureText
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
                    icon: Icon(
                      _obscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 20,
                    ),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
