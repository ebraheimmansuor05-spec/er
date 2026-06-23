import 'package:flutter/material.dart';

class CostomCheckBox extends StatefulWidget {
  const CostomCheckBox({super.key});

  @override
  State<CostomCheckBox> createState() => _costomChechBoxState();
}

class _costomChechBoxState extends State<CostomCheckBox> {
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
