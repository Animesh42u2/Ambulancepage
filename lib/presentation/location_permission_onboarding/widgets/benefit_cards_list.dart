import 'package:flutter/material.dart';

import './benefit_card.dart';

/// List of benefit cards explaining location permission advantages
class BenefitCardsList extends StatelessWidget {
  const BenefitCardsList({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> benefits = [
      {
        "icon": "my_location",
        "title": "Automatic Dispatch",
        "description":
            "Ambulance will be dispatched to your exact location without manual address entry"
      },
      {
        "icon": "speed",
        "title": "Faster Response Times",
        "description":
            "Emergency services can reach you faster with precise GPS coordinates"
      },
      {
        "icon": "crisis_alert",
        "title": "No Address Explanation",
        "description":
            "No need to explain your address during crisis situations when every second counts"
      },
    ];

    return Column(
      children: benefits
          .map((benefit) => BenefitCard(
                iconName: benefit["icon"]!,
                title: benefit["title"]!,
                description: benefit["description"]!,
              ))
          .toList(),
    );
  }
}
