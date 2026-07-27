import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class PostImageCarousel extends StatefulWidget {
  final List<String> imageUrls;
  final ValueChanged<int>? onPageChanged;

  const PostImageCarousel({
    super.key,
    required this.imageUrls,
    this.onPageChanged,
  });

  @override
  State<PostImageCarousel> createState() => _PostImageCarouselState();
}

class _PostImageCarouselState extends State<PostImageCarousel> {
  late final PageController _controller;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handlePageChanged(int index) {
    setState(() => _currentIndex = index);
    widget.onPageChanged?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PageView.builder(
          controller: _controller,
          scrollDirection: Axis.vertical,
          itemCount: widget.imageUrls.length,
          onPageChanged: _handlePageChanged,
          itemBuilder: (context, index) {
            return Image.asset(
              widget.imageUrls[index],
              fit: BoxFit.cover,
              width: double.infinity,
              errorBuilder: (context, error, stackTrace) => Container(
                color: AppColors.divider,
                child: const Icon(Icons.image_not_supported_outlined),
              ),
            );
          },
        ),
        Positioned(
          right: 14,
          top: 0,
          bottom: 0,
          child: Center(
            child: _DotIndicator(
              count: widget.imageUrls.length,
              activeIndex: _currentIndex,
            ),
          ),
        ),
      ],
    );
  }
}

/// Active dot: solid filled mint green, larger.
/// Inactive dot: hollow white ring, smaller.
/// Matches the design's clear on/off contrast (previously too subtle).
class _DotIndicator extends StatelessWidget {
  final int count;
  final int activeIndex;

  const _DotIndicator({required this.count, required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (index) {
        final bool isActive = index == activeIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(vertical: 4),
          width: isActive ? 12 : 9,
          height: isActive ? 12 : 9,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? AppColors.primaryMintDark : Colors.transparent,
            border: isActive
                ? null
                : Border.all(color: Colors.white, width: 1.5),
          ),
        );
      }),
    );
  }
}