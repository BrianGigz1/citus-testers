# Mission: test CITUS as a brand-new user

Follow every rule and use only the tools of [AGENT_BRIEF.md](../AGENT_BRIEF.md) (read it first); this brief only sets
what to test. CITUS is a logistics "super app" (shipping, tracking, payments, a social feed, a marketplace). The app
talks to a test server; nothing you do costs money or reaches real customers.

## Ignore
- A grey "Open debugger to view warnings" banner at the bottom: this is a test build. Close it with its X.
- Notification permission dialogs: answer "Don't allow".

## Steps
1. On the welcome screen there must be exactly two ways in: "Sign In" and "Create Account" (no guest access).
   Report anything else.
2. Create Account: register as a **Customer** with a new address `qa-<PERSONA>-<4 random digits>@citus.test` and a
   password of 14+ characters that you invent. Report unclear errors, cut-off text, the keyboard hiding fields, and
   whether you end up signed in.
3. Home: open at least 4 different modules from "Available Features" and go back each time. Report crashes, empty
   screens without explanation, "coming soon" dead ends and texts that are cut off or not translated.
4. Social (the camera icon "Social"):
   - tap a round story at the top: it must open full screen; tap right to go on, X to close;
   - in a post with a "1/3" counter, swipe the photo sideways: the counter must change;
   - open Explore (compass), search for `delivery`, tap a tile: the post must open and you must be able to scroll on;
   - open your profile (last icon), tap a tile in the grid: same check. The grid must show 3 tiles per row.
5. Sign out (Settings or the profile) and sign in again with the account from step 2.

## Report
For each problem: the screen, what you did, what you expected, what happened, and the screenshot numbers.
Do not report the debug banner from "Ignore".
