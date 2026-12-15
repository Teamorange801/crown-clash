# 👑 CROWN CLASH — YouTube LIVE Interactive Game Overlay

A vertical **1080 × 1920 (9:16)** HTML5/Canvas overlay for **YouTube Live via OBS**
(TikTok LIVE sync still works as an optional mode — see §3). Two teams (RED vs BLUE) push
a giant golden crown into the enemy pit. Viewers play free by commenting **RED**/**BLUE**
and liking — but **Super Chats** (scaled by dollar value), **Super Stickers**, **Super
Thanks** and **channel memberships** cause the huge moments: lightning storms, rocket
barrages, a dragon cannon in slow-motion, meteor showers, and a full-screen **LEGEND DROP**
that crowns the gifter KING/QUEEN of the stream.

- Single file: `index.html` — no build step, no accounts, no API keys, no external assets
  (all art is drawn on canvas, all sound is synthesized with WebAudio).
- Runs anywhere static files are served — including **GitHub Pages** (see below), so you can
  open it on your phone, and it can be **installed to the home screen** like an app.
- Demo bots keep the screen alive before real viewers arrive, and fade out automatically
  once real websocket viewers show up.
- Rounds auto-restart every ~75 seconds (3‑2‑1 countdown → battle → winner dance + confetti →
  losers get pie-splashed → **ROUND MVP** → next round). Wins carry across rounds.
- The losing team gets **COMEBACK x2 🔥** (double gift power), announced on screen — this is
  what keeps scores close and starts gift wars.

---

## 📱 Run it on your phone via GitHub Pages (free)

**Live URL:** <https://teamorange801.github.io/crown-clash/>

Open that on your phone's browser and Crown Clash fills the screen in full-screen portrait
with demo bots playing. Tap **🎮** (bottom-right) to open the simulate panel and test gifts
with your finger; the panel starts collapsed on small/touch screens so the game is unobstructed.
Add `?clean=1` for a controls-free view, and use your browser's **"Add to Home Screen" /
"Install app"** to pin it like a native app (it also caches for offline opens).

### Publishing your own copy (2 minutes)

This repo already contains a GitHub Actions workflow (`.github/workflows/pages.yml`) that
deploys GitHub Pages on every push to `main`. To publish your own fork/copy:

1. Create a **public** repo on GitHub (free Pages hosting needs a public repo) and push this
   folder — `index.html` must be at the repo root:
   ```bash
   git init -b main && git add . && git commit -m "Crown Clash"
   git remote add origin https://github.com/<YOUR-USERNAME>/crown-clash.git
   git push -u origin main
   ```
2. In the repo: **Settings → Pages → Build and deployment → Source: GitHub Actions**.
3. Wait for the "Deploy Crown Clash to GitHub Pages" action to go green (Actions tab),
   then open `https://<YOUR-USERNAME>.github.io/crown-clash/` on your phone.
4. Every later `git push` redeploys automatically.

> ⚠️ **Websockets + HTTPS:** GitHub Pages is served over HTTPS, so a real TikTok connector
> must be reachable via a secure `wss://…` URL (`CONFIG.wsUrl` or `?ws=wss://…`) — browsers
> block plain `ws://` from HTTPS pages (and your PC's `localhost` isn't reachable from a
> phone anyway). Demo mode works fully on the phone with no connection at all.

---

## 1. Quick start (test it right now, on your PC)

Either just open the file, or serve it locally (recommended — matches how OBS will load it):

```bash
cd crown-clash
python3 -m http.server 8000
# then open http://localhost:8000/index.html
```

You should immediately see a battle with demo bots playing. Use the **🎮 DEMO / SIMULATE**
panel (bottom-left) or your keyboard:

| Key | Action |
|-----|--------|
| `1` | 💬 Super Chat $1 (25 coins) |
| `2` | ⭐ Super Sticker $2 (50 coins) |
| `3` | ❤️ Super Thanks $5 (125 coins) |
| `4` | 💎 Mega Super Chat $10 (250 coins, dragon slow-mo) |
| `5` | 🔥 Super Chat $25 (625 coins, meteor shower) |
| `6` | 👑 Legend Drop $50 (1250 coins, NUKE) |
| `L` | 👍 100 likes (milestone push + heart rain) |
| `F` | 👋 New member (spawns a fighter) |
| `B` / `N` | 💬 Someone comments BLUE / RED |
| `S` | ↗️ Share (team gets SHARE BOOST x2 for 10s) |
| `M` | 🔊 Mute / unmute |
| `T` | 🗣️ Toggle TTS shout-outs |
| `H` | Hide/show **all** on-screen controls (stream-clean frame) |

**60-second test script**

1. Click **💬 Super Chat $1** — a thank-you banner with avatar + name pops centre-screen for ~3s,
   the fighter attacks, sparks burst, a lightning bolt hits the enemy side, and the crown shoves.
2. Click **👍 100 Likes** — heart rain + "100 LIKES! +PUSH".
3. Click **👑 Legend Drop $50** — full-screen explosion, confetti cannons, the supporter becomes a giant
   crowned KING/QUEEN with their name in gold lights, and the crown gets a monster shove.
4. Click **💬 Comment BLUE**, then spam **Super Chat $1** from anyone 3 times quickly → **COMBO x3 🔥**.
5. Press `H` to hide the panel and see exactly what viewers will see.

---

## 2. Add it to OBS (for YouTube Live) as a Browser Source

1. Start a local server in the `crown-clash` folder (command above, or `./start-live.sh`),
   or put `index.html` anywhere your streaming PC can open it over HTTP.
2. In **OBS**: *Sources → + → Browser Source*. (TikTok LIVE Studio also works for the
   optional TikTok mode — same Browser Source steps.)
3. Set:
   - **URL:** `http://localhost:8000/index.html?clean=1`
     (`?clean=1` hides all DOM controls/buttons so only the game frame is on stream.
     Press `H` inside the source — or remove `clean=1` — to get the panel back for testing.)
   - **Width / Height:** `1080` × `1920`
   - Tick **"Control audio via OBS"** if you want OBS to mix the game sound; otherwise the
     overlay's own 🔊 toggle (key `M`) controls it.
4. Position/scale the source to fill your vertical canvas. The overlay internally renders at
   exactly 1080×1920 and letterboxes itself to any window shape, so it never distorts.

> Tip: keep the browser source **interacted/active** in the background while streaming so its
> animation loop keeps running at 60fps.

---

## 3. Connect real LIVE events — YouTube (primary) + TikTok (optional)

### ▶️ YouTube Live — go live in OBS, then sync the game (no server needed)

**A. Send OBS to YouTube (one of these):**

- **Easiest — built-in YouTube service:** OBS → **Settings → Stream → Service: YouTube**,
  then click **Connect account** and sign in with your Google/YouTube account in the
  browser window OBS opens. OBS fills in your stream key for you — nothing to copy.
- **Or Custom:** YouTube Studio (`studio.youtube.com` → **Go Live**) → **Stream** tab →
  copy the **Stream Key**; in OBS use **Service: Custom…**, Server
  `rtmp://live.rtmp.youtube.com/live2`, Stream Key = that key. (YouTube keys are
  long-lived — you can reset them in Studio, unlike TikTok's per-stream keys.)
- Set **Settings → Video** Base + Output to **1080 × 1920**, add the game as a
  **Browser Source** (`http://localhost:8000/index.html?clean=1`, 1080×1920), then
  **Start Streaming** and set your title/category in YouTube Studio.

**B. Sync Crown Clash to your YouTube chat (free API key, ~2 minutes, once):**

1. Go to [Google Cloud Console](https://console.cloud.google.com/) → create/select a project
2. **APIs & Services → Library → “YouTube Data API v3” → Enable**
3. **APIs & Services → Credentials → Create credentials → API key** (restrict it to
   YouTube Data API v3 under *API restrictions* if you like)
4. In the game panel (🎮): paste the key into **YouTube Data API key**, paste your live
   stream's **video ID** (from your `youtube.com/watch?v=…` live URL) into **Live video ID**,
   then **▶️ Connect YouTube** — the pill turns `● YOUTUBE LIVE` once you're broadcasting
   (while offline it retries automatically until the stream goes live).

The game then polls your live chat directly:
**RED/BLUE comments join teams**, **Super Chats attack** ($1 ≈ 25 coins → $50+ Legend Drop;
bigger $ = bigger tier), **memberships** fire a gift attack and spawn a soldier. The key is
stored only in this browser (`localStorage`) — but note the free daily quota (~10k units)
covers roughly 1–2 hours of polling per day at the API's suggested interval; request a quota
increase in Cloud Console if you stream longer daily. Super Chat/Stickers/Thanks also need
your channel to be eligible for monetisation features per YouTube's rules.

### 🔌 TikTok LIVE sync (optional original mode)

The game can also listen to a websocket that emits TikTok LIVE events (chat / like / gift /
follow / share / member / subscribe / viewer counts) via the **🔌 TikTok LIVE sync** section
in the panel (it remembers your settings in the browser), or via the `CONFIG` object at the
top of the script in `index.html`:

```js
const CONFIG = {
  wsUrl: "ws://localhost:8080",   // ← your connector/bridge websocket URL ("" = demo only)
  wsMode: "auto",                 // "auto" | "plain" | "socketio"
  tiktokUsername: "",             // your @handle, for tiklive-style subscribe messages
  youtubeApiKey: "",              // free YouTube Data API v3 key (panel stores it locally)
  youtubeVideoId: "",             // your live video ID / watch URL
  roundSeconds: 75,               // battle length (60–90)
  soundOn: true,                  // synthesized SFX on/off
  ttsOn: false,                   // "Thank you, Mia!" speech — off by default
  botsOnStart: true,              // demo bots on/off at load (also ?bots=0)
  stopBotsWhenReal: true,         // bots fade out when real viewers arrive
  likeThreshold: 100,             // likes per milestone push
  maxVisiblePerTeam: 25,          // fighters drawn per team; extras → "+N CROWD"
  // …gift tier thresholds live in the TIERS list just below CONFIG (min coin values).
};
```

**URL overrides** (no file edits needed): `?ws=wss://…&tt=yourname&clean=1&muted=1&tts=1&bots=0&round=60`

### Go live on TikTok — recommended: tiklive (no code, same PC as OBS)

[tiklive](https://github.com/talkaboutdesign/tiklive) is a free local connector server
(desktop app for macOS/Windows, or `npx tiklive` with Node 22+). It watches your TikTok
room and broadcasts every event over a websocket. Crown Clash understands its protocol
directly (envelopes, `streaking` gift flag, live viewer counts — all tested end-to-end).

1. **Start tiklive on your streaming PC** and, in its dashboard (`http://127.0.0.1:8080`),
   enter **your TikTok @username**. It connects whenever you are live.
   - If your OBS browser source serves Crown Clash from a different origin than tiklive
     (e.g. `http://localhost:8000`), start tiklive with
     `--allow-origin http://localhost:8000` (repeat per origin), otherwise tiklive
     correctly rejects the cross-origin websocket:
     ```bash
     npx tiklive --allow-origin http://localhost:8000
     ```
2. **In Crown Clash**, open the panel (🎮), fill in **Your TikTok @username**, click the
   blue **tiklive server** preset, then **🔌 Connect**. (Or paste
   `ws://127.0.0.1:8080/ws?username=YOURNAME` into the URL box and Connect — the
   `?username=` form subscribes without the message.)
3. The panel pill turns **`● LIVE SYNC`** and the top-right 👥 counter shows your real
   viewer count. Go live on TikTok — chat/likes/gifts/follows/shares now drive the game,
   demo bots fade out *and are removed from the leaderboard*, and real gifters take over
   the Top Gifters board. Disconnect any time with **✖ Disconnect**.
4. **Before you are live**, test the whole chain with tiklive's fake feed: use username
   `demo` in step 2 — you'll see demo viewers joining, following and gifting in the game.
   (For OBS, point the browser source at the PC-hosted page, e.g.
   `http://localhost:8000/index.html?clean=1`, so the page can reach tiklive on loopback.)

#### 🖥️ Going live from this PC (OBS on Linux pictured; same on Windows/Mac)

Everything except your TikTok login + the final **Go Live** button can be pre-started.
From the repo folder these two commands bring the whole stack up (game page + connector):

```bash
python3 -m http.server 8000 &                     # Crown Clash page
npx tiklive --allow-origin http://localhost:8000 & # TikTok event connector
```

Then in **OBS Studio** (install: `flatpak install --user -y flathub com.obsproject.Studio`
on Linux, or obsproject.com on Windows/Mac):

1. **Settings → Video:** set Base (Canvas) Resolution and Output Resolution to
   **1080 × 1920**.
2. **Sources → + → Browser Source:** URL `http://localhost:8000/index.html?clean=1`,
   Width `1080`, Height `1920`. (This is the exact same frame as §2 — `?clean=1` hides
   the panel/buttons so viewers only see the game.)
3. In the game panel: **🤖 bots off** if you like, enter your @username in the sync
   section → **tiklive server** preset → **🔌 Connect**; wait for `● LIVE SYNC` and test
   with `demo` first (see step 4 above).
4. **Settings → Stream:** choose your TikTok ingestion. TikTok's own route is the
   **TikTok LIVE Studio** app (Windows/Mac): add this same page there as a Browser Source
   and stream from inside LIVE Studio. In OBS, use **Custom…** with the RTMP server +
   stream key your TikTok LIVE account provides for third-party encoders (menu wording
   varies by account/region), or send OBS's **Virtual Camera** into LIVE Studio.
   Nobody can press this last step for you — it needs *your* TikTok login.
5. Press **Go Live** in TikTok/OBS. Chat "RED"/"BLUE", tap likes, and send a test Rose
   from a second account/phone to watch the crown shove.

### Other connector setups

- **Socket.IO bridges** (e.g. a server forwarding
  [zerodytrash/TikTok-Live-Connector](https://github.com/zerodytrash/TikTok-Live-Connector)
  events via Socket.IO, like the TikTok-Chat-Reader example): click the orange
  **Socket.IO bridge** preset, or set
  `wsUrl: "ws://localhost:8080/socket.io/?EIO=4&transport=websocket"`, `wsMode: "socketio"`.
  The overlay speaks just enough Engine.IO/Socket.IO framing to receive `chat`, `like`,
  `gift`, `follow`, `share`, `member`, `social` (follow/share) and `subscribe` events.
- **Plain-JSON websocket bridges** (any server emitting JSON events, commonly
  `ws://localhost:8080`): paste its URL in the panel and Connect (`wsMode: "auto"`).
  The game reconnects automatically with backoff if the socket drops.
- The panel status pill shows `DEMO MODE`, `WS CONNECTING…`, `● LIVE SYNC`,
  `WS OFFLINE — RETRY`, or `DISCONNECTED`. When the first real viewer event arrives,
  demo bots fade away and are fully removed — fighters *and* their leaderboard gifts —
  over ~2 seconds (set `stopBotsWhenReal: false` to keep the bots). Toggling
  **🤖 Demo bots** off does the same cleanup immediately.

### Expected event shapes (parsed tolerantly)

Field names are matched flexibly — `username`/`uniqueId`/`nickname`, `giftName`,
`diamondCount` (also `diamonds`/`coinCount`/`coins`), `repeatCount`, `repeatEnd`, `giftId`,
`profilePicture`/`avatarUrl`, a nested `user`/`creator` object, etc. Typical payloads:

```jsonc
// chat        { "type": "chat",  "user": { "uniqueId": "mia", "nickname": "Mia", "profilePicture": "https://…" }, "comment": "BLUE" }
// like        { "type": "like",  "user": { "uniqueId": "leo" }, "likeCount": 12 }
// gift        { "type": "gift",  "user": { "uniqueId": "zara" }, "gift": { "name": "Rose", "diamondCount": 1, "repeatCount": 3, "repeatEnd": false } }
// follow      { "type": "follow","user": { "uniqueId": "kenji" } }
// share       { "type": "share", "user": { "uniqueId": "luna" } }
```

Gift power is driven by **`diamondCount × repeatCount` (total coin value)**, not the gift
name, so *any* gift from any region works — a Rose (1 coin) always triggers at least the
ROSE ATTACK. If a connector omits `diamondCount`, a small name-based fallback is used.

**Streakable/combo gifts are handled correctly:** while a streak is running
(`repeatEnd: false` — tiklive calls this `streaking: true`) each tap fires only the small
per-tap effect and counters accumulate;
when the streak ends (`repeatEnd: true`) the big tier effect for the *total* value fires
once, minus what the small effects already applied — no double-counting. Identical spam
(50 Roses/sec) is throttled for particles/sound while every push still counts, and the
same user gifting 3× within 10 seconds triggers **COMBO x3 🔥**.

### Gift tiers (by total coin value)

| Coins | Effect |
|-------|--------|
Tier names shown on stream are platform-aware (YouTube: Super Chat → Super Sticker → Super Thanks → Mega Super Chat → Legend Drop; TikTok: Rose Attack → … → NUKE). Effects by coin tier ($1 Super Chat ≈ 25 coins on YouTube):

| Coins | Effect |
|-------|--------|
| 1–9 | **SUPER CHAT** (small) — burst from the supporter, bolt on the enemy side, crown shove |
| 10–49 | **SUPER CHAT / SUPER STICKER** — lightning strikes, screen shake, enemies knocked back |
| 50–99 | **SUPER STICKER / SUPER THANKS** — rockets rain on the enemy pit |
| 100–499 | **SUPER THANKS / MEGA SUPER CHAT** — dragon breath blast, 0.5s slow-motion, steals enemy progress |
| 500–999 | **MEGA SUPER CHAT** — meteors + steals 15% of enemy progress |
| 1000+ 💥👑 | **LEGEND DROP** — full-screen explosion, confetti cannons, supporter crowned KING/QUEEN (giant avatar 15s, gold name in the sky 10s), massive shove |

Every gift also shows the centre thank-you banner (avatar + `@username` + gift + value),
makes the gifter's fighter do a power attack, and visibly shoves the crown. Gift power is
doubled for the team that's losing (**COMEBACK x2**) and during a **SHARE BOOST x2**.

### Free actions (for non-gifters)

- **Comment `RED` / `BLUE`** (also `!red` / `!blue`) → join/switch that team. Any other chat
  auto-assigns newcomers to the smaller team. Chatters appear as named chibi fighters
  (max 25 visible per team; extras merge into a `+N CROWD` counter).
- **Likes** — hearts fly on every like burst; every 100 likes = heart rain + a push.
  Likes alone can't win a round, but they always move things.
- **Follow** — fighter spawns instantly + "👋 NEW SOLDIER" popup.
- **Share** — that team gets **SHARE BOOST x2** push power for 10 seconds.

---

## 4. Layout (what viewers see)

- **Top:** RED vs BLUE wins score + big crown-progress bar + round timer (last 10s pulses red).
- **Under it, permanently:** "💬 Comment RED or BLUE to join! 💸 Send a Super Chat to attack! 👍 Like to push!" (TikTok mode shows the Rose version)
- **Centre:** the golden crown on its platform between the RED and BLUE pits, both teams'
  fighters pushing (with `@username` pills), gift effects, COMEBACK / COMBO / NUKE banners.
- **Right:** 👑 Top Gifters leaderboard (Top 3 this LIVE session — persists across rounds;
  ROUND MVP resets every round).
- **Bottom:** live events ticker ("@mia sent a Super Chat 💬 $5", "👋 @kenji became a member…").

## 5. Audio & TTS

All sound is synthesized live (pops per tier, thunder, explosions, countdown beeps, win
fanfare) — no audio files to host. Toggle with the 🔊 button or `M`; start muted with
`?muted=1`. Note browsers require a first click/keypress before audio contexts can start —
clicking anywhere in the source once (or the panel buttons) unlocks it.

TTS shout-outs are **off by default**; enable with the panel checkbox, key `T`, or `?tts=1`.
The voice is a **robot boy**: the game picks an English *male* voice from your system's
speech voices (e.g. Google UK English Male / Microsoft Guy / David where available) and
delivers "Thank you, Mia! For the Super Chat!" at reduced pitch with a little intro blip —
no extra downloads needed. (Exact timbre depends on the voices your OS/browser ships.)

## 6. Troubleshooting

- **Black/empty source in OBS:** check the URL/port, make sure the local server is running,
  and reload the source. Try opening the same URL in a normal browser tab first.
- **No sound:** click inside the browser source once (OBS: *Interact*), or press `M`.
  In OBS, also check the source isn't muted in the mixer.
- **Bots still showing during a real LIVE:** you may be on pure demo (`wsUrl` empty or
  `stopBotsWhenReal: false`). Check the panel's status pill reads `● LIVE WS`.
- **Panel covering gameplay:** press `H` or reload with `?clean=1`; reopen with the 🎮
  button (bottom-right) when controls are visible.
- **Performance:** the game is a single canvas with capped particles (≤850) — comfortably
  60fps on any modern streaming PC.
- **Phone blank/zoomed/panning:** use the GitHub Pages (HTTPS) URL on a current mobile
  browser; the page locks to the 9:16 stage with `dvh` units and `touch-action: manipulation`.
  If it still looks zoomed, you probably pinched — double-tap resets it. Keyboard shortcuts
  don't exist on phones: use the 🎮 panel buttons instead.
- **Real gifts not arriving on the Pages URL:** see the HTTPS note above — your connector
  needs a `wss://` address reachable from the internet/phone; demo mode needs nothing.

## 7. Files

```
crown-clash/
├── index.html            ← the whole game (CONFIG at the top of the <script>)
├── manifest.webmanifest  ← install-to-home-screen metadata
├── sw.js                 ← offline cache service worker
├── favicon.svg           ← crown icon (source for the PNG icons)
├── icon-192.png          ← phone/home-screen icons
├── icon-512.png
├── .nojekyll             ← serve files as-is on GitHub Pages
├── .github/workflows/pages.yml  ← auto-deploy to GitHub Pages on push
└── README.md             ← this file
```

Gameplay can also be driven from the console for tinkering/testing:
`CrownClash.handleGift({name:"Mia", giftName:"Super Chat 💬 $1.00", diamondCount:25, repeatCount:1, repeatEnd:true}, "simulate")`.
