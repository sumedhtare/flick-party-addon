# Flick Party Server

Home Assistant add-on that runs the Flick watch-party room server
(`server.mjs`): TMDB identity sync, a host playback clock, subtitle/HLS
proxy, and the prebuilt web player.

- Listens on port **8787** (HTTP + WebSocket), published to the LAN.
- Health check: `GET /health`.

## Configuration

| Option | Description |
|--------|-------------|
| `tmdb_api_key` | TMDB API key used by the server's TMDB proxy. Leave blank to run without TMDB features. |
| `wyzie_api_key` | Optional Wyzie subtitles API key. |
| `wyzie_base_url` | Wyzie base URL (default `https://sub.wyzie.io`). |
| `app_version` | Reported app version string. |

After starting, open `http://<home-assistant-ip>:8787/`.

The web player is prebuilt with `VITE_WEB_PLAYER_ENABLED=true`.
