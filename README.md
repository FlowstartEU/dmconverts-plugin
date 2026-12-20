# dmconverts for Claude

dmconverts runs Instagram comment-to-DM campaigns for online shops. When someone comments a keyword on a post or reel, dmconverts sends them a direct message with a link or a discount code.

This plugin connects Claude to your dmconverts workspace and adds three skills:

- `get-started` explains what Claude can and can't do with your campaigns.
- `campaign-report` reads your numbers and shows the funnel for each campaign.
- `campaign-setup` walks you through a new campaign and asks before anything goes live.

## Install

In the Claude plugin directory, search for dmconverts and add it. To install from this repository instead, run these in Claude Code:

```
/plugin marketplace add FlowstartEU/dmconverts-plugin
/plugin install dmconverts@dmconverts-plugin
```

You need a dmconverts account with a connected Instagram professional account. On first use Claude opens the dmconverts sign-in page. You choose read-only or read-and-write access there. The plugin only talks to `https://dmconverts.com/api/mcp` and has no scripts or other network calls.

## What it can't do

dmconverts never returns comment text, DM text or data about individual commenters. Claude can't send a single DM and can't delete campaigns. Those stay in the dmconverts app.

## Disconnect

Remove the connection in your Claude connector settings, or revoke access in the dmconverts app.

## Privacy and support

- Privacy policy: https://dmconverts.com/privacy
- Terms: https://dmconverts.com/terms
- Support: https://dmconverts.com/contact
- Setup guide: https://dmconverts.com/docs/mcp

## ChatGPT

The `openai/` folder holds the source for the ChatGPT package. `scripts/build-chatgpt-zip.sh` builds `dist/dmconverts-chatgpt.zip` from it and the shared `skills/` folder.

## License

MIT, see `LICENSE`.
