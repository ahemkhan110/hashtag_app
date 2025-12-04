import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/phrase_result.dart';

class HashtagTextController extends TextEditingController {
  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    bool? withComposing,
  }) {
    final text = value.text;
    final spans = <TextSpan>[];
    final regex = RegExp(r'#\w+');

    int start = 0;

    for (final match in regex.allMatches(text)) {
      if (match.start > start) {
        spans.add(
          TextSpan(text: text.substring(start, match.start), style: style),
        );
      }

      final colorScheme = Theme.of(context).colorScheme;
      spans.add(
        TextSpan(
          text: match.group(0),
          style: style?.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      );

      start = match.end;
    }

    if (start < text.length) {
      spans.add(TextSpan(text: text.substring(start), style: style));
    }

    return TextSpan(children: spans);
  }
}

class ScreenC extends StatefulWidget {
  const ScreenC({super.key});

  @override
  State<ScreenC> createState() => _ScreenCState();
}

class _ScreenCState extends State<ScreenC> {
  late HashtagTextController controller;
  late TextEditingController hashtagsController;

  @override
  void initState() {
    super.initState();
    controller = HashtagTextController();
    hashtagsController = TextEditingController();
    controller.addListener(_updateHashtagsFromText);
  }

  @override
  void dispose() {
    controller
      ..removeListener(_updateHashtagsFromText)
      ..dispose();
    hashtagsController.dispose();
    super.dispose();
  }

  void _updateHashtagsFromText() {
    final text = controller.text;
    final regex = RegExp(r'#\w+');

    final tags = <String>{};
    for (final match in regex.allMatches(text)) {
      final tag = match.group(0);
      if (tag != null && tag.isNotEmpty) {
        tags.add(tag);
      }
    }

    hashtagsController.text = tags.join(' ');
  }

  void _onSubmit() {
    final String phrase = controller.text.trim();

    final String rawTags = hashtagsController.text;
    final List<String> tokens = rawTags
        .split(RegExp(r'\s+'))
        .where((String t) => t.trim().isNotEmpty)
        .toList();
    final List<String> normalizedTags = tokens
        .map((String t) => t.startsWith('#') ? t.trim() : '#${t.trim()}')
        .toList();

    final result = PhraseResult(
      phrase: phrase,
      hashtags: normalizedTags.join(' '),
    );

    context.pop(result);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Screen C',
          style: TextStyle(
            color: colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: IconThemeData(color: colorScheme.primary),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(Icons.text_fields, color: colorScheme.primary, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Phrase',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                maxLines: 3,
                minLines: 2,
                cursorColor: colorScheme.primary,
                style: const TextStyle(fontSize: 16, height: 1.5),
                decoration: InputDecoration(
                  hintText: "Type something with #hashtags...",
                  helperText: 'Hashtags will be highlighted automatically',
                  helperMaxLines: 2,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Icon(Icons.tag, color: colorScheme.primary, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Hashtags',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: hashtagsController,
                maxLines: 3,
                minLines: 2,
                style: TextStyle(
                  fontSize: 16,
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w600,
                  height: 1.5,
                ),
                decoration: InputDecoration(
                  hintText: "#flutter #dart #mobile",
                  hintStyle: TextStyle(
                    fontSize: 16,
                    height: 1.5,
                    fontWeight: FontWeight.normal,
                  ),
                  helperText: 'Auto-populated from phrase, or edit manually',
                  helperMaxLines: 2,
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: _onSubmit,
                icon: const Icon(Icons.send),
                label: const Text('Submit'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
