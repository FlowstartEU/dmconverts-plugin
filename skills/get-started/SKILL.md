---
name: get-started
description: Explains what the dmconverts connector can and can't do, how sign-in and access levels work, and how to disconnect. Use when someone is new to dmconverts in Claude or asks what it can do.
---

# Get started with dmconverts

dmconverts sends Instagram DMs automatically when people comment a keyword on a post or reel. This connector lets you look at those campaigns and manage them from chat.

## What you can do

- See funnel numbers for the workspace or one campaign: DMs sent, coupons handed out, link clicks, orders.
- List campaigns, posts and plan usage, and get aggregate contact counts.
- Create campaign drafts, edit campaigns, and activate or pause them.

## What you can't do

- Read comment text or DM text.
- See data about individual people, such as usernames or emails. Only counts are shared.
- Send a single DM.
- Delete campaigns. That happens in the dmconverts app.

If the user asks for one of these, say so directly and point to the dmconverts app at https://dmconverts.com when it applies.

## Sign-in and access

The first time a tool runs, the user signs in to their dmconverts account in a browser window. There they choose read-only or read-and-write access. Read-only covers reports. Creating, editing, activating and pausing campaigns needs read-and-write. If a write tool fails because of access, tell the user to reconnect and pick read-and-write. Don't retry in a loop.

The user needs a dmconverts account with a connected Instagram professional account. If `get_workspace` shows no Instagram account, tell them to connect one in the dmconverts app first.

## Disconnect

Remove the dmconverts connector in Claude's connector settings, or revoke access in the dmconverts app.

## Where to start

Suggest one of these:

1. "How did my campaigns do in the last 30 days?" (uses the `campaign-report` skill)
2. "Help me set up a campaign for comments that say COFFEE." (uses the `campaign-setup` skill)
