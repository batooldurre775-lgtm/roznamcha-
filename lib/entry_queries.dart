import 'entry.dart';

enum SortOrder { newestFirst, oldestFirst, titleAToZ }

List<Entry> searchEntries(List<Entry> entries, String query) {
  // TODO 3: Search the list. Trim `query` and make it lower case. Then
  // return a new list with only the entries whose title, in lower case,
  // contains it: `where` keeps the items that pass a test, `contains` is the
  // test, and `toList` makes the list. Replace the `return` line below.
  final q = query.trim().toLowerCase();
  return entries
      .where((entry) => entry.title.toLowerCase().contains(q))
      .toList();
}

List<Entry> sortEntries(List<Entry> entries, SortOrder order) {
  // TODO 4: Sort a copy. `sort` changes the list it is called on, so copy
  // `entries` into a new list first (`[...entries]`) and sort the copy. Give
  // `sort` a function that compares two entries, `a` and `b`, with
  // `compareTo`: by `date` for the two date orders (newest first compares
  // `b` with `a`), and by `title` in lower case for `titleAToZ`. A `switch`
  // on `order` needs a case for each of the three values. Return the copy.
  // Replace the `return` line below.
  final copy = [...entries];
  switch (order) {
    case SortOrder.newestFirst:
      copy.sort((a, b) => b.date.compareTo(a.date));
    case SortOrder.oldestFirst:
      copy.sort((a, b) => a.date.compareTo(b.date));
    case SortOrder.titleAToZ:
      copy.sort(
        (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
      );
  }
  return copy;
}