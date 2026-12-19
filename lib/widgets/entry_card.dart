import 'package:material_ui/material_ui.dart';

import '../entry.dart';
import 'mood_icon.dart';

class EntryCard extends StatelessWidget {
  const EntryCard({super.key, required this.entry, required this.onTap});

  final Entry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        // TODO 2: Give the ListTile three more parameters, as on the design
        // sheet: `leading`, an Icon that shows `moodIcon(entry.mood)`;
        // `subtitle`, a Text with `formatDate(entry.date)`; and `trailing`,
        // a Text with `entry.mood.label`. `moodIcon` is in mood_icon.dart, in
        // this folder: import it.
        leading: Icon(moodIcon(entry.mood)),
        title: Text(entry.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(formatDate(entry.date)),
        trailing: Text(entry.mood.label),
        onTap: onTap,
      ),
    );
  }
}