import 'package:flutter/material.dart';

class CustomFormfeild extends StatelessWidget {
  final String title;
  final String hintText;
  final TextEditingController controller;
  String? Function(String?)? validator;
  final int maxlines;
  final IconData? icon;
  VoidCallback? iconMethod;
  bool readOnly;
  CustomFormfeild({
    super.key,
    required this.title,
    required this.hintText,
    required this.controller,
    required this.validator,
    this.maxlines = 1,
    this.icon,
    this.iconMethod,
    this.readOnly=false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 1,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            color:Theme.of(context).colorScheme.primary ,
            fontWeight: FontWeight.w400,
          ),
        ),
        TextFormField(
          controller: controller,
          style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 18),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 18),
            fillColor: Theme.of(context).colorScheme.onSurface.withAlpha(100),
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.red,width:1.5 )
            ),
            suffixIcon: IconButton(onPressed: iconMethod, icon: Icon(icon,color:Theme.of(context).colorScheme.onSurface ,)),
          ),
          validator: validator,
          maxLines: maxlines,
          readOnly: readOnly,
        ),
      ],
    );
  }
}
