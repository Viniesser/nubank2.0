import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CardPersonalizado extends StatelessWidget {
  final String texto;

  const CardPersonalizado({super.key, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 90,
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F1F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: RichText(
        text: TextSpan(
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
          children: _formatarTexto(texto),
        ),
      ),
    );
  }

  List<TextSpan> _formatarTexto(String texto) {
    if (texto.contains("R\$ 18.000,00")) {
      return [
        const TextSpan(text: "Você tem até "),
        const TextSpan(
          text: "R\$ 18.000,00",
          style: TextStyle(
            color: Color(0xFF830AD1),
            fontWeight: FontWeight.w600,
          ),
        ),
        const TextSpan(text: " disponíveis para empréstimo."),
      ];
    }

    if (texto.contains("Faça um convite")) {
      return [
        const TextSpan(text: "Salve seus amigos da burocracia. "),
        const TextSpan(
          text: "Faça um convite...",
          style: TextStyle(
            color: Color(0xFF830AD1),
            fontWeight: FontWeight.w600,
          ),
        ),
      ];
    }

    return [TextSpan(text: texto)];
  }
}