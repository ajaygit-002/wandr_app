import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../core/constants/app_constants.dart';

/// A PageView-based image carousel with smooth indicators.
class ImageCarousel extends StatefulWidget {
  final List<String> imageUrls;
  final double height;
  final BorderRadius? borderRadius;
  final String? heroTag;
  final bool autoPlay;

  const ImageCarousel({
    super.key,
    required this.imageUrls,
    this.height = 260,
    this.borderRadius,
    this.heroTag,
    this.autoPlay = false,
  });

  @override
  State<ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  late PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: 1.0);

    if (widget.autoPlay && widget.imageUrls.length > 1) {
      _startAutoPlay();
    }
  }

  void _startAutoPlay() {
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted && _controller.hasClients) {
        final next = ((_controller.page?.round() ?? 0) + 1) %
            widget.imageUrls.length;
        _controller.animateToPage(
          next,
          duration: AppConstants.normalAnimation,
          curve: Curves.easeInOut,
        );
        _startAutoPlay();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final radius =
        widget.borderRadius ?? BorderRadius.circular(AppConstants.radiusLG);

    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        ClipRRect(
          borderRadius: radius,
          child: SizedBox(
            height: widget.height,
            child: PageView.builder(
              controller: _controller,
              itemCount: widget.imageUrls.length,
              itemBuilder: (context, index) {
                final imageWidget = CachedNetworkImage(
                  imageUrl: widget.imageUrls[index],
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: widget.height,
                  placeholder: (_, _) => Container(
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest,
                    child: const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                  errorWidget: (_, _, _) => Container(
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest,
                    child: const Icon(Icons.image_outlined, size: 40),
                  ),
                );

                if (index == 0 && widget.heroTag != null) {
                  return Hero(tag: widget.heroTag!, child: imageWidget);
                }
                return imageWidget;
              },
            ),
          ),
        ),

        // Page indicator
        if (widget.imageUrls.length > 1)
          Positioned(
            bottom: 12,
            child: SmoothPageIndicator(
              controller: _controller,
              count: widget.imageUrls.length,
              effect: ExpandingDotsEffect(
                dotHeight: 6,
                dotWidth: 6,
                activeDotColor: Colors.white,
                dotColor: Colors.white.withValues(alpha: 0.5),
                expansionFactor: 3,
              ),
            ),
          ),
      ],
    );
  }
}
