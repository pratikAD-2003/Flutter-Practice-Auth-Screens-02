import 'package:auth_ui_2/presentation/components/my_texts.dart';
import 'package:flutter/material.dart';

class AuthButton extends StatelessWidget {
  const AuthButton({super.key, required this.text, required this.onClick});
  final String text;
  final VoidCallback onClick;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () => onClick(),
      child: Container(
        width: double.infinity,
        alignment: AlignmentGeometry.center,
        padding: EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Color(0xff2c6be8),
          border: null,
          borderRadius: BorderRadius.circular(10),
        ),
        child: AppBarText(
          fontSize: 14,
          text: text,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
