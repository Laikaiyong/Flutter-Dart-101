import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter101/src/app/app_keys.dart';
import 'package:flutter101/src/logic/discovery_notifier.dart';

enum _LearningTrack { uiBasics, stateFlow, asyncData }

extension _LearningTrackX on _LearningTrack {
  String get label {
    switch (this) {
      case _LearningTrack.uiBasics:
        return 'Casual';
      case _LearningTrack.stateFlow:
        return 'Serious';
      case _LearningTrack.asyncData:
        return 'New Friends';
    }
  }
}

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  late final TextEditingController _noteController;

  bool _dailyReminderEnabled = true;
  DateTime? _reminderDate;
  TimeOfDay? _reminderTime;
  int _dailyGoalMinutes = 20;
  _LearningTrack _selectedTrack = _LearningTrack.uiBasics;

  final Map<String, bool> _componentChecklist = <String, bool>{
    'Bio is clear and authentic': true,
    'Top interests are selected': true,
    'Discovery distance is set': false,
    'Online-only preference is set': false,
    'Date reminder schedule is set': false,
    'Photos/media are reviewed': false,
    'First message opener is ready': false,
  };

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController();
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  double get _componentProgress {
    final total = _componentChecklist.length;
    if (total == 0) {
      return 0;
    }

    final done = _componentChecklist.values.where((checked) => checked).length;
    return done / total;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(discoveryNotifierProvider);
    final notifier = ref.read(discoveryNotifierProvider.notifier);

    if (_noteController.text != state.profileNote) {
      _noteController.text = state.profileNote;
      _noteController.selection = TextSelection.fromPosition(
        TextPosition(offset: _noteController.text.length),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Text('My Profile', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SwitchListTile(
                  key: AppKeys.onlyOnlineSwitch,
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Show online profiles only'),
                  value: state.onlyOnline,
                  onChanged: notifier.setOnlyOnline,
                ),
                const SizedBox(height: 8),
                Text('Max distance: ${state.maxDistanceKm.round()} km'),
                Slider(
                  key: AppKeys.maxDistanceSlider,
                  value: state.maxDistanceKm,
                  min: 2,
                  max: 50,
                  divisions: 24,
                  onChanged: notifier.setMaxDistance,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Status note',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                TextField(
                  key: AppKeys.profileNoteField,
                  controller: _noteController,
                  minLines: 3,
                  maxLines: 6,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Drop your vibe for potential matches...',
                  ),
                  onChanged: notifier.updateProfileNote,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Dating preferences',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                SegmentedButton<_LearningTrack>(
                  segments: _LearningTrack.values
                      .map(
                        (track) => ButtonSegment<_LearningTrack>(
                          value: track,
                          label: Text(track.label),
                        ),
                      )
                      .toList(growable: false),
                  selected: <_LearningTrack>{_selectedTrack},
                  onSelectionChanged: (value) {
                    setState(() => _selectedTrack = value.first);
                  },
                ),
                const SizedBox(height: 8),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Enable date reminder'),
                  subtitle: const Text('Get a reminder to check new matches'),
                  value: _dailyReminderEnabled,
                  onChanged: (value) {
                    if (value == null) {
                      return;
                    }
                    setState(() => _dailyReminderEnabled = value);
                  },
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    OutlinedButton.icon(
                      onPressed: _pickReminderDate,
                      icon: const Icon(Icons.calendar_today_outlined),
                      label: Text(
                        _reminderDate == null
                            ? 'Pick free date'
                            : _formatDate(_reminderDate!),
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: _pickReminderTime,
                      icon: const Icon(Icons.access_time_outlined),
                      label: Text(
                        _reminderTime == null
                            ? 'Best chat time'
                            : _formatTime(_reminderTime!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<int>(
                  initialValue: _dailyGoalMinutes,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Daily swipe time goal (minutes)',
                  ),
                  items: const <int>[15, 20, 30, 45, 60]
                      .map(
                        (value) => DropdownMenuItem<int>(
                          value: value,
                          child: Text('$value minutes'),
                        ),
                      )
                      .toList(growable: false),
                  onChanged: (value) {
                    if (value == null) {
                      return;
                    }
                    setState(() => _dailyGoalMinutes = value);
                  },
                ),
                const SizedBox(height: 10),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.track_changes_outlined),
                  title: Text('Current vibe: ${_selectedTrack.label}'),
                  subtitle: Text(
                    'Reminder ${_dailyReminderEnabled ? 'on' : 'off'} · Goal $_dailyGoalMinutes min/day',
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Profile readiness checklist',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(value: _componentProgress),
                const SizedBox(height: 6),
                Text(
                  '${(_componentProgress * 100).round()}% completed',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 6),
                ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  childrenPadding: EdgeInsets.zero,
                  title: const Text('Review profile setup'),
                  subtitle: const Text('Mark what is ready before you swipe'),
                  children: _componentChecklist.entries
                      .map((entry) {
                        return CheckboxListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          value: entry.value,
                          title: Text(entry.key),
                          onChanged: (next) {
                            if (next == null) {
                              return;
                            }
                            setState(() {
                              _componentChecklist[entry.key] = next;
                            });
                          },
                        );
                      })
                      .toList(growable: false),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Reset account data',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                const Text(
                  'Clear swipes, matches, bio, and settings to start fresh.',
                ),
                const SizedBox(height: 10),
                FilledButton.tonalIcon(
                  key: AppKeys.resetProgressButton,
                  onPressed: () => _confirmReset(notifier),
                  icon: const Icon(Icons.restore),
                  label: const Text('Reset profile'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _pickReminderDate() async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
      initialDate: _reminderDate ?? now,
    );

    if (selected == null || !mounted) {
      return;
    }

    setState(() => _reminderDate = selected);
  }

  Future<void> _pickReminderTime() async {
    final selected = await showTimePicker(
      context: context,
      initialTime: _reminderTime ?? TimeOfDay.now(),
    );

    if (selected == null || !mounted) {
      return;
    }

    setState(() => _reminderTime = selected);
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  String _formatTime(TimeOfDay time) {
    return MaterialLocalizations.of(context).formatTimeOfDay(time);
  }

  Future<void> _confirmReset(DiscoveryNotifier notifier) async {
    final shouldReset = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Reset account data?'),
          content: const Text(
            'This clears likes, matches, profile note, and preferences.',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Reset'),
            ),
          ],
        );
      },
    );

    if (shouldReset != true) {
      return;
    }

    await notifier.clearAllProgress();
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile data has been reset.')),
    );
  }
}
