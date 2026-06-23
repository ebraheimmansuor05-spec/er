import 'package:flutter/material.dart';

class CostemBotn extends StatelessWidget {
  const CostemBotn({super.key, this.color, this.onPressed, this.text});
  final Color? color;
  final String? text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(backgroundColor: color ?? Colors.teal),
        child: Text(
          text ?? 'Next',
          style: const TextStyle(
            fontSize: 25,
            color: Colors.white,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
    );
  }
}

class Costemoutlinbtn1 extends StatelessWidget {
  const Costemoutlinbtn1({
    super.key,
    required this.onPressed,
    this.color,
    this.text,
  });
  final Color? color;
  final VoidCallback? onPressed;
  final String? text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: OutlinedButton(
        onPressed: onPressed,
        child: Text(
          text ?? 'Back',
          style: TextStyle(
            fontSize: 25,
            color: color ?? Colors.teal,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
    );
  }
}

class CostomCheckBox extends StatefulWidget {
  const CostomCheckBox({super.key});

  @override
  State<CostomCheckBox> createState() => _CostomCheckBoxState();
}

class _CostomCheckBoxState extends State<CostomCheckBox> {
  bool value = false;
  @override
  Widget build(BuildContext context) {
    return Checkbox(
      value: value,
      onChanged: (newValue) {
        setState(() {
          value = newValue ?? false;
        });
      },
    );
  }
}
