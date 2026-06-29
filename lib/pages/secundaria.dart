import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubank_clone_app/models/carteira.dart';
import 'package:nubank_clone_app/models/usuario.dart';
import 'package:nubank_clone_app/widgets/card_personalizado.dart';
import 'package:nubank_clone_app/widgets/card_seguro.dart';
import 'package:nubank_clone_app/widgets/card_descubra_mais.dart';

class Secundaria extends StatefulWidget {
  const Secundaria({super.key});

  @override
  State<Secundaria> createState() => _SecundariaState();
}

class _SecundariaState extends State<Secundaria> {
  final Carteira _carteira = Carteira(47850.73, 389.40, 5200.00, 18000.0);
  late final Usuario _usuario = Usuario('Vinicius', 27, _carteira);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 150,
        backgroundColor: const Color(0xFF830AD1),
        automaticallyImplyLeading: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 45,
                  width: 45,
                  decoration: const BoxDecoration(
                    color: Color(0xFF9B03FE),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.person_outlined, color: Colors.white),
                ),
                Row(
                  children: [
                    Image.asset('assets/images/icone_visibilidade.png', width: 25),
                    const SizedBox(width: 15),
                    Image.asset('assets/images/icone_suporte.png', width: 25),
                    const SizedBox(width: 15),
                    Image.asset('assets/images/icone_indicacao.png', width: 25),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 25),
            Text(
              'Olá, ${_usuario.nome}',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Conta',
                            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
                        const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text('R\$ ${_usuario.carteira.saldo.toStringAsFixed(2)}',
                        style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildShortcut('assets/images/icone_pix.png', 'Área Pix'),
                    _buildShortcut('assets/images/icone_pagamento.png', 'Pagar'),
                    _buildShortcut('assets/images/icone_credito.png', 'Pegar\nemprestado'),
                    _buildShortcut('assets/images/icone_transferencia.png', 'Transferir'),
                    _buildShortcut('assets/images/icone_deposito.png', 'Depositar'),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F1F5),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Image.asset('assets/images/cartoes_usuario.png', width: 25),
                      const SizedBox(width: 15),
                      Text('Meus cartões',
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 25),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: const [
                    CardPersonalizado(texto: "Você tem até R\$ 18.000,00 disponíveis para empréstimo."),
                    CardPersonalizado(texto: "Salve seus amigos da burocracia. Faça um convite..."),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Divider(thickness: 1, color: Color(0xFFF0F1F5)),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Cartão de crédito',
                          style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
                        ),
                        const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Fatura atual',
                      style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF848389)
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'R\$ 389,40',
                      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        style: GoogleFonts.poppins(fontSize: 10, color: const Color(0xFF848389)),
                        children: const [
                          TextSpan(text: 'Limite disponível de R\$ '),
                          TextSpan(text: '5.200,00'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF0F1F5),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: Text(
                        "Parcelar compras",
                        style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Divider(thickness: 1, color: Color(0xFFF0F1F5)),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Emprestimo',
                          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                        const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Valor disponível de até',
                      style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF848389)
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'R\$ ${_usuario.carteira.emprestimo.toStringAsFixed(2)}',
                      style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF848389)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Divider(thickness: 1, color: Color(0xFFF0F1F5)),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Investimentos',
                          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                        const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'O jeito Nu de investir: sem asteriscos, linguagem fácil e a partir de R\$1. Saiba mais.',
                      style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF848389),
                          height: 1.4
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Divider(thickness: 1, color: Color(0xFFF0F1F5)),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Seguros',
                          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Proteção para você cuidar do que importa',
                      style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF848389)
                      ),
                    ),
                    const SizedBox(height: 15),
                    const CardSeguro(
                      icone: Icons.favorite_border,
                      texto: 'Seguro vida',
                      botaoTexto: 'Conhecer',
                    ),
                    const CardSeguro(
                      icone: Icons.smartphone,
                      texto: 'Seguro celular',
                      botaoTexto: 'Conhecer',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Divider(thickness: 1, color: Color(0xFFF0F1F5)),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Shopping',
                          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                        const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Vantagens exclusivas das nossas marcas preferidas',
                      style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF848389)
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Divider(thickness: 1, color: Color(0xFFF0F1F5)),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Descubra mais',
                      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 16),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        spacing: 19,
                        children: const [
                          CardDescubraMais(
                            imagem: 'https://t.ctcdn.com.br/_ID8D4u7g3sekBcjMTyLQM3YPUk=/1024x576/smart/i481639.jpeg',
                            textoTitulo: 'Parcele compras no app',
                            textoDescricao: 'Descontos em compras à vista no crédito, controle total...',
                            textoBotao: 'Conhecer',
                          ),
                          CardDescubraMais(
                            imagem: 'https://blog.nu.com.mx/wp-content/uploads/2021/06/RodadaInvestimentoMX_1_1440x600.png',
                            textoTitulo: 'Portabilidade de salário',
                            textoDescricao: 'Sua liberdade financeira começa with você escolhend...',
                            textoBotao: 'Conhecer',
                          ),
                          CardDescubraMais(
                            imagem: 'https://t.ctcdn.com.br/oZi6mSMA-vF605JKPYqjpylbu-c=/1024x576/smart/i585708.jpeg',
                            textoTitulo: 'Indique seus amigos',
                            textoDescricao: 'Mostre aos seus amigos como é fácil ter uma vida sem...',
                            textoBotao: 'Indicar amigos',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShortcut(String iconPath, String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset('assets/images/circulo_fundo.png', width: 70),
              Image.asset(iconPath, width: 28),
            ],
          ),
          const SizedBox(height: 10),
          Text(label,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}