import 'package:flutter/material.dart';
import 'package:multi_variant_themes_switcher/extensions/context_extensions.dart';

class AnimatedCheckBox extends StatelessWidget {
  const AnimatedCheckBox({
    super.key,
    required this.value,
    required this.onChanged,
  });
  final bool value;
  final Function(bool newValue) onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onChanged(!value);
      },
      child: AnimatedContainer(
        duration: Durations.short2,
        curve: Curves.easeOut,
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: value ? context.colorScheme.surfaceContainer : null,
          shape: BoxShape.circle,
          border: Border.all(
            color: context.colorScheme.surfaceContainer,
            width: 2,
          ),
        ),
        child: AnimatedOpacity(
          duration: Durations.short2,
          curve: Curves.easeOut,
          opacity: value ? 1 : 0,
          child: Icon(
            Icons.check,
            size: 28,
            color: context.colorScheme.brightness == Brightness.light
                ? context.colorScheme.inverseSurface
                : context.colorScheme.surface,
          ),
        ),
      ),
    );
  }
}
