---
title: Accessibility
description: How this website meets the Web Content Accessibility Guidelines, and where it doesn't yet.
---
# Accessibility

I want everyone to be able to use this website. It aims to meet the [Web Content Accessibility Guidelines (WCAG) 2.2](https://www.w3.org/TR/WCAG22/) at level AAA.

## What this website does

- Every page has landmarks, a "Skip to main content" link and a logical heading structure.
- Text has a contrast ratio of at least 7:1 against its background, in both light and dark mode, including code samples.
- Everything works with a keyboard, with a clear focus outline. Code samples can be scrolled with the arrow keys.
- Buttons and links outside sentences are at least 44 by 44 pixels.
- You can zoom to 400% and pages reflow without scrolling sideways.
- Links that open in a new tab say so.
- Images have text alternatives.

## Known limitations

Some parts of the website don't meet the guidelines yet.

One doesn't meet level A:

- **Moving content (WCAG 2.2.2):** the post about [building a Tube Status widget](/posts/tube-status-widget/) has an animated image that can't be paused.

Others don't meet level AAA:

- **Video (WCAG 1.2.6, 1.2.7 and 1.2.8):** videos of my talks don't have sign language interpretation, extended audio description or a full transcript.
- **Images of text (WCAG 1.4.9):** some posts include screenshots of apps and developer tools. Their text alternatives describe what they show.
- **Location (WCAG 2.4.8):** pages don't show where they sit within the website.
- **Unusual words and abbreviations (WCAG 3.1.3 and 3.1.4):** posts use technical terms and abbreviations, such as API, CI and SDK, without explaining them.
- **Reading level (WCAG 3.1.5):** posts are written for software developers and don't have simpler versions.

## Feedback

If you find something on this website hard to use, please email [mail@oliverbinns.co.uk](mailto:mail@oliverbinns.co.uk) and I'll do my best to fix it.

This statement was last reviewed in December 2026.
