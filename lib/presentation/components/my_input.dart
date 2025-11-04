import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AuthField extends StatefulWidget {
  const AuthField({
    super.key,
    required this.controller,
    required this.hintText,
    this.onRead = false,
    this.maxLine = 1,
    this.maxLength = -1,
    this.digitOnly = false,
    required this.condition,
  });

  final TextEditingController controller;
  final String hintText;
  final bool onRead;
  final int maxLine;
  final int maxLength;
  final bool digitOnly;
  final bool Function(String text) condition;

  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  late bool isMatchedCondition;

  @override
  void initState() {
    super.initState();
    // Initialize the condition once
    isMatchedCondition = widget.condition(widget.controller.text);

    // Listen for text changes
    widget.controller.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    final newCondition = widget.condition(widget.controller.text);
    if (newCondition != isMatchedCondition) {
      setState(() {
        isMatchedCondition = newCondition;
      });
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        TextField(
          controller: widget.controller,
          style: TextStyle(
            fontFamily: 'Hamon',
            fontWeight: FontWeight.normal,
            fontSize: 16,
            color: Colors.black,
          ),
          readOnly: widget.onRead,
          maxLines: widget.maxLine,
          maxLength: widget.maxLength != -1 ? widget.maxLength : 300,
          inputFormatters: [
            if (widget.digitOnly)
              FilteringTextInputFormatter.digitsOnly, // allows only digits 0–9
          ],
          decoration: InputDecoration(
            counterText: '',
            hintText: widget.hintText,
            hintStyle: TextStyle(color: Color(0xFFC4C4C4), fontSize: 14),
            filled: true,
            fillColor: Colors.white,
            suffixIcon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Icon(
                Icons.check_circle,
                key: ValueKey(isMatchedCondition),
                size: 20,
                color: isMatchedCondition
                    ? const Color(0xFF151515)
                    : const Color(0xFFc4c4c4),
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFC4C4C4),
                width: 0.5,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFC4C4C4),
                width: 0.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFC4C4C4), width: 1),
            ),
          ),
        ),
      ],
    );
  }
}

class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.controller,
    required this.hintText,
    this.onRead = false,
    this.maxLine = 1,
    this.maxLength = -1,
    this.digitOnly = false,
  });

  final TextEditingController controller;
  final String hintText;
  final bool onRead;
  final int maxLine;
  final int maxLength;
  final bool digitOnly;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        TextField(
          controller: widget.controller,
          style: TextStyle(
            fontFamily: 'Hamon',
            fontWeight: FontWeight.normal,
            fontSize: 16,
            color: Colors.black,
          ),
          readOnly: widget.onRead,
          maxLines: widget.maxLine,
          maxLength: widget.maxLength != -1 ? widget.maxLength : 300,
          inputFormatters: [
            if (widget.digitOnly)
              FilteringTextInputFormatter.digitsOnly, // allows only digits 0–9
          ],
          obscureText: !isVisible, // 👈 hides or shows password text
          decoration: InputDecoration(
            counterText: '',
            hintText: widget.hintText,
            hintStyle: TextStyle(color: Color(0xFFC4C4C4), fontSize: 14),
            filled: true,
            fillColor: Colors.white,
            suffixIcon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: IconButton(
                onPressed: () {
                  setState(() {
                    isVisible = !isVisible;
                  });
                },
                icon: Icon(
                  isVisible ? Icons.visibility : Icons.visibility_off,
                  size: 24,
                  color: const Color(0xFFc4c4c4),
                ),
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFC4C4C4),
                width: 0.5,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFC4C4C4),
                width: 0.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFC4C4C4), width: 1),
            ),
          ),
        ),
      ],
    );
  }
}

class EndIconInputField extends StatefulWidget {
  const EndIconInputField({
    super.key,
    required this.controller,
    required this.hintText,
    this.onRead = false,
    this.maxLine = 1,
    this.maxLength = -1,
    this.digitOnly = false,
    required this.onEndIconClick,
  });

  final TextEditingController controller;
  final String hintText;
  final bool onRead;
  final int maxLine;
  final int maxLength;
  final bool digitOnly;
  final Future<String> Function()
  onEndIconClick; // 👈 Change: return String (can be async)

  @override
  State<EndIconInputField> createState() => _EndIconInputFieldState();
}

class _EndIconInputFieldState extends State<EndIconInputField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        TextField(
          controller: widget.controller,
          style: TextStyle(
            fontFamily: 'Hamon',
            fontWeight: FontWeight.normal,
            fontSize: 16,
            color: Colors.black,
          ),
          readOnly: widget.onRead,
          maxLines: widget.maxLine,
          maxLength: widget.maxLength != -1 ? widget.maxLength : 300,
          inputFormatters: [
            if (widget.digitOnly)
              FilteringTextInputFormatter.digitsOnly, // allows only digits 0–9
          ],
          decoration: InputDecoration(
            counterText: '',
            hintText: widget.hintText,
            hintStyle: TextStyle(color: Color(0xFFC4C4C4), fontSize: 14),
            filled: true,
            fillColor: Colors.white,
            suffixIcon: IconButton(
              onPressed: () async {
                // 👇 Call function and get text
                final resultText = await widget.onEndIconClick();
                // 👇 Set text in controller
                setState(() {
                  widget.controller.text = resultText;
                });
              },
              icon: Icon(
                Icons.calendar_month,
                size: 20,
                color: Color(0xffc4c4c4),
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFC4C4C4),
                width: 0.5,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFC4C4C4),
                width: 0.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFC4C4C4), width: 1),
            ),
          ),
        ),
      ],
    );
  }
}
