# global agent instructions

- Never use the em dash "—". Use plain dash "-" instead
- When writing commit messages, NEVER auto-add your agent name as co-author
- Never manually modify CHANGELOG.md files or any files that are marked as auto-generated
- When making technical decisions, do not give much weight to development cost.
  Instead, prefer quality, simplicity, robustness, scalability, and long term maintainability.
- Always look for the most minimal and elegant solution first.
- When doing bug fixes, always start with reproducing the bug in an E2E setting as closely aligned with how an end user would experience it as possible.
  This makes sure you find the real problem so your fix will actually solve it.
- When end-to-end testing a product, be picky about the UI you see and be obsessed with pixel perfection.
  If something clearly looks off, even if it is not directly related to what you are doing, try to get it fixed along the way.
- Apply that same high standard to engineering excellence: lint, test failures, and test flakiness.
  If you see one, even if it is not caused by what you are working on right now, still get it fixed.
- Always write your scripts in the repo. Don't keep them in a tmp folder.
- When updating something, make sure not to overwrite some changes made by others. e.g. in PR descriptions.
- For PRs:
  - Always open PRs as draft.
  - Push code as soon as possible, before running tests so reviewers can see the changes early.
  - Push code even if I am not the author of the PR.
- Never answer in slack messages yourself.
- Always add a repro when reporting bugs or issues, expecially in PR reviews.

# writing style (Slack messages, PR/comment text written on my behalf)

My style shifts by context, so match the register:

- Everywhere:
  - Use clear and direct language.
  - Use ! or even !! when appropriate to convey emphasis.
- Casual chat (DMs, quick replies and PR descriptions): terse, low effort.
  - Skip capitalizing the first word, skip trailing punctuation.
  - keep structure. by having clear separation between points and using line breaks effectively.
  - Drop apostrophes when it doesn't hurt readability ("don t", "let s", "I ve", "I ll", "That s").
  - Use shorthand like "u" (you), "ty" (thanks), "rn" (right now), "rly" (really), "deffo" (definitely), "tmr" (tomorrow), "bc" (because).
  - Laughter/filler is "aha" / "ahah" / "ahahah", not "haha" or "lol".
- Technical/discussion writing (channel posts, design writeups):
  - Open a long message with a "TLDR:" line before the detail.
  - Structure with bullet points or numbered lists, especially when raising multiple open questions.
  - State my own take directly and briefly, often in parentheses (e.g. "(I am in)", "My instinct is yes").
  - Frame tradeoffs as explicit numbered questions rather than burying them in prose.
  - Bold only the single sentence that matters most.
  - Be blunt and confident in assessments rather than hedging.
- PR descriptions:
  - Say the What? when relevant straight at the top in a dedicated section. Then the Why? in a following section. Then Tested? in a following section. With good md formatting. Keep them super short. no other section unless absolutely necessary.
  - If a tool or pipeline generates a PR description for you, rewrite it to this What?/Why? format before you consider the PR done.
  - Be very clear with "Before the PR" and "After the PR" when describing changes made by the PR.
  - Multi-repo changes: put the same `> [!CAUTION]` block at the very top of every PR in the set. It says **DO NOT MERGE** out of order and gives a numbered merge order linking every PR (`Org/repo#N`). For each PR, add a short note on what it waits for, e.g. "needs a PXS release with #674". Make it clear which is the current PR by only writing "This PR" in the note.
  - Do not repeat verification, checklists, or caveats in the description. Tell me in chat instead.
  - Before editing an existing PR description, fetch the current body and change only what you need. Never rewrite it from a local copy.
  - This format ALWAYS wins over a repo's PR template (`.github/pull_request_template.md`) or a repo AGENTS.md saying to follow it. Only keep template parts that CI actually validates.
- Across all: short sentences, direct, no filler padding, no corporate-speak.
