import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:reservations_app/categories.dart';
import 'package:reservations_app/room.dart';
import 'package:flutter/material.dart';

class AddRoom extends StatefulWidget {
  const AddRoom({super.key});

  @override
  State<StatefulWidget> createState() {
    return _AddRoomState();
  }
}

class _AddRoomState extends State<AddRoom> {

  Categories selectedCategory = Categories.superiordeluxe;
  final _formKey = GlobalKey<FormState>();
  bool isSending = false;
  Currency currency = Currency.kes;
  double? roomPrice;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: Theme.of(context).appBarTheme.foregroundColor,
        foregroundColor: Colors.white,
        title: Text(
          'Add Room'
        )
      ),
      body: Container(
        padding: EdgeInsets.only(top: 10),
        margin: EdgeInsets.all(0),
        decoration: BoxDecoration(
          color: Theme.of(context).appBarTheme.foregroundColor!.withAlpha(100)
        ),
        child: Form(
          key: _formKey,
          child: Column(
            spacing: 15,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.only(left: 10),
                        focusedBorder: UnderlineInputBorder(
                          borderRadius: BorderRadius.circular(0),
                          borderSide: BorderSide(
                            width: 1.4,
                            color: Colors.black38
                          )
                        ),
                        label: Text(
                          'Amount',
                          style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.white54)
                        ),
                        prefix: Text(
                          currency == Currency.usd ? '\$ ' : 'Ksh ',
                          style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black26)
                        )
                      ),
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black),
                      onSaved: (newValue) {
                        roomPrice = double.tryParse(newValue!);
                      },
                      validator: (value) {
                        if(value == null) {
                          return '';
                        }
                        if(double.tryParse(value) == null || double.tryParse(value)! <= 0) { 
                          return "Must be greater than or equal to one.";
                        } else {
                          return null;
                        }
                      },
                    ),
                  ),
                  Spacer(),
                  Expanded(
                    child: DropdownButtonFormField(
                      decoration: InputDecoration(
                        focusedBorder: UnderlineInputBorder(
                          borderRadius: BorderRadius.circular(0),
                          borderSide: BorderSide(
                            width: 2,
                            color: Colors.black38
                          )
                        ),
                        border: UnderlineInputBorder(
                          borderRadius: BorderRadius.circular(0),
                          borderSide: BorderSide(
                            width: 2,
                            color: Colors.black38
                          )
                        )
                      ),
                      dropdownColor: Colors.blue.withAlpha(120),
                      initialValue: currency,
                      items: [
                        ...currencyText.entries.map((currency) {
                          return DropdownMenuItem(
                            value: currency.key,
                            child: Text(
                              currency.value,
                              style: TextStyle(color: Colors.black)
                            )
                          );
                        })
                      ], 
                      onChanged: (value) {
                        if(value != null) {
                          setState(() {
                            currency = value;
                          });
                        }
                      },
                    ),
                  ),
                ]
              ),
              DropdownButtonFormField(
                decoration: InputDecoration(
                  focusedBorder: UnderlineInputBorder(
                    borderRadius: BorderRadius.circular(0),
                    borderSide: BorderSide(
                      width: 2,
                      color: Colors.black38
                    )
                  ),
                  border: UnderlineInputBorder(
                    borderRadius: BorderRadius.circular(0),
                    borderSide: BorderSide(
                      width: 2,
                      color: Colors.black38
                    )
                  )
                ),
                dropdownColor: categories[selectedCategory]!.color.withAlpha(100),
                initialValue: selectedCategory,
                items: [
                  ...categories.entries.map((category) {
                    return DropdownMenuItem(
                      value: category.key,
                      child: Row(
                        spacing: 10,
                        children: [
                          Image(image: AssetImage(category.value.image), width: 100, height: 100, fit: BoxFit.contain),
                          Text(category.value.name, style: Theme.of(context).textTheme.bodySmall!.copyWith(color: category.value.color))
                        ]
                      )
                    );
                  })
                ], 
                onChanged: (value) {
                  if(value != null) {
                    setState(() {
                      selectedCategory = value;
                    });
                  }
                },
              ),
              isSending ?
              Center(
                child: CircularProgressIndicator()
              ):
              Row(
                children: [
                  OutlinedButton(
                    onPressed: () {
                      _formKey.currentState!.reset();
                      Navigator.pop(context);
                    }, 
                    style: OutlinedButton.styleFrom(
                      side: BorderSide.none
                    ),
                    child: Text(
                      'Cancel',
                      style: Theme.of(context).textTheme.bodySmall
                    )
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      if(_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
          
                        setState(() {
                          isSending = true;
                        });
                        final rooms = await FirebaseFirestore.instance.collection(
                          'room_categories'
                        ).doc(selectedCategory.name).get();

                        if(rooms.data() != null) {
                          setState(() {
                            isSending = false;
                          });
                          if(!context.mounted) {
                            return;
                          }
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Theme.of(context).appBarTheme.foregroundColor,
                              duration: Duration(
                                seconds: 3
                              ),
                              content: Text('Room already exists', style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 20))
                            )
                          );
                          return;
                        }

                        if(selectedCategory == Categories.superiordeluxe) {
                          await FirebaseFirestore.instance.collection(
                            'room_categories'
                          ).doc(selectedCategory.name).set({
                            'Amount' : roomPrice,
                            'Category' : selectedCategory.name,
                            'Currency' : currency.name
                          });
                        } else if(selectedCategory == Categories.deluxeroom) {
                          await FirebaseFirestore.instance.collection(
                            'room_categories'
                          ).doc(selectedCategory.name).set({
                            'Amount' : roomPrice,
                            'Category' : selectedCategory.name,
                            'Currency' : currency.name
                          });
                        } else if(selectedCategory == Categories.superiormini) {
                          await FirebaseFirestore.instance.collection(
                            'room_categories'
                          ).doc(selectedCategory.name).set({
                            'Amount' : roomPrice,
                            'Category' : selectedCategory.name,
                            'Currency' : currency.name
                          });
                        } else if(selectedCategory == Categories.superiorstandard) {
                          await FirebaseFirestore.instance.collection(
                            'room_categories'
                          ).doc(selectedCategory.name).set({
                            'Amount' : roomPrice,
                            'Category' : selectedCategory.name,
                            'Currency' : currency.name
                          });
                        } else {
                          await FirebaseFirestore.instance.collection(
                            'room_categories'
                          ).doc(selectedCategory.name).set({
                            'Amount' : roomPrice,
                            'Category' : selectedCategory.name,
                            'Currency' : currency.name
                          });
                        }

                        if(!context.mounted) {
                          return;
                        }
          
                        Navigator.pop(context, Room(id: selectedCategory.name, amount: roomPrice!, currency: currency, categories: selectedCategory));
                      }

                      _formKey.currentState!.validate();
                    }, 
                    style: ElevatedButton.styleFrom(
                      side: BorderSide(
                        color: Colors.black,
                        width: 1.4
                      ),
                      backgroundColor: Theme.of(context).appBarTheme.foregroundColor!.withAlpha(100),
                    ),
                    child: Text(
                      'Add Room',
                      style: Theme.of(context).textTheme.bodySmall
                    )
                  )
                ]
              )
            ],
          ),
        )
      )
    );
  }
}