import 'package:flutter/material.dart';
import 'package:insta_pitch/utils/center_cut_path.dart';

class GradientBorderButton extends StatefulWidget {
  final Widget child;
  final List<Color> colors;
  final VoidCallback? onPressed;

  const GradientBorderButton({
    super.key,
    required this.child,
    required this.colors,
    this.onPressed,
  });

  @override
  State<GradientBorderButton> createState() => _GradientBorderButtonState();
}

class _GradientBorderButtonState extends State<GradientBorderButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _gradientAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    _gradientAnimation = Tween<double>(begin: 0, end: 1).animate(_controller)
      ..addListener(() {
        setState(() {});
      });

    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onPressed,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: SizedBox(
        height: 56,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                  child: Center(child: widget.child),
                ),
                ClipPath(
                  clipper: CenterCutPath(
                    borderRadius: BorderRadius.circular(16),
                    thickness: 2,
                  ),
                  child: AnimatedBuilder(
                    animation: _gradientAnimation,
                    builder: (context, child) {
                      return Stack(
                        children: [
                          Container(
                            width: constraints.maxWidth,
                            height: constraints.maxHeight,
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.all(
                                Radius.circular(24),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: widget.colors[1].withValues(
                                    alpha: 0.5,
                                  ),
                                  offset: const Offset(0, 0),
                                  blurRadius: 3,
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(16),
                              ),
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  for (int i = 0; i < widget.colors.length; i++)
                                    widget.colors[i].withValues(
                                      alpha:
                                          (i + _gradientAnimation.value) %
                                          widget.colors.length,
                                    ),
                                ],
                                transform: GradientRotation(
                                  _gradientAnimation.value * 2 * 3.14159,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
