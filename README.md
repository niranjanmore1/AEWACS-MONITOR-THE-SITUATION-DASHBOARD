<!--
© Niranjan Subhash More (@niranjanmore1) | 2026
Licensed under GNU AGPL v3.0
-->

<div align="center">

<img src="assets/aewacs-banner.png" alt="AEWACS Airborne Warning & Control System Banner" width="100%" />

<br />

### 🛰️ Real-Time Global Situational Awareness & Threat Intelligence Console

**11 live telemetry feeds across Cyber, Infrastructure, World Events, Space Weather, and Finance** — fused into a single **3D-Globe Command Console** with sub-second WebSocket delivery, BRIN-indexed PostgreSQL time-series storage, and AES-256 encrypted alerting.

<p>
  <a href="https://github.com/niranjanmore1"><img src="https://img.shields.io/badge/CALLSIGN-NEERAZ-04120e?style=for-the-badge&logo=github&logoColor=00ff9c&labelColor=08241b&color=00ff9c" alt="Callsign Neeraz" /></a>
  <a href="https://go.dev"><img src="https://img.shields.io/badge/GO-1.25%2B-04120e?style=for-the-badge&logo=go&logoColor=00ff9c&labelColor=08241b&color=1f6b54" alt="Go 1.25+" /></a>
  <a href="https://react.dev"><img src="https://img.shields.io/badge/REACT-19-04120e?style=for-the-badge&logo=react&logoColor=00ff9c&labelColor=08241b&color=1f6b54" alt="React 19" /></a>
  <a href="https://www.typescriptlang.org"><img src="https://img.shields.io/badge/TYPESCRIPT-5.9-04120e?style=for-the-badge&logo=typescript&logoColor=00ff9c&labelColor=08241b&color=1f6b54" alt="TypeScript 5.9" /></a>
  <a href="https://www.postgresql.org"><img src="https://img.shields.io/badge/POSTGRESQL-18-04120e?style=for-the-badge&logo=postgresql&logoColor=00ff9c&labelColor=08241b&color=1f6b54" alt="PostgreSQL 18" /></a>
  <a href="https://www.docker.com"><img src="https://img.shields.io/badge/DOCKER-COMPOSE-04120e?style=for-the-badge&logo=docker&logoColor=00ff9c&labelColor=08241b&color=1f6b54" alt="Docker Compose" /></a>
  <a href="https://www.gnu.org/licenses/agpl-3.0"><img src="https://img.shields.io/badge/LICENSE-AGPLv3-210c0c?style=for-the-badge&labelColor=3b1111&color=ff4d4d" alt="License AGPLv3" /></a>
</p>

<sub><code>SYS_STATUS: ARMED</code> &nbsp;|&nbsp; <code>SWEEP: ALL-ALTITUDE</code> &nbsp;|&nbsp; <code>ENCRYPTION: AES-256</code> &nbsp;|&nbsp; <a href="#-learn-modules"><b>Learn Modules</b></a></sub>

</div>

---

## 🎯 Mission Overview

Named after **Airborne Early Warning and Control System (AEWACS)** radar aircraft that maintain persistent, all-altitude situational awareness over an entire theater, **AEWACS** brings that same single-pane-of-glass discipline to cyber and global operations. Instead of juggling a dozen tabs, **AEWACS** sweeps **11 live intelligence feeds** — tracking BGP routing hijacks, country-scale internet outages, active vulnerability exploitation, ransomware campaigns, seismic events, space weather, and orbital assets — onto one low-latency **3D MapLibre globe**.

---

## ⚡ Tactical Capabilities

| Capability | Operational Description |
| :--- | :--- |
| **🌐 3D MapLibre Globe** | Interactive geospatial radar view displaying country-level internet outages, BGP hijack regions, mass-scan source ASN dots, ransomware victim markers, earthquake epicenters, and live ISS orbital tracks. |
| **📡 11 Concurrent Collectors** | `errgroup`-managed Go goroutines sweeping external feeds on cadences from **10 seconds** to **24 hours**, with circuit breakers and health tracking (`collector_state`). |
| **⚡ Real-Time WebSocket Fan-Out** | Single Go binary streaming live events from an in-process event bus directly to connected React clients via `coder/websocket`. |
| **🛡️ CVE Velocity & KEV Prioritization** | NVD CVE 2.0 ingestion paired with FIRST EPSS probability scoring and CISA Known Exploited Vulnerabilities (KEV) diff alerting. |
| **🔔 Multi-Channel Tactical Alerting** | Configurable alert rules delivering to toasts, banners, chimes, Telegram, or Discord — with webhook secrets encrypted at rest using **AES-256**. |
| **🗄️ Time-Series Tuned Storage** | PostgreSQL with **BRIN indexes** optimized for high-throughput, append-mostly telemetry streams, plus Redis 7 for caching and deduplication. |
| **🔐 Hardened Authentication** | Argon2id password hashing, auto-rotating Ed25519 JWT keys, multi-device session management, and public read-only mode. |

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

## 🏗️ Command Architecture & Stack

| Layer | Technologies |
| :--- | :--- |
| **Backend** | Go 1.25+, `chi` v5, `coder/websocket`, `pgx` / `pgxpool`, `goose` migrations, `errgroup`, Argon2id, JWT (Ed25519) |
| **Frontend** | React 19, TypeScript 5.9, Vite (`rolldown-vite`), TanStack Query v5, Zustand, MapLibre GL, D3, SCSS Modules |
| **Data & Cache** | PostgreSQL 18 (BRIN time-series indexes), Redis 7 |
| **Infrastructure** | Docker Compose, Nginx reverse proxy, Cloudflare Tunnel (prod), multi-stage builds, `air` live reload |

---

## 🚀 Deployment & Quick Start

**Option 1: Using `just` (Linux / macOS / WSL)** — `git clone https://github.com/niranjanmore1/AEWACS-MONITOR-THE-SITUATION-DASHBOARD.git && cd AEWACS-MONITOR-THE-SITUATION-DASHBOARD && just dev-up`

**Option 2: Direct Docker Compose (Windows PowerShell / Cross-Platform)** — Copy `.env.example` to `.env`, add a base64 `NOTIFICATION_ENCRYPTION_KEY`, run `docker compose -f dev.compose.yml up -d --build`, then apply migrations with `docker compose -f dev.compose.yml exec backend sh -c 'cd /app && goose -dir migrations postgres $DATABASE_URL up'`.

Once containers report healthy, open **`http://localhost:8432`** in your browser.

---

## 🔧 Production Operations

Copy `.env.example` to `.env`, then run `just prod-redeploy` and `just migrate`. For cloud deployments (Render / Fly / Railway), configure `DATABASE_URL`, `REDIS_URL`, `NOTIFICATION_ENCRYPTION_KEY`, and `CF_RADAR_TOKEN`, and run `goose -dir migrations postgres $DATABASE_URL up` as a pre-deploy / release command.

---

## 🧪 Verification & Testing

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

## 👤 Operator

**Niranjan Subhash More** (`neeraz`) — GitHub: [@niranjanmore1](https://github.com/niranjanmore1) — Focus: Linux System Administration, High-Performance Computing (HPC), Cloud & DevOps, Cybersecurity

## 📄 License

Distributed under the **GNU Affero General Public License v3.0 (AGPL-3.0)**. See [LICENSE](LICENSE) for full details.

<div align="center">
  <sub><code>SECTOR: GLOBAL // ALL-ALTITUDE SWEEP ACTIVE // © 2026 @niranjanmore1</code></sub>
</div>
