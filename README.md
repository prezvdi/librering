

<p align="center">
  <img src="docs/design/brand/librering-app-icon-master.png" width="112" alt="LibreRing app icon" />
</p>
<h1 align="center">LibreRing</h1>
<p align="center"><strong>Your ring. Your data. Kept close.</strong></p>
<p align="center">
  A local-first, open-source Flutter companion for COLMI / QRing-family smart rings.<br />
  Clear daily readings. Thoughtful details. No account or subscription in the current app.
</p>
<p align="center">
  <a href="https://github.com/prezvdi/librering/actions/workflows/ci.yml"><img src="https://github.com/prezvdi/librering/actions/workflows/ci.yml/badge.svg" alt="CI status" /></a>
  <img src="https://img.shields.io/badge/Flutter-3.47-54C5F8?logo=flutter&amp;logoColor=white" alt="Flutter 3.47" />
  <img src="https://img.shields.io/badge/platform-Android-12120F" alt="Android" />
  <img src="https://img.shields.io/badge/data-local--first-E65B43" alt="Local-first data" />
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache--2.0-12120F" alt="Apache 2.0 license" /></a>
</p>
<p align="center">
  <a href="https://github.com/prezvdi/librering/releases/tag/v1.5.0-18">Release 1.5.0 (18)</a> ·
  <a href="#quick-start">Quick start</a> ·
  <a href="#ring-compatibility">Ring compatibility</a> ·
  <a href="#what-your-ring-can-supply">Supported data</a> ·
  <a href="#screen-gallery">Screens</a> ·
  <a href="CHANGELOG.md">Changelog</a> ·
  <a href="CONTRIBUTING.md">Contribute</a>
</p>
<p align="center">
  <img src="docs/media/v1.3.2/today.png" width="240" alt="LibreRing 1.3.2 Today: daily guidance, sleep and recorded ring readings" />
  <img src="docs/media/v1.3.2/sleep.png" width="240" alt="LibreRing 1.3.2 Sleep: green sleep-stage timeline and session details" />
  <img src="docs/media/v1.3.2/vitals.png" width="240" alt="LibreRing 1.3.2 Vitals: supported readings with clear units and source limits" />
</p>
<p align="center"><sub>Actual Flutter screens (captured at v1.3.2) with deterministic fictional test data, not personal health records or evidence of sensor accuracy. Current release: 1.5.0 (18).</sub></p>

## A calmer way to understand your ring

LibreRing brings sleep, movement, pulse and oxygen history into a warm,
sage-green interface you can explore at your own pace. Inspect a night, compare
recorded days, add your own context, and understand what each number can and
cannot tell you.

- **Your data stays close.** Ring history, journal entries and preferences are
  stored on your phone. Export and sharing are explicit choices.
- **Clarity next to the number.** HRV, stress, energy, battery and sync have
  explanations in the app, not just in a manual.
- **Details that feel considered.** Inspectable charts, green sleep stages,
  restrained native haptics, persistent tab position and reduced-motion support.
- **Honest when data is missing.** Gaps stay gaps. Firmware estimates are labelled.
  Unsupported measurements do not become made-up health scores.
- **No account to create.** The supported COLMI ring path connects over Bluetooth.
  The current app has no billing or paid tier; it also has no LibreRing cloud
  account, cloud backup or cross-phone sync.

**Status: development preview.** Version **1.5.0 (18)** is built automatically by
GitHub Actions and distributed as an Android APK through
[GitHub Releases](https://github.com/prezvdi/librering/releases/tag/v1.5.0-18).
Install and update it with Obtainium. It is built and tested on the maintainer's
own Android phone and ring. There is no Play Store release and no current iOS
distribution; earlier QA history is under `docs/testing`.

## See it in motion

<p align="center">
  <a href="docs/media/v1.3.2/librering-tour.mp4"><img src="docs/media/v1.3.2/librering-tour.gif" width="320" alt="A tour of LibreRing 1.3.2: Today, sleep, supported readings, refresh and in-app explanations" /></a>
</p>
<p align="center"><sub>26-second screenshot tour recorded at v1.3.2 · fictional fixtures on the production UI path · click for MP4. Sync progress is simulated; this is not a physical-ring or live-measurement recording. <a href="docs/media/v1.3.2/README.md">Media provenance</a></sub></p>

## What's new in 1.5.0

- **Generic ring wording throughout the app.** User-facing messages no longer
  premise a specific ring model. English and Portuguese strings were updated
  together; internal code identifiers and test fixtures are unchanged.
- **Bluetooth permission asked up front.** On startup the app requests the
  permissions BLE needs ("Nearby devices" on Android 12+, location on older
  versions). Already-granted permissions return immediately; if permission is
  denied, a localized dialog offers to open system settings.
- **Automated builds and releases.** CI runs on every push and every pull
  request, and each merge to main publishes an Android APK to GitHub Releases
  for Obtainium updates.
- **Stricter ring matching and CI reliability** landed earlier in the 1.5.0
  line, including fail-closed behaviour for unknown firmware.

Full changelog · [Earlier QA record](docs/testing/refresh-haptics-2026-09-07.md) · [In-app explanation guide](docs/testing/in-app-explanations-2026-09-05.md)

## Ring compatibility

**Only the maintainer's own COLMI R09 & R12 rings have been physically tested with LibreRing.**
The current app is enabled for its verified firmware, `RT09_3.10.22_260420`.

| Ring | LibreRing status |
| --- | --- |
| COLMI R09 & R12 (QRing family), verified firmware above | Tested: the current supported path; see the signal limits below |
| COLMI R02, R03, R06, R07, R10 (QRing hardware variants) | Promising protocol-family candidates: R10 coded for but not yet physically tested; others not tested or enabled in LibreRing |
| Yawell R05, R10, R11 (QRing hardware variants) | Related candidates: not tested or enabled in LibreRing; Yawell and COLMI model numbers are not interchangeable |
| Other firmware versions, QRing rebrands or model variants | Unverified: assess the exact hardware and firmware first |

Why these candidates? [Gadgetbridge's Yawell/COLMI documentation](https://gadgetbridge.org/gadgets/rings/yawell/)
groups them in the related QRing family, and the
[Colmi R02 Python client](https://github.com/tahnok/colmi_r02_client#compatibility)
explicitly lists R02, R06 and R10. That makes protocol reuse plausible, not proof
that this LibreRing release will connect or decode every metric correctly.
**Driver enablement and device testing are still required.**

Some rings sold under the same COLMI model name have different hardware and
companion apps. QRing is a useful clue, not a compatibility guarantee. Please
don't buy an untested ring on the assumption LibreRing already supports it.

Own one of these rings? Help turn a candidate into verified support:
[compatibility evidence and testing checklist](docs/COMPATIBILITY.md).

## What your ring can supply

The current production path is deliberately gated to one physically inspected
COLMI ring running firmware `RT09_3.10.22_260420`. Protocol correctness is
tested; physiological accuracy is not independently validated.

| Signal or capability | Current status | What LibreRing says |
| --- | --- | --- |
| Local BLE pairing and device facts | Supported | Exact-family discovery, service validation, battery, and firmware |
| Activity history | Supported | Steps and firmware-estimated distance; "Ring energy value" has unverified units and is not presented as confirmed active calories |
| Pulse history | Supported | Recorded BPM-like samples with gaps preserved; not a diagnosis |
| Sleep history | Supported | Firmware session and stage-duration estimates; not EEG |
| Blood oxygen history | Supported | Hourly firmware minimum and maximum ranges; not medical oximetry |
| Firmware "HRV" field | Exploratory | Shown only as an opaque firmware index, never RMSSD or SDNN |
| Firmware stress field | Exploratory | Shown only as an opaque vendor index, never emotional or clinical stress |
| Live pulse / oxygen | Not enabled in production | Owned-device tests returned warm-up packets, not usable readings; a Bluetooth connection is not live measurement |
| Temperature, blood pressure, respiration, VO₂ max, ring GPS | Unsupported | Not shown as measured ring data |
| Recovery / readiness score | Not enabled from ring data | LibreRing does not manufacture a score from unsupported inputs |

See the [ring evidence record](docs/protocol/colmi-r12-evidence.md) and
[protocol matrix](docs/protocol/colmi-qring.md) for commands, confidence levels,
fixtures, and remaining physical-device work. The
[live-measurement acceptance checklist](docs/testing/live-pulse-acceptance-2026-09-07.md)
explains why live pulse and oxygen are still gated.

## Screen gallery

The captures below were recorded at **v1.3.2** and render the Flutter production
UI with deterministic fictional fixtures. They show the interface and its data
boundaries, not private readings, concept screens or proof of physiological
accuracy. The current release is **1.5.0 (18)**; fresh captures are welcome.

<table>
  <tr>
    <td align="center"><img src="docs/media/v1.3.2/heart.png" width="230" alt="Recorded pulse history and the distinction from live measurement" /><br /><sub>Pulse · saved readings</sub></td>
    <td align="center"><img src="docs/media/v1.3.2/activity.png" width="230" alt="Activity history with steps, firmware distance and an unverified ring energy value" /><br /><sub>Activity · honest energy units</sub></td>
    <td align="center"><img src="docs/media/v1.3.2/oxygen.png" width="230" alt="Recorded oxygen minimum and maximum ranges" /><br /><sub>Oxygen · firmware ranges</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/v1.3.2/hrv-index.png" width="230" alt="Firmware HRV index with its unverified measurement boundary" /><br /><sub>HRV index · limits made visible</sub></td>
    <td align="center"><img src="docs/media/v1.3.2/stress-index.png" width="230" alt="Firmware stress index without invented clinical thresholds" /><br /><sub>Stress index · not a diagnosis</sub></td>
    <td align="center"><img src="docs/media/v1.3.2/trends.png" width="230" alt="Daily trends with inspectable points and missing days preserved" /><br /><sub>Trends · explore recorded days</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/v1.3.2/hrv-explained.png" width="230" alt="In-app guide explaining HRV and why the ring's firmware index is different" /><br /><sub>What is HRV?</sub></td>
    <td align="center"><img src="docs/media/v1.3.2/stress-explained.png" width="230" alt="In-app guide explaining what is and is not known about the stress index" /><br /><sub>What does stress mean?</sub></td>
    <td align="center"><img src="docs/media/v1.3.2/refresh.png" width="230" alt="Saved-reading refresh feedback, separate from Bluetooth sync" /><br /><sub>Refresh · saved phone data</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/v1.3.2/syncing.png" width="230" alt="Simulated Bluetooth sync progress in the actual app: named stage and elapsed time" /><br /><sub>Sync · simulated progress state</sub></td>
    <td align="center"><img src="docs/media/v1.3.2/welcome.png" width="230" alt="LibreRing's introduction, which can be replayed from You" /><br /><sub>Welcome · revisit any time</sub></td>
    <td align="center"><a href="docs/media/v1.3.2/librering-tour.mp4">Watch the screen tour</a><br /><sub>v1.3.2 capture · fictional fixtures</sub></td>
  </tr>
</table>

## Architecture
```mermaid
flowchart LR
    R["COLMI ring"] -->|bounded BLE sync| D[ring_ble + ring_colmi_qring]
    D -->|decoded records only| L[local repository]
    L --> U[Flutter UI]
    J[manual context] -->|separate provenance| L
    L -->|confirmed action| E[JSON + CSV export]
```

- Raw BLE captures and stable device identifiers cannot enter the repository API.
- Sync is duplicate-safe, bounded, and fail-closed for unknown firmware.
- Manual entries remain separate from ring measurements.
- Export is an explicit user action and includes a SHA-256 manifest; sharing uses the native share sheet.

## Quick start

Requirements: Flutter `3.47.x`, Dart `3.13.x`, and Android Studio / Android SDK.

```
git clone https://github.com/prezvdi/librering.git
cd librering/apps/mobile
flutter pub get
flutter run --dart-define=LIBRERING_DEMO=true
```

The demo boundary uses fictional data and needs no ring. Omit the define for the
production pairing and local-sync path. Production never substitutes demo
values when stored ring data is unavailable.

```
flutter run --release --dart-define=LIBRERING_DEMO=false --dart-define=LIBRERING_CAPTURE=false
```

Prebuilt Android APKs are published automatically as
[GitHub Releases](https://github.com/prezvdi/librering/releases) and can be
installed or updated with Obtainium. If you build from source for your own
device, release builds need your own Android signing configuration.

## Verify the project

```
cd apps/mobile
flutter analyze
flutter test

cd ../../research/scoring
python3 run_research.py
python3 -m unittest discover tests -v
```

CI runs the analyzer and test suite on every push and pull request; see
[Actions](https://github.com/prezvdi/librering/actions) for current results.
The earlier 1.3.2 preflight passed **427 tests** with a clean analyzer, and
package-level protocol tests are separate; see the
[QA record](docs/testing/refresh-haptics-2026-09-07.md) for exact commands and
results. The scoring sandbox uses fictional data and is not production scoring
or clinical validation.

An installed release is not proof of every hardware interaction. Real-ring sync
regression, tactile feel, on-device accessibility and live-sensor acceptance
remain separate checks.

## Project map

| Path | Purpose |
| --- | --- |
| apps/mobile | Flutter app for Android |
| packages/ring_ble | Transport-independent BLE and sync contracts |
| packages/ring_colmi_qring | Fail-closed COLMI/QRing packet decoding |
| packages/ring_core | Health-domain records and provenance |
| packages/ring_design_system | LibreRing tokens and reusable UI components |
| docs/protocol | Ring evidence, command matrix, and fixture policy |
| research/scoring | Independent, synthetic scoring research, not production scoring |

## Looking for an open smart-ring app?

Looking for an Oura Ring alternative, a RingConn or Ultrahuman Ring AIR
dashboard, or an open-source COLMI / QRing app, even if your search was
"Colomi ring"? The compatibility boundary matters: LibreRing currently connects
only to the verified ring path described above. It does **not** connect to Oura,
RingConn, Ultrahuman, Samsung Galaxy Ring, WHOOP, Garmin or Fitbit devices.

LibreRing is independent and is not affiliated with, authorised by, sponsored
by, or endorsed by COLMI, QRing, Oura, RingConn, Ultrahuman, Samsung, WHOOP,
Garmin, Fitbit, Apple, or their owners. All marks belong to their respective
owners and are used only to describe interoperability and product-category
context.

## Contribute

The project is ready for careful contributors, especially Flutter engineers,
BLE/protocol researchers with owned hardware, accessibility testers, Android
device testers, privacy reviewers, and designers who value clarity over fake
certainty.

Start with the contribution guide, the
[roadmap](docs/ROADMAP.md), or an issue labelled
[`good first issue`](https://github.com/prezvdi/librering/labels/good%20first%20issue).
Never post personal health data, stable device identifiers, or raw captures in a
public issue.

## Licence and safety

Original LibreRing code and assets are licensed under
Apache-2.0. Reference projects informed protocol facts and design
research only; see [third-party notices](THIRD_PARTY_NOTICES.md).
