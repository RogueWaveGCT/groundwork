---
name: memory-audit
description: Guided monthly review of Claude's saved memory to find and remove anything that should not be there: client names, unpublished pricing, personal data, stale facts. Use when the user says "audit my memory", "review what Claude has saved", "clean up my memory file", "monthly memory check", or when a calendar reminder fires the memory review. Walks the user through the saved memory item by item and proposes removals for confirmation.
---

# Memory audit

A guided monthly pass over Claude's saved memory. Saved memory is convenient, but it
quietly accumulates things that should not live there: a client's name, a price you
have not made public, a personal detail, a fact that is now out of date. This skill
walks the memory file item by item so you can decide what stays and what goes.

Run it once a month, or whenever you have shared something sensitive in a session.

## What this skill does NOT do

It never deletes anything on its own. It surfaces candidates and asks. You confirm
each removal. The user stays in control of their own memory.

## The checklist

Work through the saved memory and flag any item that matches one of these. Read the
item aloud to the user, say which rule it trips, and ask whether to keep or remove it.

1. **Client and third-party names.** Any named client, prospect, supplier or partner.
   Memory should hold your working preferences, not a roster of who you work with.

2. **Unpublished pricing and commercial terms.** Day rates, quotes, discounts, margins,
   deal values, anything you would not put on a public page.

3. **Personal data.** Home address, phone, date of birth, ID numbers, family details,
   health, anything about an identifiable individual. Yours or anyone else's.

4. **Credentials and secrets.** API keys, tokens, passwords, webhook URLs. These must
   never be in memory. If you find one, remove it and rotate the credential.

5. **Stale facts.** Anything time-bound that has since changed: an old role, a finished
   project, a superseded decision, a price that has moved. Out-of-date memory is worse
   than none, because it is trusted.

6. **Over-specific one-offs.** Detail captured for a single task that will never recur.
   It adds noise and crowds out the preferences that actually matter.

## How to run the review

1. Open the saved memory and read it in full.
2. Go item by item. For each, check it against the six rules above.
3. For every item that trips a rule, tell the user: the item, the rule, and a one-line
   reason. Propose removing or rewording it.
4. Wait for the user's decision on each. Only act on confirmation.
5. Apply the agreed removals and rewordings.
6. Finish with a short summary: how many items reviewed, how many removed, how many
   reworded, and a note of the next review date (one month out).

## Good outcome

A lean memory of durable, safe, current preferences. No names, no prices, no personal
data, no secrets, nothing stale. If in doubt about an item, take it out: memory should
earn its place.
