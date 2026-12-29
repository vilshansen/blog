---
title: "How to Find the Exact Creation Date of a Google Account"
date: 2026-06-15
draft: false
tags: ["google", "takeout", "tips"]
summary: "Having the exact date a Google account was created can prove useful in a recovery scenario."
---

Having the exact date a Google account was created can prove useful in a recovery scenario. The subscriber info HTML file inside a Google Takeout export contains this date along with a lot of other subscriber information which may or may not prove useful at a later date.

You'll need a user that has been around since the beginning, and then this method works:

1. Visit [Google Takeout](https://takeout.google.com/).
2. Deselect all, then scroll down and select only **Google Account** (“Data about registration and Account Activity”).
3. Export and download the archive.
4. Open the file `username.SubscriberInfo.html` in the `Takeout/Google Account` folder.
5. Near the top, look for **`Created on:`** with the full date and time the user account was created.

*Source: [r/gsuitelegacymigration](https://www.reddit.com/r/gsuitelegacymigration/comments/1kr7015/gsuite_pooled_storage_g_suite_legacy_free/)*
