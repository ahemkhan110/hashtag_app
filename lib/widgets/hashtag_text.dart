import 'package:flutter/material.dart';

class HashtagText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextStyle? hashtagStyle;
  final TextAlign textAlign;

  const HashtagText({
    super.key,
    required this.text,
    this.style,
    this.hashtagStyle,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final TextStyle baseStyle =
        style ?? Theme.of(context).textTheme.bodyLarge ?? const TextStyle();
    final TextStyle tagStyle =
        hashtagStyle ??
        baseStyle.copyWith(
          color: colorScheme.primary,
          fontWeight: FontWeight.w600,
        );

    return Text.rich(
      TextSpan(children: buildHashtagSpans(text, baseStyle, tagStyle)),
      textAlign: textAlign,
    );
  }
}

List<InlineSpan> buildHashtagSpans(
  String text,
  TextStyle baseStyle,
  TextStyle hashtagStyle,
) {
  final List<InlineSpan> spans = <InlineSpan>[];
  final RegExp exp = RegExp(r'(?<!\w)#\w+');
  int currentIndex = 0;

  for (final RegExpMatch match in exp.allMatches(text)) {
    if (match.start > currentIndex) {
      spans.add(
        TextSpan(
          text: text.substring(currentIndex, match.start),
          style: baseStyle,
        ),
      );
    }

    spans.add(
      TextSpan(
        text: text.substring(match.start, match.end),
        style: hashtagStyle,
      ),
    );
    currentIndex = match.end;
  }

  if (currentIndex < text.length) {
    spans.add(TextSpan(text: text.substring(currentIndex), style: baseStyle));
  }

  return spans;
}
