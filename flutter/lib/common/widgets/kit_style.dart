// Remoto Support Kit: piezas visuales de la familia IT Support Kit (la misma paleta y forma que el kit de escritorio).
// Tarjetas redondeadas con borde, encabezado con ícono en baldosa, botón con degradé azul-cian y fondo con degradé.
import 'package:flutter/material.dart';

class KitColors {
  KitColors._();
  static const Color bg = Color(0xFF0A1B3A);
  static const Color bgDeep = Color(0xFF071530);
  static const Color surface = Color(0xFF102A52);
  static const Color surfaceSoft = Color(0xFF0D2247);
  static const Color line = Color(0xFF24457A);
  static const Color text = Color(0xFFEAF2FF);
  static const Color muted = Color(0xFF8FA6C8);
  static const Color accent = Color(0xFF2A9BFF);
  static const Color cyan = Color(0xFF22D3EE);
  static const Color gradA = Color(0xFF1FB8F0); // firma de Remoto: cian → menta (el kit usa azul → cian)
  static const Color gradB = Color(0xFF34E3B0);
}

/// Fondo de la ventana: degradé azul marino como el del kit.
class KitBackground extends StatelessWidget {
  final Widget child;
  const KitBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    if (Theme.of(context).brightness != Brightness.dark) return child;
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF10305E), KitColors.bg, KitColors.bgDeep],
          stops: [0.0, 0.45, 1.0],
        ),
      ),
      child: child,
    );
  }
}

/// Tarjeta del kit: superficie azul, borde fino y esquinas de 14.
class KitCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  const KitCard(
      {super.key,
      required this.child,
      this.padding = const EdgeInsets.all(16),
      this.margin = EdgeInsets.zero});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: dark ? KitColors.surface.withOpacity(0.92) : Colors.white,
        border: Border.all(
            color: dark ? const Color(0xFF2B5C9E) : const Color(0xFFD6E2F5), width: 1),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(dark ? 0.28 : 0.06),
              blurRadius: 18,
              offset: const Offset(0, 6)),
          // toque neón: halo cian muy suave alrededor de la tarjeta
          if (dark)
            BoxShadow(
                color: KitColors.cyan.withOpacity(0.10),
                blurRadius: 22,
                spreadRadius: 0.5),
        ],
      ),
      child: child,
    );
  }
}

/// Texto con brillo neón (para el ID).
const List<Shadow> kitNeonGlow = [
  Shadow(color: Color(0x9922D3EE), blurRadius: 14),
  Shadow(color: Color(0x5522D3EE), blurRadius: 28),
];

/// Baldosa con ícono y degradé (la misma que encabeza cada módulo del kit).
class KitIconTile extends StatelessWidget {
  final IconData icon;
  final double size;
  const KitIconTile({super.key, required this.icon, this.size = 42});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.28),
        gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [KitColors.gradA, KitColors.gradB]),
        boxShadow: [
          BoxShadow(
              color: KitColors.cyan.withOpacity(0.30),
              blurRadius: 14,
              offset: const Offset(0, 3)),
        ],
      ),
      child: Icon(icon, color: Colors.white, size: size * 0.55),
    );
  }
}

/// Encabezado de sección: baldosa + título + bajada.
class KitHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const KitHeader(
      {super.key,
      required this.icon,
      required this.title,
      required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        KitIconTile(icon: icon),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: dark ? KitColors.text : const Color(0xFF0F172A))),
              const SizedBox(height: 2),
              Text(subtitle,
                  style: TextStyle(
                      fontSize: 12.5,
                      color: dark ? KitColors.muted : const Color(0xFF55657E))),
            ],
          ),
        ),
      ],
    );
  }
}

/// Botón principal con el degradé azul-cian del kit.
class KitGradientButton extends StatefulWidget {
  final String text;
  final IconData? icon;
  final VoidCallback onPressed;
  final double height;
  const KitGradientButton(
      {super.key,
      required this.text,
      required this.onPressed,
      this.icon,
      this.height = 38});

  @override
  State<KitGradientButton> createState() => _KitGradientButtonState();
}

class _KitGradientButtonState extends State<KitGradientButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          height: widget.height,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(
                colors: _hover
                    ? const [Color(0xFF45C8F5), Color(0xFF5BF0C4)]
                    : const [KitColors.gradA, KitColors.gradB]),
            boxShadow: [
              BoxShadow(
                  color: KitColors.gradB.withOpacity(_hover ? 0.45 : 0.25),
                  blurRadius: _hover ? 16 : 10,
                  offset: const Offset(0, 3)),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, color: const Color(0xFF04192E), size: 18),
                const SizedBox(width: 8),
              ],
              Text(widget.text,
                  style: const TextStyle(
                      color: Color(0xFF04192E),
                      fontWeight: FontWeight.w800,
                      fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Marca arriba del panel izquierdo: ícono + "Remoto" + "Support Kit".
class KitBrand extends StatelessWidget {
  const KitBrand({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset('assets/icon.png', width: 40, height: 40),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(children: [
                TextSpan(
                    text: 'Remoto ',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color:
                            dark ? KitColors.text : const Color(0xFF0F172A))),
                const TextSpan(
                    text: 'Kit',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: KitColors.cyan)),
              ]),
            ),
            Text('de IT Support Kit',
                style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 0.3,
                    color: dark ? KitColors.muted : const Color(0xFF55657E))),
          ],
        ),
      ],
    );
  }
}
