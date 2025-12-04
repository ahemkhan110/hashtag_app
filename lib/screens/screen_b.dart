import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/phrase_result.dart';
import '../router/app_router.dart';
import '../widgets/hashtag_text.dart';

class ScreenB extends StatefulWidget {
  final PhraseResult? initialResult;

  const ScreenB({super.key, this.initialResult});

  @override
  State<ScreenB> createState() => _ScreenBState();
}

class _ScreenBState extends State<ScreenB> {
  String? _phrase;
  String? _hashtags;

  @override
  void initState() {
    super.initState();
    final PhraseResult? initial = widget.initialResult;
    if (initial != null) {
      _phrase = initial.phrase;
      _hashtags = initial.hashtags;
    }
  }

  Future<void> _openScreenC(BuildContext context) async {
    final PhraseResult? result = await context.push<PhraseResult>(
      ScreenCRoute.path,
    );
    if (result != null) {
      setState(() {
        _phrase = result.phrase;
        _hashtags = result.hashtags;
      });
    }
  }

  void _onDonePressed(BuildContext context) {
    context.go(ScreenARoute.path);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final navigator = Navigator.of(context, rootNavigator: true);
      if (navigator.mounted) {
        showDialog<void>(
          context: navigator.context,
          barrierDismissible: true,
          builder: (BuildContext dialogContext) {
            final theme = Theme.of(dialogContext);
            final colorScheme = theme.colorScheme;
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Row(
                children: [
                  Icon(Icons.celebration, color: colorScheme.primary),
                  const SizedBox(width: 12),
                  const Text('Congratulations!'),
                ],
              ),
              content: const Text(
                'You have completed the navigation flow successfully! 🎉',
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('Awesome!'),
                ),
              ],
            );
          },
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hasData =
        _phrase != null &&
        _phrase!.isNotEmpty &&
        _hashtags != null &&
        _hashtags!.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Screen B',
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
            children: <Widget>[
              ElevatedButton.icon(
                onPressed: () => _openScreenC(context),
                icon: const Icon(Icons.edit),
                label: const Text('Write some phrases'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
              const SizedBox(height: 24),
              if (hasData) ...<Widget>[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.text_fields,
                              color: colorScheme.primary,
                              size: 20,
                            ),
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
                        HashtagText(text: _phrase!),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.tag,
                              color: colorScheme.secondary,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Hashtags',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.secondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        HashtagText(text: _hashtags!),
                      ],
                    ),
                  ),
                ),
              ] else ...<Widget>[
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.inbox_outlined,
                          size: 64,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No phrase added yet',
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tap "Write some phrases" to get started',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.grey.shade500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 24),
              if (hasData)
                ElevatedButton.icon(
                  onPressed: () => _onDonePressed(context),
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Done'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: colorScheme.primaryContainer,
                    foregroundColor: colorScheme.onPrimaryContainer,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
