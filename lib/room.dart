
import 'package:flutter/cupertino.dart';

enum Categories { superiordeluxe, deluxeroom, superiormini, superiortwin, superiorstandard }

enum Currency { kes, usd }

final currencyText = {
  Currency.kes : 'KES',
  Currency.usd : 'USD'
};

class Room {
  Room({
    required this.id,
    required this.amount,
    required this.currency,
    required this.categories
  });
  final String id;
  final double amount;
  final Currency currency;
  final Categories categories;
}

class Category {
  const Category(this.name, this.color, this.image);

  final String name;
  final Color color;
  final String image;
}

class RoomList {
  RoomList({
    required this.id,
    required this.roomName,
    required this.categories
  });

  final String id;
  final String roomName;
  final Categories categories;
}

class Features {
  const Features(this.title, this.description);

  final String title;
  final String description;
}

class Description {
  const Description(this.description, this.color);

  final String description;
  final Color color;
}