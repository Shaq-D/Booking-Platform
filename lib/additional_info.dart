import 'package:flutter/material.dart';
import 'package:reservations_app/categories.dart';
import 'package:reservations_app/room.dart';

class AdditionalInfo extends StatelessWidget {
  const AdditionalInfo(this.category, {super.key});

  final Categories category;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 105, horizontal: 4),
      decoration: BoxDecoration(
        color: categories[category]!.color,
        borderRadius: BorderRadius.circular(10)
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              Text(
                'Why you should Book'.toUpperCase(),
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black, decoration: TextDecoration.underline, decorationThickness: 1.5),
                textAlign: TextAlign.center,
              ),
              ...longDescription[category]!.map((desc) {
                return Text(
                  desc.description,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 20, color: desc.color),
                  textAlign: TextAlign.center,
                );
              }),
              Text(
                'Lifestyle Integration',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black, decoration: TextDecoration.underline, decorationThickness: 1.5),
                textAlign: TextAlign.center,
              ),
              ...longDesc[category]!.map((desc) {
                return Text(
                  desc.description,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 20, color: desc.color),
                  textAlign: TextAlign.center,
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}