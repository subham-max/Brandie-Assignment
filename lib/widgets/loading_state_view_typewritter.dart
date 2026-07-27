import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_text_styles.dart';

class TypewriterMessages extends StatefulWidget {
  final List<String> messages;
  final VoidCallback onAllMessagesShown;

  const TypewriterMessages({
    super.key,
    required this.messages,
    required this.onAllMessagesShown,
  });

  @override
  State<TypewriterMessages> createState() => _TypewriterMessagesState();
}

class _TypewriterMessagesState extends State<TypewriterMessages>
    with SingleTickerProviderStateMixin {
  static const Duration _typeSpeed = Duration(milliseconds: 30);
  static const Duration _deleteSpeed = Duration(milliseconds: 16);
  static const Duration _holdDuration = Duration(milliseconds: 1000);
  static const Duration _gapBetweenMessages = Duration(milliseconds: 150);

  String _displayedText = '';
  int _messageIndex = 0;
  Timer? _timer;

  late final AnimationController _caretController;

  @override
  void initState() {
    super.initState();
    _caretController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _typeMessage(widget.messages[0]);
  }

  void _typeMessage(String fullText) {
    int charCount = 0;
    _timer = Timer.periodic(_typeSpeed, (timer) {
      if (!mounted) return;
      charCount++;
      setState(() => _displayedText = fullText.substring(0, charCount));
      if (charCount >= fullText.length) {
        timer.cancel();
        _timer = Timer(_holdDuration, () => _deleteMessage(fullText));
      }
    });
  }

  void _deleteMessage(String fullText) {
    int charCount = fullText.length;
    _timer = Timer.periodic(_deleteSpeed, (timer) {
      if (!mounted) return;
      charCount--;
      setState(() {
        _displayedText = charCount > 0 ? fullText.substring(0, charCount) : '';
      });
      if (charCount <= 0) {
        timer.cancel();
        final bool isLastMessage = _messageIndex >= widget.messages.length - 1;
        if (isLastMessage) {
          widget.onAllMessagesShown();
        } else {
          _timer = Timer(_gapBetweenMessages, () {
            if (!mounted) return;
            _messageIndex++;
            _typeMessage(widget.messages[_messageIndex]);
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _caretController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final baseStyle = AppTextStyles.loadingTitle.copyWith(
      fontWeight: FontWeight.w800,
      fontSize: (AppTextStyles.loadingTitle.fontSize ?? 22) + 4,
      height: 1.15,
      letterSpacing: -0.2,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 44),
      child: SizedBox(
        height: 80,
        child: Center(
          child: RichText(
            textAlign: TextAlign.center,
            maxLines: 2,
            text: TextSpan(
              style: baseStyle,
              children: [
                TextSpan(text: _displayedText),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: FadeTransition(
                    opacity: _caretController,
                    child: Container(
                      width: 3,
                      height: (baseStyle.fontSize ?? 26) * 0.9,
                      margin: const EdgeInsets.only(left: 3),
                      decoration: BoxDecoration(
                        color: baseStyle.color ?? Colors.black,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}