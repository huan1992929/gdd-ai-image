---
title: The Windows taskbar turns black when 朝晖影像 is maximized
description: On Windows 11, 朝晖影像 0.7.0 can turn the taskbar black or hide it when maximized. 朝晖影像 0.8.2 fixes this; update.
order: 10
verified: 0.8.2
---

Update 朝晖影像. Version 0.7.0 on Windows 11 could turn the taskbar black or hide it while the window was maximized. 朝晖影像 0.8.2 includes the fix.

## Symptoms

- You maximize the 朝晖影像 window, or switch it to full screen, and the Windows taskbar turns completely black or is hidden.
- After you resize the window and maximize it again, a black bar the height of the taskbar stays at the bottom of the screen.

## Fix

1. Check your version with **Help › System Info…**, which starts with "朝晖影像" and the version.
2. If it is older than 0.8.2, download the [latest release](https://github.com/huan1992929/gdd-ai-image/releases/latest). See [Install 朝晖影像](../getting-started/install.md).
3. Start 朝晖影像 again and maximize the window.

A user who saw the black taskbar on 0.7.0 confirmed that it is gone in 0.8.2 ([issue 3864](https://github.com/huan1992929/gdd-ai-image/issues/3864)).

## Why this happens

朝晖影像 draws its own title bar. When such a window was maximized, Windows sized it to cover the whole screen, taskbar included, took it for a full-screen app and dropped the taskbar's background. The fix keeps a maximized 朝晖影像 window clear of the taskbar ([issue 3144](https://github.com/huan1992929/gdd-ai-image/issues/3144), [pull request 3308](https://github.com/huan1992929/gdd-ai-image/pull/3308)).

## Still stuck?

If you still see it on 0.8.2, add your Windows version and 朝晖影像 version to [issue 3864](https://github.com/huan1992929/gdd-ai-image/issues/3864), or ask in [Discord](https://github.com/huan1992929/gdd-ai-image). As a test, you can switch on **System title bar** under **Edit › Preferences › Interface…**, click **Apply** and restart 朝晖影像; Windows then draws the title bar. See [Get help with a problem](get-help.md) for what to include.
