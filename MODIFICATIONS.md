# Remoto Support Kit: modified version of RustDesk

This is a modified version of RustDesk 1.5.3, distributed under the GNU AGPL v3 (see `LICENCE`). It is not made or endorsed by the RustDesk authors.

- Upstream: https://github.com/rustdesk/rustdesk at commit `a0c0963c483fc8f1aeed4547787d1673adcb583c`
- Upstream: https://github.com/rustdesk/hbb_common at commit `450cc1d7b729cfa8d19b5a7527c9cc2fe54cf5eb` (included here as a plain folder in `libs/hbb_common`)

## Changes (November and December 2026)
- Product name, icons, colors and main screen style (`flutter/`, `res/`, `Cargo.toml`, `src/lang/es.rs`).
- Own rendezvous server over WebSocket (`wss`) (`libs/hbb_common/src/config.rs`, `src/websocket.rs`).
- Local log of incoming sessions, `sessions.jsonl` (`src/server/connection.rs`).
- The server public key is not stored in the source: it is read from the `RS_PUB_KEY` environment variable at build time.
- The upstream CI workflows are not included.
