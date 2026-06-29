import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CardSeguro extends StatelessWidget {
  final IconData icone;
  final String texto;
  final String botaoTexto;

  const CardSeguro({
    super.key,
    required this.icone,
    required this.texto,
    required this.botaoTexto,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 328,
      height: 47,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F1F5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(17, 10, 17, 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icone, color: Colors.black, size: 20),
                const SizedBox(width: 10),
                Text(
                  texto,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            GestureDetector(
              onTap: () {

              },
              child: Text(
                botaoTexto,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF830AD1),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}