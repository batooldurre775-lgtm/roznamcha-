# AI log

This file is part of your submission from week 5. Add one entry for each time AI helped you in a way that mattered: it wrote code you kept, it explained something you were stuck on, or it gave you an answer that turned out to be wrong.

Your teacher grades this log for honesty and for what you noticed, not for its length. "AI wrote this and I fixed two bugs" is a good entry. If you didn't use AI for a week's work, write that under the week's heading.

Copy the five lines below for each entry, and fill them in.

## Week 5

Entry 1 is required this week. Step 8 of the handout tells you what to do.

### Entry 1: two solutions, compared

- **The prompt (or a summary of it):** I asked AI for two ways to write TODO 4, `sortEntries` in `lib/entry_queries.dart`, and to compare them.
- **What the AI produced:** Two solutions. One used a `switch` on `order` with a case for each of `newestFirst`, `oldestFirst` and `titleAToZ`. The other used `if / else if`. Both copied the list with `[...entries]` first, then sorted the copy with `compareTo`, comparing `b` with `a` for newest first and titles in lower case for A to Z.
- **What was wrong or missing, and how I found it:** Nothing was wrong in the two solutions themselves, but earlier AI had rewritten whole files instead of only the TODOs, and changed given code and even test files. I found it from `flutter test`: the starter should give `+31 -21`, but I got `+16 -31`, and `git status` showed almost every file changed.
- **What I changed:** I chose the `switch` solution because the three cases are clear to read and Dart checks that no case is missing. I also restored the starter with `git restore .`, deleted extra folders AI had made, and then only filled in the seven TODOs, keeping the TODO comments.
- **One thing I learned:** `sort` changes the list it is called on, so I must sort a copy, otherwise the original entries change order. I also learned to check `git status` and the test summary line to see if AI changed files it should not change.

### Entry 2: fixing the broken starter

- **The prompt (or a summary of it):** I showed AI my `flutter test` output and asked why the tests were not passing.
- **What the AI produced:** It pointed out a `)` instead of `}` at the end of `lib/app_flow.dart`, and then that given files and test files had been changed.
- **What was wrong or missing, and how I found it:** Fixing only the bracket was not enough. The tests went from `+10 -20` to `+16 -31`, still not the starter's `+31 -21`.
- **What I changed:** I restored all files to the starter, removed the extra `lib/models` and `lib/services` folders and `out.txt`, and redid TODO 1 to 7 one file at a time.
- **One thing I learned:** One error in `lib/` stops whole test files from loading, so I should fix compile errors and run `flutter analyze` before reading test failures. After the TODOs, all 52 tests passed and analyze showed no issues.
## Week 6
Entry 1 is required this week. Steps 6 and 7 of the handout tell you what to do.
### Entry 1: a model class from JSON, checked with a test
- **The prompt (or a summary of it):** I showed the AI lib/weather.dart TODO 1 and asked how to fill Weather.fromJson from the Open-Meteo JSON.
- **What the AI produced:** Code reading json['current'] and json['current_units'], then temperature_2m as a double and its unit as a String.
- **What was wrong or missing, and how I found it:** My own test first used a made-up 41.5 and I typed temperature_41.5, then temperature2m without the underscore. The test failed with a Null cast error, which showed the key name was wrong.
- **What I changed:** I opened the real Open-Meteo address for Lahore, used its real 19.1, fixed the key to temperature_2m, and renamed the test to A day in Lahore.
- **One thing I learned:** JSON keys must match exactly, including the underscore, or the value comes back null.
### Entry 2: the screenshot name and push
- **The prompt (or a summary of it):** I showed the AI photos of my terminal and GitHub because the README screenshot was broken and then old.
- **What the AI produced:** It found from git ls-files that my file was named "Screenshot .png" with a hidden space, and gave me git mv, then the commands to replace screenshot.png with the weather screenshot and push it.
- **What was wrong or missing, and how I found it:** The first git mv failed with "bad source" because of the space. Later GitHub still showed the old screenshot, and I found the new one was on my laptop, so GitHub was showing a cached picture.
- **What I changed:** I renamed the file to screenshot.png, copied the phone screenshot with 12°C in Lahore over it, committed "Week 6: the weather line" and pushed.
- **One thing I learned:** File names must match exactly, even one hidden space breaks the README picture, and a push can be done while the browser still shows the old picture until a hard refresh.