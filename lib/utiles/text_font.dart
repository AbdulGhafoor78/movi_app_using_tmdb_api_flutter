import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class modifird_text extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  const modifird_text({super.key,  required this.text,  required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Text(text, style: GoogleFonts.breeSerif(
      color: color, fontSize: size
    ),);
  }
}
