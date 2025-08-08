import 'package:flutter/material.dart';

class CustomTextFild extends StatelessWidget {
  final Function(String)? onsubmitted;

  CustomTextFild({required this.onsubmitted});
  @override
  Widget build(BuildContext context) {
    return TextField(
      onSubmitted: onsubmitted,
      decoration: InputDecoration(
        hintText: 'search ',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(width:2,color: Colors.black )
        ),
          enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(width:2,color: Colors.black )
          
        )
      ),
    );
  }
}
