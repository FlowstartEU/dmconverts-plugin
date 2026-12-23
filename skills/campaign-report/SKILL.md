---
name: campaign-report
description: Reads dmconverts results and presents the funnel for each campaign as a short table. Use when the user asks how campaigns or posts performed, what is active, or how much of their usage is spent.
---

# Campaign report

Use these read tools: `get_stats`, `list_campaigns`, `get_campaign`, `list_posts` and `get_usage`.

## Steps

1. Pick the period. If the user gave none, use 30 days and say so.
2. Call `get_stats` for the workspace totals.
3. Call `list_campaigns` to get the campaigns and their status. Page through with the cursor if there are more.
4. Call `get_campaign` for each campaign you report on. It returns the funnel counts, including link clicks and orders. Call `list_posts` when they ask about posts or reels.
5. Call `get_usage` only if they ask about limits or how much they've used.

## How to present it

Open with one or two sentences on what stands out. Then give a short table, one row per campaign, with the columns the data has: opening, DMs sent, coupons, link clicks, orders. Keep it to the campaigns that matter. If there are many, show the top few and say how many you left out.

State revenue per currency as returned. Don't add currencies together.

## Rules

- When a number is zero, write 0 and say what it means, for example "no link clicks yet". Don't skip it or soften it.
- Never invent or estimate a figure. If a tool didn't return it, say it isn't available.
- Never guess at causes. Say what the numbers show and, if useful, offer one thing to check.
- dmconverts doesn't expose comment text, DM text or individual people. If asked for them, say that only aggregate counts are shared.
- If a tool returns an error, report the error in plain words and stop. Don't retry in a loop.
