import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/function/navigation.dart';
import 'package:flutter_application_1/core/widget/costem-botn.dart';
import 'package:flutter_application_1/features/onbording/data/models/on-bordingModels.dart';
import 'package:flutter_application_1/features/onbording/presentaion/views/widgets/onbordingwidget-body.dart';

class Onbordingview extends StatefulWidget {
  Onbordingview({super.key});
  final PageController controller = PageController(initialPage: 0);

  @override
  State<Onbordingview> createState() => _OnbordingviewState();
}

class _OnbordingviewState extends State<Onbordingview> {
  int currentindex = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView(
            children: [
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      castomnaveget(context, '/SignUP');
                    },
                    child: const Text(
                      "Skip",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Icon(Icons.arrow_forward),
                ],
              ),
              OnBordingWidgetBody(
                controller: widget.controller,
                onPageChanged: (index) {
                  setState(() {
                    currentindex = index;
                  });
                },
                text: '',
              ),
              const SizedBox(height: 20),
              currentindex == onbordingData.length - 1
                  ? Column(
                      children: [
                        CostemBotn(
                          text: 'Get Started',
                          color: Colors.teal,
                          onPressed: () {
                            castomnaveget(context, '/Welcome');
                          },
                        ),
                        const SizedBox(height: 10),
                        Costemoutlinbtn1(
                          text: 'Back',
                          onPressed: () {
                            widget.controller.previousPage(
                              duration: const Duration(milliseconds: 200),
                              curve: Curves.bounceIn,
                            );
                          },
                        ),
                      ],
                    )
                  : CostemBotn(
                      text: 'Next',
                      color: Colors.teal,
                      onPressed: () {
                        widget.controller.nextPage(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.bounceIn,
                        );
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
