# Unified validation register

Environment / candidate / tester: ___

Results: PASS / FAIL / N/A (rationale) / UNVERIFIED. Record evidence and provenance (owner-reported or observed).

| ID | Stage / component / method | Result | Evidence / tester / date | Exception / correction |
|---|---|---|---|---|
| O01 | Artwork / geometry / references | UNVERIFIED | | |
| O02 | Structure / dependencies / media / settings | UNVERIFIED | | |
| O03 | Transition technical checks | UNVERIFIED | | |
| O04 | Isolated installation / overwrite / missing assets | UNVERIFIED | | |
| O05 | Baseline comparison / privacy / checksums | UNVERIFIED | | |
| R01 | Runtime: Import the revised collection successfully. | UNVERIFIED | | |
| R02 | Runtime: Verify all eight recommended scenes and their order (or the approved alternative inventory). | UNVERIFIED | | |
| R03 | Runtime: Verify main webcam placement and proportional scaling. | UNVERIFIED | | |
| R04 | Runtime: Verify absence of gameplay capture and movable webcam assembly in Just Chatting. | UNVERIFIED | | |
| R05 | Runtime: Switch between Gameplay with Webcam and Just Chatting; verify camera continuity. | UNVERIFIED | | |
| R06 | Runtime: Verify live chat. | UNVERIFIED | | |
| R07 | Runtime: Verify banner and activity displays. | UNVERIFIED | | |
| R08 | Runtime: Test follower alerts. | UNVERIFIED | | |
| R09 | Runtime: Test subscriber alerts. | UNVERIFIED | | |
| R10 | Runtime: Test cheer alerts. | UNVERIFIED | | |
| R11 | Runtime: Test raid alerts. | UNVERIFIED | | |
| R12 | Runtime: Verify alert audio and absence of duplicate alerts. | UNVERIFIED | | |
| R13 | Runtime: Verify microphone and PC audio. | UNVERIFIED | | |
| R14 | Runtime: Verify scene transitions. | UNVERIFIED | | |
| R15 | Runtime: Verify regression of all original scenes. | UNVERIFIED | | |
| R16 | Runtime: Verify recording and streaming. | UNVERIFIED | | |
| R17 | Runtime: Restart OBS and verify configuration persistence. | UNVERIFIED | | |
| M2A-O | Module Branding development offline | UNVERIFIED | | |
| M2A-R | Module Branding development runtime | UNVERIFIED | | |
| M2B-O | Module Character and mascot development offline | UNVERIFIED | | |
| M2B-R | Module Character and mascot development runtime | UNVERIFIED | | |
| M3A-O | Module Ambient animation offline | UNVERIFIED | | |
| M3A-R | Module Ambient animation runtime | UNVERIFIED | | |
| M3B-O | Module Custom alerts and widgets offline | UNVERIFIED | | |
| M3B-R | Module Custom alerts and widgets runtime | UNVERIFIED | | |
| M3C-O | Module Audio identity offline | UNVERIFIED | | |
| M3C-R | Module Audio identity runtime | UNVERIFIED | | |
| M3D-O | Module Extended scene development offline | UNVERIFIED | | |
| M3D-R | Module Extended scene development runtime | UNVERIFIED | | |
| M4A-O | Module Automation and production controls offline | UNVERIFIED | | |
| M4A-R | Module Automation and production controls runtime | UNVERIFIED | | |
| M6A-O | Module Extended platform asset package offline | UNVERIFIED | | |
| M6A-R | Module Extended platform asset package runtime | UNVERIFIED | | |

Expand rows for individual checks and project limits. Record camera movement, filters, synchronization, profile, independence and performance.

## Module criteria (from standard)


Add the following checks to the unified validation register for selected modules and applicable reused functionality. Agree measurable project-specific limits (such as performance, audio levels and platform dimensions) before production. Offline checks belong before Gate 3; runtime checks belong before Gate 4. For non-runtime deliverables record runtime as not applicable with rationale, not PASS. Record individual results and evidence; a module is accepted only when its applicable checks pass or exceptions are explicitly approved. Blocking failures prevent release.

| ID | Offline / visual checks | Runtime / operational checks |
|---|---|---|
| M2A | Verify approved identity, spelling, original masters, rights, transparency, export quality and brand consistency | Inspect integrated branding at intended output size for legibility, clipping and distortion; N/A for unused exports |
| M2B | Compare poses, proportions, expressions, outfits and identity against approved references; verify rights and export integrity | Inspect integrated character artwork for placement, clipping and consistency; test tracking or animation only if included |
| M3A | Verify codec, dimensions, duration, frame rate, alpha where applicable, seamless loop, media paths and static fallback | Test loop boundaries, scene switching, restart, fallback and recording/streaming performance against approved budget |
| M3B | Verify widget bounds, event routing, placeholders, privacy, typography and overlap handling | Trigger each configured event (including tips where applicable); verify chat/activity updates, simultaneous alerts, clipping, audio, duplicate prevention and persistence |
| M3C | Verify rights, file formats, routing, level targets, loop points and mute controls | Listen to alerts, music and transitions; verify balance, no clipping or duplicate audio, mute behavior and recording/stream output |
| M3D | Verify approved inventory, geometry, source dependencies, audio routing and clean previews | Test each added scene, capture and audio, transitions, output format and regression of affected core scenes |
| M4A | Verify supported dependencies, script provenance, permissions, mappings, conflicts and manual fallback | Exercise each configured control, failure/recovery behavior, restart persistence and manual override; verify no unintended scene or output changes |
| M6A | Verify current target-platform dimensions, formats, size limits, safe areas, readability, rights and approved exports | OBS runtime N/A for standalone assets; inspect platform preview or test upload only when authorized and available; record unavailable platform verification honestly |
