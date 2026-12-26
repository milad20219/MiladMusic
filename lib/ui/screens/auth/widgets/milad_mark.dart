import 'package:flutter/material.dart';

import '../../../../theme/md3e_colors.dart';

/// Milad Music brand mark: the bundled Faravahar logo with headphones
/// (`assets/brand/milad_logo.png`, same artwork as the app icon).
class MiladMark extends StatelessWidget {
  final double size;
  final bool glow;

  const MiladMark({super.key, this.size = 72, this.glow = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.22),
        boxShadow: glow
            ? [
                BoxShadow(
                  color: MD3EColors.spotifyGreen.withAlpha(70),
                  blurRadius: size * 0.6,
                  spreadRadius: -size * 0.12,
                  offset: Offset(0, size * 0.18),
                ),
              ]
            : null,
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        'assets/brand/milad_logo.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.medium,
        semanticLabel: 'Milad Music',
      ),
    );
  }
}
