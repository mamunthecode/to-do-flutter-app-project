import 'package:flutter/material.dart';

InputDecoration AppInputDecoration (label){
  return InputDecoration(
    contentPadding:EdgeInsets.fromLTRB(20, 10, 10, 20),
    border: OutlineInputBorder(),
    labelText:label

  );

}
// button style
ButtonStyle Appbuttonstyle (){
  return ElevatedButton.styleFrom(
    padding:EdgeInsets.all(20),
    backgroundColor: Colors.orange,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(5)),

    ),
  );
}

// sizebox style
SizedBox Sizebox50 (child){
  return SizedBox(
    height: 50,
    width: double.infinity,
    child: Container(
      alignment: Alignment.center,
      padding: EdgeInsets.all(8),
      child: child,
    ),
  );
}