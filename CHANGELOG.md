# Changelog

What changed for the people who use GuildKeeper and its plugins (GuildKeeper Recruiter, Welcomer, Kicker, Promoter and
Chat), newest version first. The version is the release's on CurseForge. Versioning follows
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.18.1] the same GuildKeeper, with its notes put in order

### Changes

- **The comments in the files, the readme and this changelog were revised.** In the game, nothing changes since 0.18.0.

## [0.18.0] roster rules stay with their ranks, and pushed settings arrive

### New features

- **Roster rules know their ranks by name.** Add, remove, rename or move a guild rank and your rules keep acting on the same named ranks. If a change can't be read for certain, the rule is held and proposes nobody until you choose its rank.
- **Repair older rules with one press.** If your guild's ranks changed after your rules were written, the Roster Rules page shows which rank each rule was written for and which one it would act on now. Nobody is proposed until you decide. Rules you have already set right are not asked about.
- **See who has not taken your settings, and why.** Type /gkeeper sync status.

### Bug fixes

- **Adding a guild rank moved every roster rule one rank up,** so a rule to remove one rank proposed the rank above it. Rules now follow the rank they name.
- **Settings pushed while an officer was offline did not arrive.** They waited behind thousands of other records. They now arrive soon after both are online.
- **An officer who recruits never got the guild master's roster rules.** They are taken now. The officer's own rules come back when the push is withdrawn.
- **Adding a guild rank was recorded as a change of rank for every member.** It no longer is, and the false dates are marked as uncertain.
- **Somebody removed with the kick macro could be recruited again** until your next login. They are blocked right after the batch now.
- **"Joined: last 7 days" showed people who had joined long before.**
- **Promote, demote and kick macros follow the roster.** Somebody who has left, or whose rank was changed by hand since the run was planned, is left out and named in chat.

### Known issues

- Every officer needs this version to use the guild master's roster rules. Rules from a guild master on an older version wait, and an officer on an older version gets none.
- After a repair, dates of rank changes from before the repair are "at least since" and may be later than the real date.

## [0.17.0] large setups reach the guild, and quicker confirmations

### New features

- **Watch is a button on the person.** In the Candidate Queue, right-click a row, or press Watch in that person's whispers. A plain click only opens the whispers.
- **Escape closes more windows.** The Candidate Queue, a person's whispers and the "New in GuildKeeper" window. Words typed and not sent are kept.
- **Guild Records, Bank, is shorter.** With all tabs shown, each tab is one line with how much it holds, and a click opens it. The search box also finds what the bank holds now.
- **Up to 120,000 people can be remembered,** where it was 80,000. Older contacts are saved in a compact form.
- **Sync status says more.** Type /gkeeper sync status to see the size of each setup you push and how many records were confirmed in how many messages.

### Bug fixes

- **A large Welcomer setup never reached anybody.** With many active and retired lines it was too large to send. It now goes in parts, and a guildmate's GuildKeeper takes it only when all of it has arrived. Both sides need this version.
- **Confirming member numbers could take three quarters of an hour,** one message a second. Many are now confirmed in one message.
- **The Sync log named a guildmate for a setup that was too large to send.** It now names the setup, its size and the limit.
- **A pushed Recruiter setup emptied your list of retired welcome lines.** It leaves them alone now.
- **A helper's results no longer close a newer reply.** When somebody told a helper no and later asked you a question, that question was closed unseen.
- **The guild bank was not watched.** Its gold, its contents and its logs were never recorded on this game client. All of it is recorded from the next visit on.
- **The Kick Queue could queue the wrong member** when a name was typed with a reason after it.
- **Asking not to be kicked is read more exactly.** "Until after Christmas" counts; "24/7" is no longer read as a date.
- **Guild Finder applications that no longer wait were announced as new** at each login. Only those that wait for an answer are shown.
- **A /who of your own could be taken for GuildKeeper's,** so a lead was dropped as "not found". Such an answer is left alone.

### Known issues

- Guildmates on an older GuildKeeper do not receive a setup sent in parts, and their member numbers are still confirmed one at a time, until they update.
- Guild lead mode has been tested outside the game only. If a page is missing after /reload, tell an officer.

## [0.16.5] long shared lists and smoother pages

### Bug fixes

- **Sharing a very long list of removed members or kick exceptions** (more than about 4,000) sent every other record again each time, and two officers' lists could stay different. Only what the other side lacks is sent now, and the lists become the same.
- **The game could pause for a moment when the guild's event log arrived** in a guild with a long member history.
- **Guild Records** scrolls without gathering every saved line again. "... and N more" on Activity counts all the lines left out, and a bank line is found by any word it shows, in your language too.
- **Who removed the last member to go could stay unknown** when several people came and went within five minutes.

### Known issues

- Guild lead mode has been tested outside the game only. If a page is missing after /reload, tell an officer.
- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.16.4] search the list of people who left

### New features

- **The Removed & Left page has a search box.** Type part of a name, or of the officer who removed them, to narrow the list. The mouse wheel moves three rows at a time, and a long list scrolls more smoothly.

### Bug fixes

- **An applicant answered with /gkeeper accept or /gkeeper decline stayed in the queue,** so the next press could whisper someone who had just been declined. They leave the queue now.
- **Level ranges that had never been searched could be left for last,** because joining two of them recorded the result as searched and empty.
- **Text was cut off** on the Rules page with the game's text size enlarged, and at the right edge of the Removed & Left and Watch List pages in German.
- **"No player named ..." lines** that GuildKeeper's own hidden messages can cause are hidden on newer game clients too.

### Known issues

- Guild lead mode has been tested outside the game only. If a page is missing after /reload, tell an officer.
- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.16.3] a saved file the game can always load

### Bug fixes

- **The saved file could have grown until the game could no longer load it,** which would have lost your contacts, members and history. The game cannot load a file with more than about 262,000 different values, and a guild that recruits heavily could come close to that. The copies of your guild's shared records now take far less of that room.
- **At most 80,000 contacts are kept, even when your setting is higher,** so the file stays below that size. When the limit is reached, the oldest people who may be whispered again anyway are forgotten first.

### Known issues

- Guild lead mode has been tested outside the game only. If a page is missing after /reload, tell an officer.
- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.16.2] how long recruits stay

### Bug fixes

- **The statistics counted almost nobody who stayed longer than a few days before leaving,** so most departures seemed to happen on the first day. Every recruit who leaves is now counted. At your first login, earlier departures are added from your member list. The figures for each recruiting message and each source cannot be restored; they are right from now on.
- **The number of contacts who joined was too low** for the same reason.
- **A recruit who left while you were offline still counted as a member.** Their whisper asking to come back could be ignored just after login.
- **A recruit who came back while you were offline stayed marked as having left.**

### Known issues

- Guild lead mode has been tested outside the game only. If a page is missing after /reload, tell an officer.
- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.16.1] replies, guild records and letters read correctly

### Bug fixes

**Recruiting**

- **Many plain answers to a recruiting whisper were left as questions.** "Not at the moment" and "im good for now" now count as a no, and "sorry I was afk, sure I will join" as a yes.
- **The chat watch missed most people looking for a guild** when one word stood in between, as in "LF leveling guild" or "looking for a casual guild". It now finds them.
- **The chat watch took other guilds' advertisements, and requests for charter signatures, for people looking for a guild.** It now passes over them.

**Guild records and the gold ledger**

- **The guild and bank records listed many lines twice,** once with "?" for a name. Each event is now listed once, and the name is filled in when the game gives it. Copies already saved are joined the first time you log in.
- **Lines of the same hour stood in no fixed order.** They now keep the order of the game's own log, newest first.
- **The removal list stayed without the name of the person who removed the member** when the game gave the name late.
- **The Gold ledger button covered the edge of an open letter.** It is now under the mailbox window.

**Letters and kick exceptions**

- **One letter was recorded many times,** and a kick exception that it had asked for came back after you removed it.
- **A letter saying "I will be gone a few days" added no kick exception.** It now does. After surgery the exception lasts at least two weeks.
- **"Back the 31st" was not understood** in a month that has no 31st.

**Rules, watch list and pages**

- **An open rule form kept old values** when an officer changed or removed that rule, and Save wrote them back.
- **A rule with a very long range of ranks froze the game.** Rank numbers other than 0 to 9 are now refused.
- **The watch list's "one letter off" warning missed names** that differ in an accented or Cyrillic letter.
- **Statistics rows with equal figures changed places** each time the page was opened.
- **Midnight was an hour out on the two days a year when the clocks change,** on the Demote page's "Today" filter and in the whisper window.
- **A shortened mail could lose its last letter** after an accented or Cyrillic letter.

### Removed

- **/gkeeper trialrank.** It changed nothing. The promotion rules' "from" ranks decide which ranks are considered.

### Known issues

- Guild lead mode has been tested outside the game only. If a page is missing after /reload, tell an officer.
- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.16.0] more than 60 faults corrected, and a guild lead mode

### New features

- **Guild lead mode.** One box under Options > AddOns > GuildKeeper > Interface switches on every feature (recruiting, welcoming, removing, promoting and demoting) and the guild lead's pages (the gold ledger, the guild records, the message of the day and the Discord claims) for the whole account. It is off until you tick it, and applies at the next /reload.
- **The public chat watch has a switch and a box for its phrases** on the Searching page. Until now only typed commands could change it.

### Bug fixes

**Whispers and replies**

- **A reply could go to the wrong person.** When someone declined while you were typing to them, the box moved on to the next person. Your words now stay with the person they are for.
- **Words you had typed and not sent were lost** when the whisper window closed or another person was opened. They are there when you open that person again.
- **Long whispers in Cyrillic or accented letters did not fit and were lost.** They now go out as several whispers, cut between words.
- **After 300 people in one session, the whisper window showed nothing from anyone new.** It now does.
- **The whisper window could show whispers of the same second in the wrong order,** and the same words sent twice only once.
- **Tab or Reply again in the queue's reply box erased the text** when it stayed on the same person.
- **The whisper window forgot where it was moved** at every reload.
- **The Info message went on after the game had said that the person is not online,** with an error for every line. It now stops.
- **Every whisper button could stay switched off** after the game refused a later line of a long message.

**Recruiting**

- **Someone who joined, left and whispered to come back was ignored.** Their whisper now reaches the queue, and they can be invited again.
- **People stayed in the queue after they had been removed from the guild or put on the watch list.** They now leave it.
- **People who had declined or joined could be whispered again** when the contact history was full.
- **A person you had just whispered could be forgotten** by the clean-up after login.
- **A person whom another recruiter had contacted could stay in your queue,** and a press without a usable template told other recruiters that the person had been contacted.
- **An invite could wait for ever** when a second one went out before the first was answered.
- **Cancel on the invite bar did not hold** while an invite was still out.
- **A round of the player search could leave a group unsearched** when the level bands changed during a search.
- **A person found in chat was dropped as "not found"** when the server did not answer the level check. There is now a second try.
- **The best hours for recruiting were learned from the time of joining.** They now come from the time of your whisper.
- **/gkeeper add queued guards, vendors and other characters that are not players.**
- **/gkeeper note took only the first word of a two-word Cyrillic or accented name.**
- **The recruiting bar was missing for the whole session after a reload in combat.**
- **Results from a recruiting helper were counted twice, discarded or credited to the wrong pitch** in several cases, and a setup for one guild also limited the helper's characters in another guild.

**Greetings**

- **Automatic greetings that the game refused were lost.** Each one now goes to the recruiting queue.
- **A new member could be left without a greeting in guild chat** when two greetings went out together.
- **A welcome line being edited could overwrite another one** when an officer's settings arrived. The same happened between lines of the Info message and of the message of the day.

**Removing, promoting and demoting**

- **A rule could reach more people than its form showed.** A condition that was ticked and left empty was dropped when the rule was saved. Save now refuses and says which one is empty.
- **"Extend" could shorten a kick exception,** and saving an exception rule moved its end.
- **/gkeeper keep with a date it could not read removed the protection.** It now refuses the line.
- **A kick exception for a main's alts could also cover other people** whose accented or Cyrillic name contained the main's name.
- **Ticks could vanish while the roster was still arriving,** and "Tick the marked", "Tick the inactive" and "Tick the due" ticked people your rank cannot act on.
- **A Promote, Demote or Kick macro stopped after its first batch** when that batch took effect during a fight.
- **A member whose rank change does not fit in one macro was left out without a word.** Chat now says so.
- **The Roster bar could stay on someone just unticked,** stay see-through under MelloUI, or show the wrong tooltip.
- **A date typed in the Joined filter could undo the choice pressed after it.**

**Guild records, chat and sync**

- **Members were recorded as having left and joined again** when the game sent an incomplete roster.
- **Guild news that arrived during a fight was missing from the guild records.**
- **Joining or changing guild while playing left the sync with the last guild's records** until the next /reload.
- **A level range or a waiting time sent by an officer could arrive half.**
- **Enter in an emptied "keep for" box deleted guild chat history.** It now changes nothing.
- **The guild lead's lower limit for the chat history applied only at login and logout.**
- **A refused message of the day was reported as set** when it began like the old one.
- **A character that two Discord members claim could count as claimed.**
- **Hidden whispers and hidden channel messages caused Lua errors** during boss fights, keystones and PvP matches.
- **Damaged numbers from another player's GuildKeeper caused an error.**
- **The Data page, the Sync log, the Records page and two number boxes** lost an entry, a selection or their place in several cases.
- **Shortened texts could end in half an accented letter,** drawn as a box.

### Known issues

- Guild lead mode has been tested outside the game only. If a page is missing after /reload, tell an officer.
- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.31] rank changes and removals reach only the right members

### Bug fixes

- **A rule from "All ranks" to a set rank also moved members who were already there or past it.** A rule that promotes to rank 4 also promoted members at rank 4 and officers above it, and a rule that demotes to rank 5 also demoted members at rank 5 and below. Now only members who still have to reach the rank are matched. Rules that name their source ranks work as before.
- **"Skip this one" could lead to a second promotion or demotion.** When it was pressed while the button waited for the roster, the same person was offered again although the first change had worked. Now Skip does nothing until the roster has answered, which takes 8 seconds at most.
- **A prepared kick macro could still hold someone who had just become a kick exception.** This happened when the roster changed between preparing the macro and pressing it. The name is now taken out. On long lists, the next batch now also loads and the removals are recorded.
- **Saving a rule could switch it back on.** This happened when the rule was unticked while its form was open. It now stays off.
- **A new exception rule that ended in "off" caused a Lua error** and could not be saved.
- **A kick exception for the longest Cyrillic names was saved but did not protect the member.**
- **A bar or window that was being dragged when a fight started stayed attached to the cursor.** This affected the recruiting bar, the recruiting queue and the Roster bar.
- **The Remove Members page returned to Members after every fight.** It now returns to the page that was open, such as Kick Queue or Kick Log.

### Known issues

- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.30] the Roster window closes for a fight without a Lua error

### Bug fixes

- **When a fight started with the Roster window open, the game could show the Lua error "Invalid frame handle" and the window stayed open.** This happened when the window held no Promote, Demote or Remove button. Now the window closes when a fight starts and comes back when it ends, on every page. Nothing else changes.

### Known issues

- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.29] your own /who prints in chat again after a GuildKeeper search that got no answer

### Bug fixes

- **After a GuildKeeper player search that the server did not answer, your own /who opened the Who window and printed nothing in chat.** GuildKeeper tells the game to send /who results to the Who window while one of its searches runs, and it did not switch that setting off when no answer came. The setting stayed on until the next GuildKeeper search that the server answered. During that time another addon that uses /who, such as LayerSwap, also ran its own search with that setting on. Now GuildKeeper switches the setting off when a search gets no answer. Nothing else changes.

### Known issues

- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.28] a kick queue and a kick log, and no more Error loading messages at login

### New features

- **An officer can now keep a queue of members to remove and work through it one press at a time.** With GuildKeeper Kicker installed, the Remove page of the Roster window has two new tabs, Kick Queue and Kick Log. The queue lists the members waiting to be removed, first in, first out, each with who queued them, when and why. Type /gkeeper kickqueue (or /gk kq) to open it.
- **A name can be queued in three ways.** Type it in the box on the Kick Queue tab, with a reason if you wish, and press Add; right-click a row on the Members tab, or a member in the game's own guild roster, and choose Add to kick queue; or type /gk kq Name -- reason. A member kept by a kick exception cannot be queued. Anyone with the Kicker installed can queue names; only a rank that the guild allows to remove members can remove them.
- **One button removes the next member in the queue.** Each press of the long Kick next button removes one member: the first in the queue that your guild rank may remove. Skip moves the first name to the back, and Remove gone drops names that are no longer in the guild.
- **The Kick Log records each completed removal.** When a queued member has left the guild roster, the log records who was removed, by whom, when and why, newest first. /gk kq list and /gk kq log print the queue and the recent removals in chat.

### Bug fixes

- **At login the game could show an "Error loading" message for two GuildKeeper files, WatchListSeed.lua and DiscordClaimsSeed.lua.** The addon's file list named the two files and the download did not contain them. Now the file list no longer names them, so the messages no longer appear. Nothing else changes.

### Known issues

- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.27] reading the guild roster takes GuildKeeper less time

### Bug fixes

- **Every few seconds the game says the guild roster changed, and GuildKeeper reads every member's row twice, once to keep its member list and once to see who joined or left. For each of the 900 rows it looked the game's reading functions up again, two to four times a row.** It now looks them up once per reading. In testing with 900 members the two readings together took about 9.9 ms a minute instead of about 11.3 ms. The member list, the joins and departures and the records are the same.

### Known issues

- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.25] the once-a-minute check of who is ready costs GuildKeeper less

### Bug fixes

- **Once a minute GuildKeeper works out who is ready to be promoted, demoted or removed, and for every member it also worked out a promotion text and a list of members spared by the kick exceptions that nothing on that path shows.** It now works out only what is used. In testing with five rules written and 900 members, that call fell from about 3.6 ms to about 2.3 ms and from about 1.6 MB to about 1.2 MB of short-lived waste. The counts, the names on the roster pages and the Roster button's next click are the same; with no rule written the call costs what it did.

### Known issues

- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.24] guild chat lines cost GuildKeeper less to record

### Bug fixes

- **Every guild chat line GuildKeeper recorded made about 1.4 KB of short-lived waste in memory, though the line it keeps is about 130 bytes.** For each line it built and threw away several small lists (the line's details, the message to the recorder and the pieces of the saved line). It now builds the saved line directly, so a line makes about a fifth of the waste, and a busy minute of 300 lines in testing allocates about 80 KB instead of about 440 KB. The same lines are saved, with the same details and the same trimming.

### Known issues

- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.23] whispers cost GuildKeeper less

### Bug fixes

- **Every time somebody whispered you, GuildKeeper first built a list of all 900 member names, though almost no whisper asks not to be kicked.** That was about 16 KB of waste and 0.1 ms for each whisper in testing, which came to about 1 MB and 7 ms in a minute with a whisper every second. The whisper is now read first, and the list is built only when it talks about an absence, so the same minute costs about a twentieth as much. Requests not to be kicked are recognised as before.

### Known issues

- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.21] guild roster updates do less work noting new members in GuildKeeper

### Bug fixes

- **Every time the game sent the guild roster, GuildKeeper went through all 900 member records to look for a member without a join number, and found none almost every time.** Only a new member needs a number, and the work ran about 30 times a minute for every member, whether or not any GuildKeeper page is open. It now numbers only when somebody is new or has no valid number, so the step that records the roster takes about a sixth less time (0.32 ms to 0.27 ms a roster update, 9.6 to 10.1 ms a minute to 8.4 ms in testing), with the same join numbers.

### Known issues

- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.19] the Promote page takes less time at each roster update in GuildKeeper

### Bug fixes

- **With the Promote page open, every guild roster update made GuildKeeper work out each member's next promotion rule up to three times.** The "Next rank" column worked it out for the short text, again for a member who was due, and the page worked it out a third time for the full text shown when you hover over the row. It now works the rule out once for each member and uses the result for both texts, so that part of the redraw takes about 40 percent less time (about 3 ms to 1.7 ms in testing), with the same words.

### Known issues

- The Promote and Remove pages still take several milliseconds at each roster update in a guild of 900 members; further work is planned.
- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.17] the Remove and Promote pages take less time at each roster update in GuildKeeper

### Bug fixes

- **With the Remove or Promote page open, every guild roster update made GuildKeeper put all the current members in join order again.** The page checks its list against the rules at each update, and that started by sorting all 900 members, about 9,000 comparisons and roughly 1 millisecond and 160 KB of rubbish each time in testing, although no join date or place had changed. It now keeps the order and sorts again only when a join date, a first sighting, the event log's place, a name or the list of members changes, so the same page redraw takes about a sixth less time and gives the same list.

### Known issues

- The Remove and Promote pages still take several milliseconds at each roster update in a guild of 900 members, mostly for checking the rules against every member; further work is planned.
- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.16] the Remove, Promote and Demote pages work faster at each roster update in GuildKeeper

### Bug fixes

- **With the Remove, Promote or Demote page open, every guild roster update made GuildKeeper work out every member's place in the guild again.** The "#" column is each member's number in join order; for each update GuildKeeper worked all 900 out from scratch, about 4 milliseconds and 300 KB of rubbish each time in testing, although nobody had joined or left. It now keeps the numbers and works them out again only when a join date, a grade, a first message, the event log's order or the list of members changes, so the same page redraw takes about a third to a half of the time and gives the same numbers.

### Known issues

- The Promote and Demote pages still take a few milliseconds at each roster update in a guild of 900 members; further work is planned.
- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.15] the Remove, Promote and Demote pages do much less work at each roster update in GuildKeeper

### Bug fixes

- **With the Remove page open, every guild roster update made GuildKeeper read the kick exceptions again for each of the 900 members.** The page works its list out again at each roster update, and for each member it asked whether that member is on the kick exceptions. Each answer re-read the exceptions from their file, the roster setup and the saved list, so a guild of 900 members meant 900 reads of the same lists at every update, one call paused the game for about 70 milliseconds in testing, and about 70 MB of rubbish was left for the game to clear in a minute. The lists are now read once for the whole page, so the same redraw takes about a third of the time and leaves about a quarter of the rubbish. The same saving applies to "Tick the marked".

### Known issues

- The Promote and Demote pages still take several milliseconds at each roster update in a guild of 900 members; further work is planned.
- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.13] the guild census leaves less behind at each roster update in GuildKeeper

### Bug fixes

- **Each time the game sent the guild roster, GuildKeeper built a new list of every member's name only to see who had left.** For a guild of 900 members that was about 24 KB of rubbish at every roster update, which the game then had to clear away, a little more than a megabyte a minute when the roster updates every two seconds. The list is now kept between updates, so almost nothing is left behind, and the census reads the roster in about 40 percent less time.

### Known issues

- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.11] lighter work on every drawn frame in GuildKeeper

### Bug fixes

- **Three small GuildKeeper checks ran on every frame the game drew, although they had nothing to do almost all the time.** They were the minimap button's drag check, the roster tooltip's look at the game tooltip, and the recruiting wait counter. The game called into GuildKeeper about ten thousand times a minute at 60 frames a second, and more at higher frame rates. The drag check now runs only while you drag the button, the tooltip check only while a tooltip is showing, and the wait counter four times a second.

### Known issues

- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.9] lighter removals hello in GuildKeeper

### Bug fixes

- **Each hello about removed members from a guildmate's GuildKeeper made GuildKeeper work out the key of every name on the kick-exceptions list again.** The hello is answered by comparing one number, but GuildKeeper also counted which removals block now, which needs a key for every name on the list, and then discarded that count. It now reads only the number the hello needs. In a test with a 900-member roster and three sync messages a second, the name keys worked out in a minute went from 1,020 to 0, and the share of the minute went from about 10.5 milliseconds at best to about 8.2.

### Known issues

- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.7] lighter watch list check in GuildKeeper

### Bug fixes

- **GuildKeeper built and sorted a list of every member each time it checked the watch list against the roster.** The check runs after each guild roster update, and in a big guild it made GuildKeeper put hundreds of members in order just to look at names it had nearly all checked already. It now reads the roster directly and puts in order only the few people who match. In a test with a 900-member roster and a roster update every two seconds, this check's share of a minute went from 7.2 milliseconds to 0.4 milliseconds.

### Known issues

- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.4] lighter guild roster updates in GuildKeeper

### Bug fixes

- **GuildKeeper did needless work every time the guild roster updated.** In a big guild the game sends a roster update every few seconds all evening (a member changing zone is enough), and each time GuildKeeper worked out the key of every member again, hundreds of them, although nobody had joined or left. It now does that only when somebody joined or left. In a test with a 900-member roster, the part of the update that does this went from 1.5 milliseconds an update to 0.08 milliseconds, and 43.7 milliseconds of a minute to 2.4.

### Known issues

- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.3] no more slowdown from GuildKeeper at the auction house and on flight paths

### New features

- **The Candidate Queue can be sorted by Status and by Age.** Click either column heading in the recruiter's Candidate Queue.

### Bug fixes

- **The recruiter windows jumped back to the top when a message arrived.** They now stay where you scrolled to.

- **The game slowed down at the auction house and on flight paths while GuildKeeper was on.** Every line spoken in the trade and general channels (tens a second at the auction house) was checked name by name against the list of removed people. Now the list is indexed and each name is checked once, so the same minute of auction house costs GuildKeeper a fraction of what it did.
- **A person added to the removed list by a guildmate's sync was not checked against the roster until the next restart.** Now the roster is checked again as soon as the entry arrives.

### Known issues

- If the game still slows down, type /gkeeper perf, play a few minutes, type it again and send what it prints to an officer.

## [0.15.2] no more steady stutter from GuildKeeper, and /gkeeper perf to measure it

### New features

- **You can measure what GuildKeeper costs your game.** Type /gkeeper perf, play as you were for a few minutes, then type /gkeeper perf again: it prints how much time GuildKeeper spent and where. Send those lines to an officer if the game still stutters. /gkeeper perf off stops it.

### Bug fixes

- **GuildKeeper made the game stutter the whole time it was on.** In a big guild the game tells every addon about changes to the guild roster all evening, and each time GuildKeeper checked every member against the list of removed people again, and worked out the roster bar again. On a 900-member guild that was a few milliseconds every time, and a burst of updates did it over and over. Now it checks only names it has not checked before, once per burst, and the roster bar at most every ten seconds.
- **The shared contacts could hold up a single frame for a tenth of a second.** When a guildmate's recruiting contacts arrived, GuildKeeper went through all the shared contacts again a second later, every time, and copied them in one go. Now it does that at most every fifteen seconds and spreads the copy over many frames.

## [0.15.1] less work for GuildKeeper's guild sync, and the search button follows your level bands

### Bug fixes

- **GuildKeeper's guild sync did more work than it needed to each time a guildmate's update arrived.** With the guild's shared recruiting contacts now in the tens of thousands, every new contact made your GuildKeeper sort through all of them again in a single frame, which could show as a hitch. Now it only looks at what changed.
- **The search button lagged behind the level bands.** After switching a level band on or off, the Searching page showed the new next search while the bar's button still showed the old one until the next search. Now the button changes at once.

## [0.15.0] kick exceptions set while the game is closed are applied when you log in

### New features

- **Kick exceptions can be set while the game is closed.** The guild master's own tool, gk-offline, can now queue a kick exception (a name, an end date and a reason), or the clearing of one, while World of Warcraft is not running. The next time you log in, GuildKeeper applies each one in the order queued, exactly as if you had typed /gkeeper keep yourself, and says each one in chat. If the part of GuildKeeper that keeps exceptions is not switched on yet, the queued changes wait and you are told once. Clearing an exception for somebody who has none does nothing and says so; it never adds one.

## [0.14.0] the guild master's settings reach every member, and seven sync gaps closed

### New features

- **Officers now pass the guild master's settings on to every member.** Before, a member only got the guild master's settings after the two had been online at the same time. Now the guild master's GuildKeeper seals each setting it sends, and any officer passes it on unchanged, so a member who logs in while the guild master is away still gets the settings. A sealed setting that was changed on the way, or a setting in the guild master's name without the seal, is refused and written in the Sync log. Only the guild master's own settings can set the trusted ranks, as before.

### Bug fixes

- **An officer's edit to the watch list or kick marks could vanish silently.** When two officers edited the same entry while not online together, the earlier edit was replaced by the later one when they met, and neither was told. Now the officer whose edit was replaced finds a line in the Sync log saying what their edit was and whose later edit replaced it.
- **A kick exception dated in the future could not be changed.** An exception stamped by a computer whose clock ran ahead beat every later edit until that date came. Now an exception dated more than a day ahead is refused and written in the Sync log, as removals already were.
- **A cleared kick could come back a year later.** A clear was forgotten after a year, so an officer returning after longer than that brought the old kick back to everyone. Now a clear is kept for good.
- **Recruiting contacts from a computer with a slow clock arrived already expired.** Shared contacts were dated by the sender's own computer clock, so a clock running days behind made guildmates treat recent contacts as old. Now shared contacts are dated by the realm's clock.
- **Members switched back and forth between two officers' settings.** When two officers of the same rank both pushed settings, each new edit from either one took every member over. Now a member keeps the push they took first until that officer withdraws it, and a higher rank's push still wins.
- **A reinstalled helper's results were ignored.** After a helper reinstalled GuildKeeper, pasting their results string into the guild master's GuildKeeper said there was nothing new. Now a reinstalled helper is recognised, their count starts over, and the guild master is told it was a reinstall.

### Known issues

- **A member who never met the guild master online learns the guild master's key from the first officer who passes it on.** If that officer passed on a false key, the member takes the false settings until a second officer passes on the real key, or until the member and the guild master are online together. Either way the false settings are then undone and the Sync log names the officer who passed on the false key.

## [0.13.0] the "What's new" window pages through every version

### New features

- **Read the notes of every GuildKeeper version, one page at a time.** The "What's new" window now has back and forward arrows beside its title, the game's own page arrows, with "28 of 28" between them. It still opens on the newest version; the back arrow steps through every version uploaded here, down to the first, and the forward arrow comes back. The title names the version on the page. The Push and Take picture stays on the 0.12.5 page with the sync notes it belongs to. Type **/gk new** to open the window any time; Got it or the X puts it away, and turning pages changes nothing else.

## [0.12.5] recruiters' and greeters' claims pass the same four checks

### Changes

- **Recruiters' and greeters' claims now pass the same four checks as the rest of the guild sync.** Each one is checked, in this order, for your guild, your version and the sender's rank, and then it waits until combat, a battleground or an arena is over. Before, these claims were taken in the middle of combat. A greeter's claim is still judged by its rank and by how recently the newcomer joined. Claims from a guildmate on an older GuildKeeper, which carry no guild or version, are still taken for this version, and each is written in the Sync log.

## [0.12.4] kick exceptions and removals pass the same four checks

### Changes

- **Kick exceptions and removals from other GuildKeepers now pass the same four checks as the rest of the guild sync.** Each message is checked, in this order, for your guild, your version and the sender's rank, and then it waits until combat, a battleground or an arena is over. A kick exception or removal sent by someone below the trusted ranks is now refused at once and written in the Sync log, instead of waiting out your combat first.

## [0.12.3] every guild sync message passes the same four checks

### Changes

- **One set of checks for every message from another GuildKeeper.** Whatever another player's GuildKeeper sends the guild sync now passes the same four checks, in the same order: that it is for your guild, that it speaks your version, that the sender's rank may say it, and then it waits until combat, a battleground or an arena is over. Before, a message meant for another guild or another version waited out your combat first and was only dropped afterwards; now it is dropped at once and written in the Sync log.
- **The add-on's own file now says the release's version.** It said 3.2.0, an old internal number, on copies run straight from the source; it now says the same version as the release.

## [0.12.2] level bands work on a fresh install, and stay your own

### Changes

- **Level bands work the moment GuildKeeper is installed.** A new install used to search the whole level range as one block until someone set up bands. Now it comes with a standard set: one band for each level, from 1 to the level cap, every band switched on and "Use level bands" ticked, so the search goes level by level with no commands and nothing pushed to it. Options > AddOns > GuildKeeper > Searching shows them, ready to change.
- **Your level bands are your own.** A settings push, the guild master's included, no longer changes anyone's level bands, their "Use level bands" box or their Make bands pattern. If you have set up bands of your own, they are kept exactly as they are. If you never did, you get the standard set once. A guildmate on an older GuildKeeper may still send bands in a push; yours are left alone, and the Sync log page says it ignored them and from whom.

### Also in this release

This release also carries 0.12.1, which has not reached CurseForge on its own:

### Bug fixes

- **Two greeters could announce different numbers for the same newcomer.** Each GuildKeeper counted the joins it had seen itself, so a greeter who installed later counted differently. Now every greeter announces the guild master's number. While the guild master is offline, greeters work it out from the shared roster the same way, and switch to the guild master's number once that GuildKeeper has counted the newcomer.
- **Taking back a pushed setting did not give anyone their own back.** When a guild master or officer unticked Push, or was demoted below you, the settings you had taken from them stayed. Now each one goes back to what you had before, or to the standard setting if you never set it. A setting you changed yourself after taking the push stays as you set it.
- **The kick exception and removal sync kept working in combat.** It now waits until combat, a battleground or an arena is over, like the rest of the guild sync.
- **A guildmate of any rank could take over a greeting.** Any GuildKeeper's message could claim a newcomer or mark a greeting done. Now, while an officer's GuildKeeper is online, only officers' messages count, and only about someone who has just joined.
- **Recruiters' and greeters' messages did not say which guild they were for.** They now carry the guild and a version, and messages for another guild or another version are dropped and written in the Sync log. Messages from guildmates on an older GuildKeeper are still taken for this version, and each is written in the Sync log.
- **A pushed recruiter or greeter setup could replace the settings of a GuildKeeper with years of its own contacts.** A pasted setup was already refused there; a pushed one now is too.
- **An officer outside the trusted ranks could edit kick exceptions and rules that never reached anyone else.** Editing them now needs both the right to remove members and a trusted rank, so every change reaches the guild.
- **/gk diag hid the guild sync's dropped messages when the Kicker and Promoter were off.** It now shows them whatever is switched on.

## [0.12.0] everyone gets a plain number in the guild; joins in the same hour ordered by your welcome or their first guild message

### New features

- **One plain number for every member.** The # column on the Remove, Promote, Demote, Standings and Exceptions tabs no longer marks any place with "~". Every member has a single number in the order they joined, #1 being the longest in the guild.
- **Joins known only to the hour are put in order.** The guild event log only says which hour some people joined. Those people are now ordered by the time you welcomed them in guild chat, which comes moments after they join, or failing that by the first time each said something in guild chat. Anyone with neither is placed at random among them. The random place is the same every time, so numbers don't change when you reload.
- **The hover says how each number was set:** by the member's join time, by your welcome, by their first message in guild chat, or at random.
- **GuildKeeper remembers when you welcomed each member and each member's first guild message,** from the guild chat it already records and from every new line.

### Also in this release

This release also carries 0.11.0 (and the 0.10.4 it carried), which did not reach CurseForge on its own:

### New features

- **The Sync log is on from the start.** It used to record only after you typed `/gk sync log on` and reloaded, so the first time the guild sync went wrong nothing was written down. Now it records from your first login after updating. If something about the sync looks wrong, open it with `/gk sync log`, press **Copy**, and paste it to your guild master. It keeps only the latest 300 lines (the newest 100 are kept over a /reload), and it pauses in combat, battlegrounds and arenas. If you would rather not have it, `/gk sync log off` turns it off and it stays off.

### Also in this release

This release also carries 0.10.4, which did not reach CurseForge on its own:

### Bug fixes

- **An officer's pushed settings could change who is trusted.** The guild sync lets every rank push settings down to the ranks below it, and those settings included the trusted ranks: the ranks whose join dates, watch list and kick marks the rest of the guild believes. An officer's push could therefore widen that circle for everyone below them. Now only the guild master's push sets the trusted ranks. An officer's push leaves them out, a push from anyone else that still carries them (an older GuildKeeper) has them dropped, and the drop shows in the Sync log with the sender's name. On the Sync page, below the guild master, the Roster rows say "Trusted ranks: set by the guild master."
- **The guild master was told settings go "to officers".** They go to every lower rank, and the message now says so. The "too large to push" line no longer says to give officers a setup string.

## [0.11.0] the Sync log records from your first login, no command needed

### New features

- **The Sync log is on from the start.** It used to record only after you typed `/gk sync log on` and reloaded, so the first time the guild sync went wrong nothing was written down. Now it records from your first login after updating. If something about the sync looks wrong, open it with `/gk sync log`, press **Copy**, and paste it to your guild master. It keeps only the latest 300 lines (the newest 100 are kept over a /reload), and it pauses in combat, battlegrounds and arenas. If you would rather not have it, `/gk sync log off` turns it off and it stays off.

### Also in this release

This release also carries 0.10.4, which did not reach CurseForge on its own:

### Bug fixes

- **An officer's pushed settings could change who is trusted.** The guild sync lets every rank push settings down to the ranks below it, and those settings included the trusted ranks: the ranks whose join dates, watch list and kick marks the rest of the guild believes. An officer's push could therefore widen that circle for everyone below them. Now only the guild master's push sets the trusted ranks. An officer's push leaves them out, a push from anyone else that still carries them (an older GuildKeeper) has them dropped, and the drop shows in the Sync log with the sender's name. On the Sync page, below the guild master, the Roster rows say "Trusted ranks: set by the guild master."
- **The guild master was told settings go "to officers".** They go to every lower rank, and the message now says so. The "too large to push" line no longer says to give officers a setup string.

## [0.10.3] officers below the trusted ranks take the guild master's join dates, so their promote rules match the guild master's

### Bug fixes

- **An officer's promote rule held everyone while the guild master's identical rule promoted.** On an officer's newer install (at a rank below those that may write join dates), a rule such as "10 days in guild" proposed nobody and said "join date not known yet", while the same rule on the guild master's GuildKeeper proposed members. The guild master's join dates did reach the officer, but the officer's copy kept its own "in the guild since I installed" dates instead. Now the earlier of two such dates wins, so after the next sync the officer's rule proposes the same members as the guild master's. Nothing to do but update and /reload; the Sync log page shows the join dates arriving. Officers below the trusted ranks still cannot change anyone's join date.

## [0.10.0] every roster tab shows each member's number in the guild, by join order

### New features

- **Every member's number in the guild.** The Remove, Promote, Demote, Standings and Exceptions tabs now start with a **#** column: each member's place among the people in the guild now, in the order they joined, #1 being the longest in the guild. Click it to sort; search or filter and each member keeps their own number; hover a row and it says "#207" and the day the member joined, the same line the game's own guild roster shows on hover.
- **Join order, not just the join date.** GuildKeeper records most joins to the second, so most numbers are exact. When someone's join time is only known roughly (the guild event log gives only the hour), and another member may have joined in that same window, the number shows as **~#207** and the hover says why. From this release on, GuildKeeper also keeps the order the guild event log lists joins in, which settles same-hour joins it sees.
- **The Exceptions tab sorts by any column.**

## [0.9.1] the recruiting and Roster bars start at the left edge, and the Roster Rules page says where your rules came from

### Bug fixes

- **The Roster Rules page says where your rules came from.** An officer's page now has one line under the ladder: the rules were taken from the guild master (and from whom), they are waiting because Take is off for them on the Sync page, or they have not arrived yet (they come while you and the guild master are both online; `/gk diag` shows what the sync has taken). The guild master's own page is unchanged.

### Bug fixes

- **The recruiting and Roster bars sat in the middle of the screen.** On a new install both bars started in the middle of the screen, over the game. Now they start at the left edge, the Roster bar under the recruiting bar. If you dragged them somewhere, they stay there.
- **A promote rule held everyone with no reason given.** On an officer's newer install, a rule such as "10 days in guild" proposed nobody, and the reason, where shown, spoke of removing. GuildKeeper only knows join dates from when it first saw each member, unless the guild master's dates arrive by sync. Now the rule's preview says why it holds, for example "hold 12 (12: join date not known yet: ...the guild master's join dates come by sync)", and a promotion's hold no longer talks about removing.
- **The Roster bar stayed up saying "Roster clear" with nothing to do.** On Automatic (Options > AddOns > GuildKeeper > Roster, "Roster bar") it was always shown. Now it shows only when someone is ready to promote, demote or remove, and goes away when they are done. "Always show" keeps it up as before; Hidden still hides it.

## [0.9.0] one officer greets each new member, taking turns, and someone always does

### Bug fixes

- **Each new member is greeted once, by one officer, and the officers take turns.** When several officers run GuildKeeper Welcomer, their copies now agree among themselves who greets each person who joins: officers and above take turns in name order, one join each, so the welcomes are shared instead of always coming from the same person. Members of lower ranks who run the Welcomer greet only when no officer with it is online. The officer rank is the one under the guild master by default; you can change it with `/gk set pipeline.welcomeOfficerRank <rank number>` (0 is the guild master).
- **If the officer whose turn it is can't greet, the next one does.** The greeter tells the others when the whisper and the guild-chat welcome have gone out. If that word doesn't come (they reloaded, logged off, or have the guild-chat welcome switched off), the next officer in turn sends what is missing, usually within about 10 to 30 seconds. If someone in guild chat has already said welcome, nobody adds another guild-chat line.

### Bug fixes

- **A new member could be whispered twice, or not at all.** Before, the first officer to claim a new member greeted them; a claim that arrived late gave a double welcome, an officer who reloaded right after claiming left the member unwelcomed, and the same person written two ways (with and without the realm) counted as two people. All three are fixed.
- **A copy that can't talk to the others no longer greets on its own.** Without the hidden addon channel, a copy could not tell the others it was greeting, so it greeted alongside them. It now leaves greeting to the officers whose copies can coordinate.

## [0.8.2] roster rules take effect at once, and the rule editor is readable again

### Bug fixes

- **A new or changed roster rule needed a /reload before it counted.** After you added, edited, switched off or deleted a rule in Options > AddOns > GuildKeeper > Roster Rules, the Remove, Promote and Demote tabs, their counts and their lists still showed the old rules until you typed /reload. Rules set by your guild master and received by sync were the same. Now every change shows in the tabs straight away, without a reload.
- **The rank list was drawn over the rule editor.** On the Roster Rules page, opening a rule and then "More conditions" left the bottom of the rank list (the last ranks, their rules and "Any rank") drawn on top of the editor's Action, Name and To rank fields, so neither could be read. Now the rank list keeps to its own box above the editor and scrolls when it does not fit.

## [0.8.1] a sync log you can read in the game

### New features

- **A Sync log page shows what the guild sync is doing, and why.** In Options > AddOns > GuildKeeper > Sync log, or by typing /gkeeper sync log, you see every message your GuildKeeper sent to guildmates, heard from them, dropped or held, with the guildmate's name, their GuildKeeper version and the reason in plain words: for example "refused: not in guild" or "peer version 0.8.0 speaks protocol 2, we speak 1: update to sync". Filter it by guildmate, topic or outcome, and press Copy to select it all for pasting to your guild master.
- **See which guildmates' GuildKeepers you can hear.** The top of the Sync log lists each guildmate heard, their version, when they were last heard and how many messages went each way, and says "update to sync" when the two of you need the same version. /gkeeper sync peers prints the same list in chat.
- **Keep logging across a reload.** The log records while its page is open. Tick Keep logging, or type /gkeeper sync log on, to record all the time; the newest 100 lines are kept over a /reload.

## [0.8.0] recruiters online share the work: /who split between them, nobody contacted twice

### New features

- **Recruiters online split the /who search between them.** When two or three of you press /who at the same time, each one's search now covers different classes and level bands instead of all of you asking the same questions. Nobody has to set anything up: it changes by itself when someone starts or stops recruiting, and anyone recruiting alone still searches everything. If someone logs off or stops pressing /who, the others pick up their part within about two and a half minutes. In a simulated evening, two recruiters found about 22% more different players per hour than two searching the same bands, and three found about 36% more.
- **Logging in mid-evening, you see who the others are about to whisper.** Until now, someone who logged in late knew who had already been whispered, but not who was sitting in another recruiter's queue. Now those 15-minute holds reach you too, and they still run out on time.
- **Guild-finder applicants and names you type in are never contacted twice.** When an applicant or a hand-added name lands in several officers' queues, only one of you contacts them; the others are told someone else has them. A name you invite with /gk invite is still yours to invite.

## [0.7.0] a whisper asking not to be kicked adds the kick exception by itself

### New features

- **A whisper asking not to be kicked adds a kick exception by itself.** When someone whispers you (with a rank that can remove members and Kicker installed) that they will be away and asks not to be kicked, for example "on vacation for two weeks, please don't kick me", they and any guild member they name by full name go on the kick exceptions until a week after the day they give, else for 14 days (30 if they say hospital or surgery). An exception already longer, or permanent, is left as it is. Chat says it once. A joke does not count, and guild chat is never read for this. Switch it off in Options > AddOns > GuildKeeper > Roster, "Exempt on request".
- **The kick exceptions say until when.** `/gk exceptions` and the Exceptions tab show the day each one ends, with the time left and the reason, including the lines in the exceptions file that have an end.

### Bug fixes

- **A kick macro loaded before someone became a kick exception still held their name.** After `/gk arm kick`, an exception added while the macro was loaded did not take that person out of it. Now the macro is written again without them and chat says so; in combat, where a macro can't be changed, chat says not to press it until combat ends, and it is rewritten then.

## [0.6.0] a "what's new" window after each update

### New features

- **A "what's new" window after each update.** The first time you log in after an update, a window says what is new in Blades of Law Core and in each Blades of Law plugin you have installed (Recruiter, Welcomer, Kicker, Promoter), one at a time, with "1 of 3" beside the button when there are several. **Got it** or the X puts each away for good. It never opens in combat: it waits until the fight is over, and a window a fight interrupts comes back afterwards. It shows once per update for your whole account, not once per character, and a fresh install shows nothing.
- **See it again any time.** Type /gk new for every installed addon's notes, or /gk new recruiter (welcomer, kicker, promoter, core) for one.
- **It follows MelloUI.** With MelloUI's Gilded Slate look the window takes its panel, border and gold; with MelloUI's default look or without MelloUI it keeps its own dark panel and gold title bar.

### Known issues

- **The picture of the Sync page is in English in every language.** The words around it are in yours.

## [0.5.2] no more "script ran too long" from the sync, and no sync work in combat or PvP

### Bug fixes

- **The game stopped GuildKeeper with "script ran too long", even mid-fight.** With tens of thousands of shared contacts, GuildKeeper compared every one with the guild's copy in a single moment, and the game stopped it. That work is now done a little at a time, a few milliseconds per frame, and contacts that have not changed are not checked again.
- **Guild sync no longer works while you are fighting.** In combat, in a battleground or in an arena, GuildKeeper's sync now waits: it checks nothing, sends no catch-up messages, and holds what guildmates send. It carries on by itself when combat ends or when you leave the battleground or arena.

## [0.5.1] Roster Rules uses the whole window

### Bug fixes

- **The Roster Rules list was six rows tall with half the window empty under it.** The rules list (Options > AddOns > GuildKeeper > Roster Rules) now fills the window down to the help text and the Undo button at the bottom, and its scroll bar shows only when the rules really don't fit.
- **Long rule conditions ended in "...".** Each rule's condition now uses the full width beside its name and wraps onto a second line when it needs one, so the whole condition shows.
- **A rank no rule touches took a full row to say so.** That rank is now a short row, with "no rule touches this rank" small and grey beside its name. Its + button is still there.

## [0.5.0] the guild master's settings go to officers automatically

### New features

- **A guild master's settings now reach officers without ticking anything.** On the guild master's own copy, every Push box on the Sync page (Options > AddOns > GuildKeeper > Sync) starts ticked, so recruiting, searching, welcoming, roster, remove, promote, demote, message of the day, trim limits and the role setups go to every lower rank whose Take box is ticked. Untick a box to keep that one to yourself. Every other rank still pushes only what it ticks. The first time the guild master logs in after the update, chat says: "Your settings now go to officers automatically: /gk sync to choose."
- **The Sync page says what happened to each push.** Under each setting you push, a line says when it was last sent and who took it, for example "taken by 2: Bob, Mira." A guildmate's copy tells yours when it takes a push.

### Known issues

- **An officer who logs in while the guild master is offline gets the guild master's settings only once the guild master is online.** Another officer can carry them, but they are held until the guild master confirms them, so nobody can pass off their own settings as the guild master's.
- **The recruiter's message pools are too large to push** (about 12,300 bytes; a push may be at most 12,000). The Sync page says so on that row. Give officers a setup string for them instead, as before.
- **A push never carries name lists.** The remove, promote and demote lists, kick exceptions, and helper mode still go by setup string only.

## [0.4.0] trim options on everything Core saves, with limits your guild lead can recommend

### New features

- **A Data page shows what Blades of Law Core keeps, and how big each part is.** Options > AddOns > GuildKeeper > Data lists each store with its number of entries and about how much of your saved file it takes.
- **You choose how long things are kept.** Contacts (who you whispered) are kept 90 days, members who left 365 days and at most 1,500, Info and flyers sent 180 days, and guild chat keeps the Chat page's two settings. 0 is no limit. Old entries are trimmed when you log in and log out, a little at a time, never in combat. "Trim now" does it at once.
- **Nothing that keeps recruiting right is ever trimmed.** People who joined, said no, were already in a guild, or whose reply is still waiting are kept; contacts inside the days before someone may be whispered again are kept, because they are the guild's shared record. The page lists the stores kept as they are, each with the reason.
- **Your guild lead can recommend limits.** Ticking Push for "Trim limits" on the Sync page, or a setup string, sends the guild lead's limits to officers and helpers. Each is a ceiling: you keep no more than your guild lead recommends, and you can set your own lower.
- **Trimming only touches your own copy.** Nothing is removed for anyone else, and nothing you trimmed comes back through the sync.

## [0.3.0] guild chat is recorded by Core itself, with trim options

### New features

- **Guild chat is recorded on every character, with nothing else to install.** Blades of Law Core now keeps your guild's chat, guild achievements and the guild's Discord lines, and officer chat when your rank can read it. Search it on Options > AddOns > GuildKeeper > Chat.
- **You choose how much is kept.** The Chat page has: record guild chat on or off, record officer chat on or off, keep for a number of days (7 to start with, 0 for no day limit), at most a number of lines (10,000 to start with), and Clear now (press twice). Old lines are trimmed when you log in and log out, never in combat.
- **Your old chat history comes with you.** The first time you log in, the guild lines kept by Blades of Law Chat or ChatRecorder are copied into Core once, and Core says how many. Those addons' own files are left as they were.

### Known issues

- **Whispers are not recorded by Core.** Use Blades of Law Whispers for those. GuildKeeper's whisper window shows this session's whispers only.
- **The game's own chat and combat log files are off unless you switch them on** on the Chat page. Members who had Blades of Law Chat keep the setting they had.

## [0.2.5] the Roster bar and the recruiting bar stay still in combat

### Bug fixes

- **The Roster bar jumped every time you went into or out of combat.** It grew taller to say "In combat: the roster button waits", its button vanished, and both came back when combat ended. Now the bar stays exactly as it was through combat: same size, same place, same text. Its button does nothing if pressed in combat (the game does not allow it then), and the bar catches up once, when combat ends.
- **The recruiting bar shrank in combat and grew back after.** It collapsed to a short label and hid its totals line and reply button for the fight. Now it keeps its size, label and buttons through combat. A whisper that arrives mid-fight shows on the bar when combat ends; pressing the bar's own buttons in combat still works and updates the label at once.

## [0.2.4] kick exceptions by rule (class, level, rank and more), for the whole guild

### New features

- **Kick exceptions can be rules, not just names.** A rule spares everyone who meets all its conditions: they are never proposed for removal, cannot be ticked on Remove Members or marked for removal, and are never blocked from a re-invite. Exceptions by name keep working beside the rules.
- **A rule can test class, level, rank, notes and more.** The conditions are class; level at least, at most or between; one or more ranks, or at or above a rank; public note or officer note contains; last online within some days; zone; an alt of a listed main; and joined within some days. Each rule has a name, an optional reason, an on or off switch and an optional end date.
- **Rules are made on Roster, Exceptions, Rules.** Type the conditions, for example rank >=Veteran level 60, and the page shows how many members the rule spares before you save. From chat: /gk exempt rule add "Raiders" rank >=Veteran level 60, and /gk exempt rule list, remove, on and off.
- **The rules reach the whole guild.** Every guildmate's GuildKeeper takes them, officers and helpers alike. Only a rank that can remove members can change them, and the others take changes only from the Guild Master and officers.
- **The Remove page says which rule spared someone.** The rule is named in the Why column and in the tooltip.

## [0.2.3] changing the level bands starts the search at the bottom; you can move where the search is

### New features

- **The Level bands page shows where the search is.** A gold arrow marks the band the search is on, and the status line says what is next, for example "Next: 30 – 39".
- **You can start the search from a band you choose.** Select one band on the Level bands page and press Search from here; the next search starts at that band. Moving the search by hand keeps everything the search has learned.
- **The recruiting bar moves the search a band at a time.** Its new < and > buttons move the search one band back or forward without spending a /who. With someone on the big button, the line under it says which search is next.
- **Two commands move the search from chat.** /gk from <level> starts the next search at the band holding that level, and /gk restart starts the search over from the bottom.

### Bug fixes

- **Changing the level bands left the search in the middle.** After adding, deleting or switching a band, Make bands, Undo, Copy auto layout, a new min or max level, or switching custom bands, the search carried on from wherever it was in the new list. A setup pasted in or pushed by an officer did the same. Now each of these starts the search over from the lowest band and the first class.

## [0.2.2] recruiters no longer whisper the same person twice

### New features

- **Recruiters no longer whisper the same person twice.** Recruiters' GuildKeepers tell each other, over the guild's hidden addon channel, who they are about to whisper and who they whispered. When someone asks for a guild in a channel or turns up in everyone's /who, only one recruiter gets them and the others' queues drop them. Someone whispered is left alone by every recruiter for 30 days by default, and helpers count too.
- **Recruiters who log in later learn the evening's whispers.** The guild sync passes who was whispered and when, never the message, so nobody pitches the same people again.
- **A reply or a Guild Finder applicant stays with its recruiter.** Someone already in your queue as a reply or an applicant stays yours to answer.

### Bug fixes

- **A watch-listed person set off one warning per place they appeared.** Each channel or search that showed them gave its own red warning and sound. Now there is one warning and one sound.
- **A whisper the watch list stopped was counted as sent.** Now it is not counted.

## [0.2.1] fixes from two rounds of bug hunting

### Bug fixes

- **A pushed setup could empty a guildmate's kick and promote lists.** When an officer pushed a Roster, Kicker or Promoter setup, a guildmate's kick list, promote list and kick exceptions could be wiped. Now a push leaves those lists alone, and a setup you pinned stays pinned.
- **A pushed setup could turn an officer into a helper.** An officer still on 0.2.0 could be switched into helper mode by a push. Now members on 0.2.0 get no Roster, Kicker or Promoter pushes until they update.
- **Officers' copies of the watch list and removals disagreed.** An older record from another officer could undo a newer edit or removal, and officers could see different member counts. Now every copy keeps the newest change.
- **Remove Members could file a removal from a half-loaded roster.** Opened before the roster had loaded, it could file removals from an empty or partial list. Now it never does.
- **A name on the kick exceptions could be blocked from a re-invite.** Now an excepted name is never blocked.
- **The Promote page marked the wrong people as Due.** With two promotion rules from one rank, Next rank showed Due for the wrong members. Now it shows Due for the right ones.
- **A promotion to your own rank loaded a macro the server refused.** A rule that would take someone to your rank or above loaded a macro the game server then stopped. Now the page shows that promotion as out of your reach.
- **Undoing the Forever ladder left people in the demote macro.** The macro still held demotions the page no longer proposed. Now it is emptied.
- **Two /gk rules commands changed nothing.** /gk rules set N officer and /gk rules set N emptynote left the rule as it was. Now they change it, and asking for officer notes on a rule with no note check says why it cannot.
- **The options window failed to open during a fight.** The options window and /gk config failed in combat. Now they say "try again after the fight".
- **Unticked bars stayed on screen until a reload.** Unticking the minimap button, the Recruiting bar or the Roster bar left it showing. Now it hides at once.
- **Two officers could both greet the same new member.** Now only one greets them.
- **GuildKeeper could read or set the message of the day during a fight.** Now it never touches the guild message of the day in combat.
- **Bringing over ChatRecorder's history dropped old lines.** Now every line comes over.
- **/gk diag counted invite errors raised during fights.** Now its invite error count leaves them out.

## [0.2.0] guild sync, removed people kept out of recruiting, queue kept

### New features

- **Guildmates' GuildKeepers share the guild's data and settings.** GuildKeeper passes them between guildmates who are online, quietly, with nothing in chat. The new Sync page (/gk sync) shows what is shared and lets you turn each part off. Higher ranks can push their settings to lower ranks, and you choose what you take.
- **People removed from the guild are never recruited again.** People who left on their own are left alone for 90 days. The new Removed & Left page lists both, with an Unblock button on each.

### Bug fixes

- **The recruiting queue was lost on every reload.** A /reload or logging out emptied the queue of people waiting to be whispered. Now the queue is kept.

### Known issues

- **A /reload does not load this version.** It adds new files, which the game reads only when it starts. Restart the game fully after updating.

## [0.1.0]

### New features

- **Blades of Law Core is on CurseForge.** It is the shared base every Blades of Law addon needs: the guild roster, setup strings from the guild master, the watch list, and one settings window with a minimap button. On its own it does nothing you can see.
