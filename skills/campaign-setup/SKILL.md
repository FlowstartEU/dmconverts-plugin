---
name: campaign-setup
description: Guides the user through creating a dmconverts campaign draft and activating it safely. Use when the user wants to create, edit, activate or pause a comment-to-DM campaign.
---

# Campaign setup

Use `get_workspace` to find the Instagram account, then `create_campaign_draft`, `update_campaign`, `activate_campaign` and `pause_campaign`.

## Collect first

Before calling `create_campaign_draft`, you need all of these from the user. Ask for what is missing, one short question at a time.

1. The keyword people will comment, for example COFFEE.
2. Whether it applies to one trigger post or reel, or to any post. If one, which post. `list_posts` can help them find it.
3. The DM text.
4. The link the DM should send, or the discount code to offer.
5. A campaign name. Suggest one if they don't have it.

Use the Instagram account id from `get_workspace`. If there is more than one account, ask which.

## Draft

Create the draft. A draft sends nothing. Then show it back in plain words: name, keyword, trigger, DM text, link. Ask if anything should change and use `update_campaign` for edits. If the tool returns field issues, explain each one and fix it with the user.

## Activate

Activation needs more than a draft has: a privacy URL, an opening message, keywords, and the follow prompt and email ask messages when those are switched on. Anything missing comes back as field issues. Work through them with the user.

Before calling `activate_campaign`, say this clearly: once active, real Instagram users who comment the keyword will start receiving DMs. Then ask for an explicit yes. A vague "ok" or "go ahead" earlier in the chat doesn't count. If the answer isn't a clear yes, leave the campaign as a draft.

A campaign without keywords can only be activated in the dmconverts app. Tell the user that and don't try to work around it.

## Pause

`pause_campaign` stops new DMs. Confirm which campaign before pausing, then report the new status.

## Rules

- Never activate without the explicit yes described above.
- Don't invent DM text, links or keywords. Use what the user gave you.
- Report what the tool returned, including the campaign status. Don't say a campaign is live unless the status says so. It may show as syncing while discount codes are created.
- Share the link to the campaign in the dmconverts app that the tool returns.
