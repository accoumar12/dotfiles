---
name: review-channels
description: Lookup of where to send a PR review request on Slack, per repo - a channel or a person (DM). Use when asked to post, share or request a review for a PR.
---

# Review channels

Pick the target from the PR's repo name.
A target is either a channel (`#name`) or a person (`@name`, send as a DM).

| repo | target | notes |
|---|---|---|
| pxc | @Will Reynolds | |
| pxs | #product-components-modelling-dev | |
| pxd | #product-components-data-manipulation | always create a Linear ticket in the funnel (team `FUN`, "Discrepancy Report" template) linked to the PR, and link it in the message |
| pxi | @Lucien Walewski | |
| px-pydantic-utils | @Will Reynolds | |
| abax | #product-components-modelling-dev | |
| flux-pipelines | #product-components-framework | |

If the repo is not listed: ask me, don't guess.

## Message

```
<one-line description>
:review: [<repo>#<number>](<pr-url>) (<size>)
```

- `<one-line description>`: what the PR does, in a few words. Casual, lowercase, no trailing period.
- Links: always the markdown form `[<repo>#<number>](<pr-url>)`. A bare URL does not render as a working link in the Slack draft.
- `<size>` is `small`, `medium` or `large`, judged from the PR diff.
- Several PRs to the same target go in one message, one description + `:review:` pair per PR. Slack allows only one draft per channel or DM.
- pxd: add a line linking the funnel ticket, e.g. `created [FUN-123](<ticket-url>) for it`.

Example:

```
move docs QA off the deprecated px-docs repo
:review: [px-libraries-pxd#613](https://github.com/PhysicsXLtd/px-libraries-pxd/pull/613) (small)
created [FUN-3354](https://linear.app/physicsx/issue/FUN-3354) for it
```

## Sending

Ask me whether to save it as a Slack draft or send it directly.
