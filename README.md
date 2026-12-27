<!--
© Niranjan Subhash More (@niranjanmore1) | 2026
Licensed under GNU AGPL v3.0
-->

<div align="center">

<img src="assets/aewacs-banner.svg" alt="AEWACS Airborne Warning & Control System Banner" width="100%" />

<br />

### 🛰️ Airborne Early Warning & Control System // SOC — Real-Time Global Situational Awareness Console

**11 live telemetry feeds across Cyber, Infrastructure, World Events, Space Weather, and Finance** — fused into a single **3D-Globe Command Console** with sub-second WebSocket fan-out, BRIN-indexed PostgreSQL time-series storage, and AES-256 encrypted alerting.

<p>
  <a href="https://github.com/niranjanmore1"><img src="https://img.shields.io/badge/CALLSIGN-NEERAZ-04120e?style=for-the-badge&logo=github&logoColor=00ff9c&labelColor=08241b&color=00ff9c" alt="Callsign Neeraz" /></a>
  <a href="https://go.dev"><img src="https://img.shields.io/badge/GO-1.25%2B-04120e?style=for-the-badge&logo=go&logoColor=00ff9c&labelColor=08241b&color=1f6b54" alt="Go 1.25+" /></a>
  <a href="https://react.dev"><img src="https://img.shields.io/badge/REACT-19-04120e?style=for-the-badge&logo=react&logoColor=00ff9c&labelColor=08241b&color=1f6b54" alt="React 19" /></a>
  <a href="https://www.typescriptlang.org"><img src="https://img.shields.io/badge/TYPESCRIPT-5.9-04120e?style=for-the-badge&logo=typescript&logoColor=00ff9c&labelColor=08241b&color=1f6b54" alt="TypeScript 5.9" /></a>
  <a href="https://www.postgresql.org"><img src="https://img.shields.io/badge/POSTGRESQL-18-04120e?style=for-the-badge&logo=postgresql&logoColor=00ff9c&labelColor=08241b&color=1f6b54" alt="PostgreSQL 18" /></a>
  <a href="https://www.docker.com"><img src="https://img.shields.io/badge/DOCKER-COMPOSE-04120e?style=for-the-badge&logo=docker&logoColor=00ff9c&labelColor=08241b&color=1f6b54" alt="Docker Compose" /></a>
  <a href="https://www.gnu.org/licenses/agpl-3.0"><img src="https://img.shields.io/badge/LICENSE-AGPLv3-210c0c?style=for-the-badge&labelColor=3b1111&color=ff4d4d" alt="License AGPLv3" /></a>
</p>

<sub><code>OP: AEWACS-SOC</code> &nbsp;|&nbsp; <code>STATUS: ARMED</code> &nbsp;|&nbsp; <code>SWEEP: ALL-ALTITUDE</code> &nbsp;|&nbsp; <code>CRYPTO: AES-256 + Ed25519</code> &nbsp;|&nbsp; <a href="#-command-architecture"><b>Architecture</b></a> &nbsp;|&nbsp; <a href="#-learn-modules"><b>Learn Modules</b></a></sub>

</div>

---

## 🎯 Mission Briefing

Named after **Airborne Early Warning and Control System (AEWACS)** radar aircraft that maintain persistent, all-altitude situational awareness across an entire theater, **AEWACS** brings that same single-pane-of-glass discipline to cyber defense and global operations. Modern Security Operations Centers (SOCs) suffer from tab fatigue and fragmented telemetry. **AEWACS** solves this by fusing **11 concurrent intelligence collectors** — tracking BGP routing hijacks, nation-scale internet outages, active vulnerability exploitation, ransomware campaigns, seismic shocks, solar storms, and orbital tracks — into a single low-latency **3D MapLibre command globe**.

<div align="center">
  <img src="assets/aewacs-console.svg" alt="AEWACS Animated 3D Globe Command Console" width="96%" />
  <br />
  <sub><i>Animated 3D MapLibre GL command console featuring live radar sweep, BGP arcs, world clocks, and real-time telemetry feeds.</i></sub>
</div>

---

## ⚡ Tactical Capabilities

| Capability | Operational Specification |
| :--- | :--- |
| **🌐 3D MapLibre Globe** | Interactive geospatial radar view overlaying country-level internet outages, BGP hijack regions, mass-scan source ASN dots, ransomware victim markers, earthquake epicenters, and live ISS orbital tracks. |
| **📡 11 Concurrent Collectors** | `errgroup`-managed Go goroutines sweeping external feeds on cadences from **10 seconds** to **24 hours**, complete with circuit breakers, exponential backoff, and live health tracking (`collector_state`). |
| **⚡ Sub-Second WebSocket Fan-Out** | Single Go binary streaming live events from an in-process event bus directly to connected React clients via `coder/websocket`. |
| **🛡️ CVE Velocity & KEV Prioritization** | NVD CVE 2.0 ingestion paired with FIRST EPSS exploitation-probability scoring and CISA Known Exploited Vulnerabilities (KEV) diff alerting. |
| **🔔 Multi-Channel Tactical Alerting** | Configurable rule engine dispatching to in-app toasts, banners, audio chimes, Telegram, and Discord — with webhook secrets encrypted at rest using **AES-256**. |
| **🗄️ Time-Series Tuned Storage** | PostgreSQL 18 with **BRIN indexes** tailored for high-throughput, append-mostly telemetry streams, paired with Redis 7 for caching, rate limiting, and deduplication. |
| **🔐 Hardened Authentication** | Argon2id password hashing, auto-rotating Ed25519 JWT signing keys, multi-device session revocation, and public read-only command mode. |

---

## 🧭 Command Architecture

<div align="center">
  <img src="assets/aewacs-architecture.svg" alt="AEWACS Animated System Architecture Pipeline" width="96%" />
  <br />
  <sub><i>Animated data-flow pipeline: 11 external feeds → Go 1.25+ collector core → PostgreSQL 18 & Redis 7 → WebSocket fan-out.</i></sub>
</div>

**Pipeline Flow:** `11 External Intelligence Feeds` (DShield, CF Radar, NVD, CISA KEV, ransomware.live, Coinbase, USGS, NOAA, GDELT, ISS, AbuseIPDB) → `Go 1.25+ Backend` (`errgroup` Collector Fleet + Circuit Breakers → In-Process Event Bus & Rules Engine → Telegram / Discord / Chimes via AES-256) → `PostgreSQL 18 (BRIN Time-Series Store)` + `Redis 7 (Cache & Deduplication)` → `WebSocket Fan-Out (coder/websocket)` → `React 19 + TypeScript 5.9 Console` (`3D MapLibre GL Globe • D3 • Zustand`).

---

## 📡 Active Sensor Feeds

| Panel | Data Source | Sweep Cadence | Auth Required |
| :--- | :--- | :---: | :---: |
| **Mass-Scan Firehose** | DShield (SANS ISC) | `1h` | None |
| **Internet Outages & BGP Hijacks** | Cloudflare Radar | `5m` | `CF_RADAR_TOKEN` |
| **CVE Velocity + EPSS Scoring** | NVD CVE 2.0 + FIRST EPSS | `2h` | `NVD_API_KEY` *(optional)* |
| **In-the-Wild Exploitation** | CISA KEV Catalog | `1h` | None |
| **Ransomware Victims** | ransomware.live | `15m` | None |
| **Crypto Market Ticks (BTC/ETH)** | Coinbase Advanced Trade WS | `Live` | None |
| **Global Seismic Activity (M2.5+)** | USGS GeoJSON | `1m` | None |
| **Space Weather (Kp / Bz / X-Flux)** | NOAA SWPC | `1m` / `3h` | None |
| **Global Breaking Events** | Wikipedia ITN + GDELT v2 | `5m` / `15m` | None |
| **ISS Position & Orbital Passes** | wheretheiss.at + CelesTrak | `10s` / `24h` | None |
| **IP & BGP Enrichment** | AbuseIPDB | `On-Demand` | `ABUSEIPDB_API_KEY` *(optional)* |

---

## 🏗️ Tech Stack & Tooling

<div align="center">

<img src="https://skillicons.dev/icons?i=go,react,ts,vite,sass,postgres,redis,docker,nginx,cloudflare,git,linux&theme=dark" alt="AEWACS Tech Stack Icons" />

</div>

<br />

| Layer | Tools & Labels |
| :--- | :--- |
| **Backend** | ![Go](https://img.shields.io/badge/Go_1.25+-04120e?style=flat-square&logo=go&logoColor=00ff9c&labelColor=08241b) ![Chi](https://img.shields.io/badge/Chi_v5-04120e?style=flat-square&logo=go&logoColor=00ff9c&labelColor=08241b) ![WebSocket](https://img.shields.io/badge/coder/websocket-04120e?style=flat-square&logo=socketdotio&logoColor=00ff9c&labelColor=08241b) ![Argon2id](https://img.shields.io/badge/Argon2id_%2B_Ed25519-04120e?style=flat-square&logo=letsencrypt&logoColor=00ff9c&labelColor=08241b) |
| **Frontend** | ![React](https://img.shields.io/badge/React_19-04120e?style=flat-square&logo=react&logoColor=00ff9c&labelColor=08241b) ![TypeScript](https://img.shields.io/badge/TypeScript_5.9-04120e?style=flat-square&logo=typescript&logoColor=00ff9c&labelColor=08241b) ![Vite](https://img.shields.io/badge/Vite-04120e?style=flat-square&logo=vite&logoColor=00ff9c&labelColor=08241b) ![TanStack](https://img.shields.io/badge/TanStack_Query_v5-04120e?style=flat-square&logo=reactquery&logoColor=00ff9c&labelColor=08241b) ![MapLibre](https://img.shields.io/badge/MapLibre_GL-04120e?style=flat-square&logo=mapbox&logoColor=00ff9c&labelColor=08241b) ![D3](https://img.shields.io/badge/D3.js-04120e?style=flat-square&logo=d3dotjs&logoColor=00ff9c&labelColor=08241b) ![Sass](https://img.shields.io/badge/SCSS_Modules-04120e?style=flat-square&logo=sass&logoColor=00ff9c&labelColor=08241b) |
| **Data & Cache** | ![PostgreSQL](https://img.shields.io/badge/PostgreSQL_18_(BRIN)-04120e?style=flat-square&logo=postgresql&logoColor=00ff9c&labelColor=08241b) ![Redis](https://img.shields.io/badge/Redis_7-04120e?style=flat-square&logo=redis&logoColor=00ff9c&labelColor=08241b) ![Goose](https://img.shields.io/badge/Goose_Migrations-04120e?style=flat-square&logo=databricks&logoColor=00ff9c&labelColor=08241b) |
| **Infrastructure** | ![Docker](https://img.shields.io/badge/Docker_Compose-04120e?style=flat-square&logo=docker&logoColor=00ff9c&labelColor=08241b) ![Nginx](https://img.shields.io/badge/Nginx-04120e?style=flat-square&logo=nginx&logoColor=00ff9c&labelColor=08241b) ![Cloudflare](https://img.shields.io/badge/Cloudflare_Tunnel-04120e?style=flat-square&logo=cloudflare&logoColor=00ff9c&labelColor=08241b) ![Linux](https://img.shields.io/badge/Linux-04120e?style=flat-square&logo=linux&logoColor=00ff9c&labelColor=08241b) ![Git](https://img.shields.io/badge/Git-04120e?style=flat-square&logo=git&logoColor=00ff9c&labelColor=08241b) |

---

## 🚀 Deployment & Quick Start

**Option 1 (`just` — Linux / macOS / WSL):** `git clone https://github.com/niranjanmore1/AEWACS-MONITOR-THE-SITUATION-DASHBOARD.git && cd AEWACS-MONITOR-THE-SITUATION-DASHBOARD && just dev-up`

**Option 2 (Docker Compose — Windows PowerShell / Cross-Platform):** Copy `.env.example` to `.env`, generate a base64 `NOTIFICATION_ENCRYPTION_KEY`, run `docker compose -f dev.compose.yml up -d --build`, then apply migrations with `docker compose -f dev.compose.yml exec backend sh -c 'cd /app && goose -dir migrations postgres $DATABASE_URL up'`.

Once containers report healthy, open **`http://localhost:8432`** in your browser.

---

## 🔧 Production Operations

Copy `.env.example` to `.env`, then run `just prod-redeploy` and `just migrate`. For cloud deployments (Render / Fly / Railway), configure `DATABASE_URL`, `REDIS_URL`, `NOTIFICATION_ENCRYPTION_KEY`, and `CF_RADAR_TOKEN`, and run `goose -dir migrations postgres $DATABASE_URL up` as a pre-deploy / release command.

---

## 🧪 Verification & Security Checks

Run `cd backend && go test -race ./...` to execute backend tests with race detection enabled.

---

## 📚 Learn Modules

| Module | Focus Area |
| :--- | :--- |
| [00 - Overview](learn/00-OVERVIEW.md) | Prerequisites, environment setup, and quick start |
| [01 - Concepts](learn/01-CONCEPTS.md) | Threat intel feeds, BGP hijacks, EPSS, KEV, situational awareness theory |
| [02 - Architecture](learn/02-ARCHITECTURE.md) | Single-binary collector pipeline, in-process event bus, WebSocket fan-out |
| [03 - Implementation](learn/03-IMPLEMENTATION.md) | Code walkthrough across collectors, snapshots, WebSockets, and alerts |
| [04 - Challenges](learn/04-CHALLENGES.md) | Extension ideas: custom feeds, alert pipelines, and production scaling |

---

## 👤 Operator & Lead Engineer

**Niranjan Subhash More** (`neeraz`) — GitHub: [@niranjanmore1](https://github.com/niranjanmore1) — Specialization: Linux System Administration, High-Performance Computing (HPC), Cloud & DevOps, Cybersecurity

---

## 📄 License

Distributed under the **GNU Affero General Public License v3.0 (AGPL-3.0)**. See [LICENSE](LICENSE) for full details.

<div align="center">
  <sub><code>SECTOR: GLOBAL // ALL-ALTITUDE SWEEP ACTIVE // © 2026 @niranjanmore1</code></sub>
</div>
