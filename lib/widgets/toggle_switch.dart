import 'dart:async';

import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:test_themes_switcher/constants/app_colors.dart';
import 'package:test_themes_switcher/extensions/context_extensions.dart';

class ToggleSwitch<T> extends StatelessWidget {
  const ToggleSwitch({
    super.key,
    required this.value,
    required this.values,
    this.customIconBuilder,
    this.onChanged,
    this.animationDuration = Durations.medium2,
    this.iconAnimationDuration = Durations.medium3,
  });
  final T value;
  final Iterable<T> values;
  final Widget Function(
    BuildContext,
    AnimatedToggleProperties<T>,
    DetailedGlobalToggleProperties<T>,
  )?
  customIconBuilder;
  final FutureOr<void> Function(T)? onChanged;
  final Duration animationDuration;
  final Duration iconAnimationDuration;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 20,
      children: [
        //* TOOGLE SWITCH
        SizedBox(
          height: 56,
          child: AnimatedToggleSwitch.size(
            current: value,
            values: values.toList(),
            customIconBuilder: customIconBuilder,
            iconOpacity: 1,
            iconAnimationDuration: iconAnimationDuration,
            animationDuration: animationDuration,
            borderWidth: 0,
            indicatorSize: Size.fromWidth(MediaQuery.widthOf(context) * .35),
            selectedIconScale: 1,
            style: ToggleStyle(
              borderRadius: BorderRadius.circular(999),
              indicatorColor: context.colorScheme.surfaceContainerHigh,
              backgroundColor: context.colorScheme.surfaceContainer,
            ),

            onChanged: onChanged,
          ),
        ),

        //* CIRCULAR INDICATOR
        Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 2,
          children: List<Widget>.generate(values.length, (index) {
            final double size = 10;
            final currentValue = values.elementAt(index);
            final isSelected = currentValue == value;

            return AnimatedContainer(
              duration: animationDuration,
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: isSelected
                    ? Theme.of(context).colorScheme.onSurface
                    : Theme.of(context).colorScheme.surfaceContainer,
                shape: BoxShape.circle,
              ),
            );
          }),
        ),
      ],
    );
  }
}
