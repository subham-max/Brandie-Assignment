import 'package:flutter/material.dart';
import '../models/smart_post_model.dart';
import '../theme/app_text_styles.dart';
import 'social_icon_button.dart';

class QuickShareRow extends StatelessWidget {
  final List<ShareDestination> destinations;
  final ValueChanged<ShareDestination> onDestinationTap;

  const QuickShareRow({
    super.key,
    required this.destinations,
    required this.onDestinationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Quick share to:',
          style: AppTextStyles.quickShareLabel,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: SizedBox(
            height: 32,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: destinations.length,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                return SocialIconButton(
                  destination: destinations[index],
                  onTap: () => onDestinationTap(destinations[index]),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}