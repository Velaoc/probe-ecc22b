<!-- foundation:identity -->
# probe-ecc22b

One-page guestbook: a visitor types a short message and sees the wall of messages, newest first.

- Site: https://probe-ecc22b.api.holode.xyz
- Support: support@probe-ecc22b.api.holode.xyz
<!-- /foundation:identity -->

## What this is

One-page guestbook: a visitor types a short message and sees the wall of messages, newest first.

## Who it is for

- visitor (guest, no account needed)

## Main features

- **Post a message** — Visitor types a name and short message and submits; it appears at the top of the wall.
- **Read the wall** — Visitor sees all messages, newest first, on the single page.

## Core entities

- Message

## Run locally

```bash
bundle install
bin/rails db:prepare
bin/dev
```

Requires Ruby, PostgreSQL, and the usual Rails toolchain. See `bin/setup` if present.

## Demo

A handful of starter guestbook messages so the wall isn't empty on first load.

## Deploy notes

Production `config.hosts` is derived from `domain` in `config/foundation.yml`. Keep that value aligned with the real host or every request will 403.
