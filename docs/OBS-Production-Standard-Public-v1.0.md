# OBS Project Production Standard
## GitHub public edition 1.0
Initial GitHub edition, based on the approved production requirements of December 14, 2026. Reference public starter template: OBS-Public-Template_v1.0.0 (included; owner-reported runtime acceptance complete on Linux, macOS and Windows).
Independent production guidance for streamers, designers and production teams. Not an official OBS Studio standard.

## 1. Scope and authority
This standard governs the creation, revision, validation and delivery of OBS scene collections. MUST denotes a required practice for projects adopting this standard; SHOULD denotes a recommended practice. Project-specific specifications are agreed before production. Preserve original master files and approved releases; create independent collections and asset paths for each theme. Significant changes require owner approval. Exceptions must identify their scope and rationale.

## 2. Project specification

At initial project intake, before asset production, ask the owner for the target operating system (Windows, macOS or Linux), permanent theme storage directory, OBS version and capture/audio device requirements. Record each target separately for multi-platform projects. Do not infer paths or device identifiers; verify on each target system.
Record the following before work begins: project owner and approval authority; target OS and OBS version; required plugins; canvas and output resolution; frame rate; native capture resolution; streaming platform; ordered scene inventory; source types; camera scaling and capture reuse; widget visibility and event routing; audio routing; installation root; branding path (existing, new, enhancement or skip) and art direction; transition requirements; delivery formats; selected production preset, explicit module selections, dependencies, deliverables and acceptance criteria. A scene collection alone does not establish the streaming profile. Keep account credentials, stream keys, private widget URLs and machine-specific identifiers out of public deliverables.

### Optional production modules and presets

Presets are starting points, not authorization. At Gate 1 the owner MUST confirm each module as selected or skipped, including any reuse of existing assets, dependencies, deliverables, target platforms and acceptance criteria. Unselected modules are not applicable; no additional mandatory approval gates are introduced. Changes after Gate 1 require scope approval and an impact assessment. Existing assets may replace new production when suitable and authorized. A skipped module does not waive core requirements or applicable checks on reused assets.

| Module | Essential | Enhanced | Full Production |
|---|---|---|---|
| 2A Branding development | Choice | Choice | Choice |
| 2B Character and mascot development | Off | Choice | Choice |
| 3A Ambient animation | Off | On | On |
| 3B Custom alerts and widgets | Off | On | On |
| 3C Audio identity | Off | Choice | On |
| 3D Extended scene development | Off | Choice | Choice |
| 4A Automation and production controls | Off | Choice | On |
| 6A Extended platform asset package | Off | Off | On |

On = suggested inclusion; Off = suggested exclusion; Choice = creator decides. All settings are customizable. All presets retain the approved core scene architecture (normally eight scenes), static artwork baseline, transitions, applicable existing widget integration, offline validation and runtime acceptance. Static artwork remains the fallback for animation. No preset automatically authorizes purchases, external account changes or publication.

| Module | Scope and deliverables | Execution and approval |
|---|---|---|
| 2A Branding development | Existing, new, enhanced or skipped branding; agreed masters, exports and usage references | Stage 2A; Gate 2 |
| 2B Character and mascot development | Existing or new character masters, reference sheets, poses, expressions and approved variants; independent of logo creation | Stage 2B; Gate 2 approves identity and references; production variants checked at Gate 3 |
| 3A Ambient animation | Approved motion scope, loops, alpha where needed, static fallback and source assets; agree performance budget | Stage 3; Gates 3 and 4 |
| 3B Custom alerts and widgets | Event mapping, graphics, chat/activity styling, dimensions, private configuration instructions and fallback | Stage 3; integrate at Stage 4; Gates 3 and 4 |
| 3C Audio identity | Licensed or original music, alert/transition sounds, routing, levels and mute controls as agreed | Stage 3; integrate at Stage 4; Gates 3 and 4 |
| 3D Extended scene development | Approved additional scene inventory, layouts, sources and previews for interviews, podcasts, vertical or other content | Specify at Gate 1; design at Gate 2; produce at Stage 3; Gates 3 and 4 |
| 4A Automation and production controls | Hotkeys, control profiles, macros or scripts, dependencies, manual fallback and recovery instructions | Stage 4; Gates 3 and 4 |
| 6A Extended platform asset package | Agreed banners, panels, avatars, thumbnails, emotes or badges with platform-specific exports and rights | Prepare during Stages 3–4; review at Gate 3 and approve before Gate 4; package at Stage 6 |

## 3. Reference and branding
Establish an approved master collection, reference artwork and functional layout. Retrieve actual references before creating assets. Preserve canonical logos, wordmarks and brand masters; composite approved artwork rather than regenerating it. Define a theme palette, typography, architecture or visual motifs, lighting, texture and transition direction. Where mascots are used, maintain recognizable identity and approve significant redesigns. Establish theme-local character masters, reference sheets and relevant poses before scene production. Avoid destructive cropping and upscaling. Confirm permission to distribute third-party artwork and fonts.

### Optional branding development (Stage 2A)
Offer the creator a choice before asset production: use existing branding, create new branding, enhance existing branding, or skip dedicated branding. Record the selected path during project initialization; do not require uploads or branding creation when skipped.

- **Existing:** accept uploaded logos, wordmarks, mascots, palettes, typography and guidelines as available. Inspect actual files, confirm usage rights and identify canonical masters. Preserve originals; do not regenerate or redesign without approval.
- **New:** agree the creator's identity, name, preferences and desired deliverables; develop concepts and obtain approval of selected artwork before integration.
- **Enhancement:** preserve existing identity and agree the specific additions or adaptations before creating them.
- **Skip:** proceed with approved theme styling without dedicated brand assets. Do not invent logos, mascots or wordmarks; mark branding-specific deliverables and checks not applicable.

For applicable paths, retain approved masters, transparent exports where appropriate, palette and typography references, provenance, usage rights and asset register entries. Deliver only agreed components; vector or layered originals SHOULD be retained where available, not fabricated from flattened files. Keep private or non-distributable brand assets out of public packages. Gate 2 covers both artistic direction and applicable branding approval; no additional mandatory gate is introduced. Resolve conflicts between existing branding and theme direction before Gate 2.

### Optional character and mascot development (Stage 2B)
Accept existing references or develop new character concepts only within the approved scope. Agree identity, style, poses, expressions, outfits and required views. Preserve original masters and recognizable identity; obtain approval for significant changes. Gate 2 approves the character master and reference sheet before dependent scene artwork is produced. Skipping this module does not prevent use of an existing approved mascot or require new character artwork. Record rights, provenance and applicable exports.

## 4. Functional geometry and scene architecture
Record each functional element's position, dimensions, alignment, crop, bounds and layer order in canvas pixels. Preserve approved geometry across related themes unless a change is authorized. Keep gameplay backgrounds clean and shared between camera and no-camera variants. Keep camera and transparent frame independent, locked within a movable parent assembly; omit that assembly from no-camera scenes and from Just Chatting when the primary camera occupies the main content opening. Define chat, alerts and activity widget dimensions and visibility. Test actual nested-scene rendering rather than assuming stored transforms guarantee correct behavior.

Recommended primary scenes, in order: 01 Starting Soon; 02 Gameplay with Webcam; 03 Gameplay without Webcam; 04 Just Chatting; 05 Be Right Back; 06 Technical Difficulties; 07 Stream Ending; 08 Offline.

Just Chatting SHOULD reuse the approved gameplay background, main content frame, chat, banner and activity assemblies where configured. Replace gameplay capture with the existing primary webcam capture source, not a second device capture or an enlarged small webcam assembly. Center and lock the camera within the main content opening using proportional fit; preserve aspect ratio and document any approved crop or alternative scaling. Omit gameplay capture and the movable webcam assembly. Reuse existing widget sources and private URL mappings; retain the approved general, cheer and raid alerts, microphone and PC audio where applicable. General alerts SHOULD exclude events handled by dedicated cheer and raid sources to prevent duplicate notifications. Document alert overlap risks and any approved visible-content exceptions for transparent widget canvases. Widget dimensions and positions remain project-specific. 

Recommended reusable source scenes: Webcam; Microphone; PC Gameplay; PC Audio; Capture Card; Capture Card Audio; Alerts; Chat; Background Music. Adapt names and count to the approved project specification. Configure unused sources intentionally; verify capture routing, audio duplication and scene-specific visibility.

## 5. Six-stage production workflow
1. Project initialization — clone the master, establish independent paths, retrieve references and agree specification. Gate 1: approve scope and specification.
2. Artistic direction — establish style guide, applicable character references and representative concepts.

   **Stage 2A — Branding development (optional):** execute the selected branding path in section 3, or record skipped. Execute optional Stage 2B character and mascot development where selected. Gate 2 follows Stage 2 and applicable Stage 2A/2B work: approve artistic direction, applicable branding and character references, authorizing asset production.

3. Asset production — produce three coordinated batches: live content (gameplay, webcam overlay and shared Just Chatting artwork); status scenes (Starting Soon, Be Right Back, Technical Difficulties, Stream Ending and Offline); transitions. Execute selected modules 3A–3D and prepare any 6A platform assets. Review each batch against approved references and retain clean composites.
4. OBS integration and offline validation — assemble scenes, configure shared sources, complete asset quality and technical checks, execute selected module 4A, complete 6A asset review where applicable, and prepare installation and candidate package. Gate 3: approve candidate for runtime testing.
5. Runtime acceptance — execute applicable core and module acceptance matrices on target system, resolve findings and record evidence. Gate 4: explicit final owner release authorization after acceptance.
6. Release packaging — promote tested candidate, preserve evidence, verify final configuration and checksums, deliver archive and approved 6A exports where selected. Do not create or materially change assets after Gate 4 without renewed approval and applicable validation.

Gate approval authorizes the next agreed scope unless the owner places work on hold. Routine tasks within that scope need no separate proceed instruction. Stop for material deviations, unresolved blocking failures or changes to approved branding, geometry or scope; obtain specific approval before proceeding. Individual asset approvals remain available where required by the project. Record gate decisions and evidence. For an existing approved baseline, reuse applicable approvals and execute only affected stages and gates; final release authorization remains mandatory.

## 6. Layered artwork and quality gate
Where practical retain separate environment, decorations, lighting, characters, typography and exact brand artwork, alongside final exports. Document any legacy flattened assets or unavailable layers; never describe reconstructed layers as originals. Before submission verify actual references, branding, palette, spelling, geometry, locked elements, dimensions, transparency and visual defects. Inspect a representative composite for each distinct layout. Retain a clean Just Chatting composite using approved shared artwork, without live camera footage, chat messages, activity values or alerts. Clearly label concepts and disclose changes, exceptions and limitations.

## 7. Transition production
Use unique approved artwork and a tested reusable framework where practical. Recommended three-step process: (1) design — concept and component artwork; (2) production — motion preview and technical render; (3) validation — alpha, composite and OBS integration checks. Use the main workflow gates rather than separate mandatory transition approvals. Agree duration, frame rate, switch point, motion direction, sound and branding before rendering. For a transparent sweep stinger, verify clear endpoints and complete coverage at the switch point; avoid unintended pauses. Validate decoded alpha, frame count, duration, resolution, codec and actual playback. Retain source artwork, scripts and test evidence. A suitable example is 2560 × 1440 at 60 fps, 120 frames over two seconds, switch at 1000 ms, silent VP9 WebM with alpha in lossless mode. This is an example, not a universal requirement; verify compatibility and performance on the target system.

## 8. Approvals and revision control
Distinguish concept, visual, asset, stage, theme and project-wide approvals. A simple approval applies only to the presented item unless explicitly extended. For revisions: retrieve approved baseline; identify correction scope; isolate affected components; create a separate revision; compare and validate; obtain approval; register and integrate. Preserve previous approved files and supported supersession relationships. Never invent historical approval evidence. Treat a new scene as a feature revision; a minor version increment is recommended when semantic versioning is used. Update the scene inventory, numbering, asset register, installation guidance and acceptance criteria together. Historical approvals remain tied to their original revisions.

Select a revision path: documentation-only — review changed documentation and package integrity; targeted correction — validate affected components and dependent functions; feature revision — validate new functionality and regression of existing scenes; new theme or major redesign — execute the full workflow. Record the impact assessment, reused evidence and applicable gates. Do not reuse acceptance evidence for changed functionality without renewed testing. All paths require explicit final release authorization.

Maintain an asset register with permanent ID, name, theme, revision, status, filename/path, dimensions, format, SHA-256, branding and geometry references, provenance, supersession, exception scope and validation notes. Maintain revision history and exception register. Use clear statuses: candidate, approved, superseded, rejected, historical evidence, or blocked.

## 9. Package structure and installation
Recommended root: Project/Shared Branding/ and Project/Themes/<Theme>/. Within each theme retain Backgrounds, Overlays, Webcam, Transitions, References, Production (Final Exports, Independent Components, Layer Documentation), Previews, Revisions, Validation and Documentation. Include collection template, installation instructions, asset register, revision history, exceptions and checksum manifest. Include selected module assets, dependency and configuration instructions, fallback procedures and approved platform exports as applicable; separate standalone platform assets from OBS runtime dependencies. Keep paths portable and independent. Shared assets within a theme SHOULD be referenced rather than duplicated. Provide placeholder widget mappings and keep populated URLs and generated private collections out of public packages. Distinguish current deployment instructions from historical evidence. If an installer is provided, test fresh installation, refusal to overwrite existing collections, and rejection of missing assets without partial output. Preserve original archives and verify archive integrity and deployment-relative checksums.

## 10. Offline technical validation
Check collection structure, unique source identifiers, reference resolution, scene order, source dependencies and absence of circular nesting. Verify media paths, dimensions, transforms, visibility, locking, camera assembly, browser placeholders, audio filters, capture configuration and transition settings. Compare against the approved master and project specification. Test installation in an isolated directory. Record pass, fail, not applicable or unverified with evidence. For Just Chatting, verify the shared primary camera reference, centered proportional bounds, locking, absence of gameplay capture and movable webcam assembly, and reuse of approved widgets and audio. Check the revised scene order and compare unaffected scenes, source definitions and media against the approved baseline. Offline validation does not prove OBS runtime compatibility. Use one validation register across sections 6, 7, 10, 11 and 12, with requirement ID, applicable stage, affected component, method, result, evidence, tester/date and exception or corrective action. Reference existing evidence instead of duplicating it; keep offline and runtime results distinct.

## 11. Live deployment acceptance
On the intended system, import the collection; configure canvas, output and FPS; verify all scenes; select capture and audio devices; test camera movement, microphone filters, capture synchronization and duplicate audio prevention; configure widgets privately; inspect clipping and alignment; test transitions; test recording and streaming performance; verify theme independence. Record tester, date, environment, results and evidence. Distinguish user-reported results from independently observed tests. Do not mark untested requirements as passed.

Use the following acceptance matrix for the eight-scene baseline or a gameplay-derived Just Chatting addition. For targeted revisions, select applicable rows through the impact assessment; retain regression checks for affected dependencies. The general deployment requirements above remain applicable and may be recorded under the corresponding rows:

1. Import the revised collection successfully.
2. Verify all eight recommended scenes and their order (or the approved alternative inventory).
3. Verify main webcam placement and proportional scaling.
4. Verify absence of gameplay capture and movable webcam assembly in Just Chatting.
5. Switch between Gameplay with Webcam and Just Chatting; verify camera continuity.
6. Verify live chat.
7. Verify banner and activity displays.
8. Test follower alerts.
9. Test subscriber alerts.
10. Test cheer alerts.
11. Test raid alerts.
12. Verify alert audio and absence of duplicate alerts.
13. Verify microphone and PC audio.
14. Verify scene transitions.
15. Verify regression of all original scenes.
16. Verify recording and streaming.
17. Restart OBS and verify configuration persistence.

Record camera movement, microphone filters, capture synchronization, profile settings, theme independence and performance under the relevant rows or add rows where needed. Adapt the checklist to the approved platform and configured features; record nonapplicable tests explicitly. Inspect visible widget content for clipping and simultaneous alert overlap; retain approved exceptions rather than assuming transparent browser bounds guarantee correct rendering.

### Module-specific validation matrix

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

## 12. Release and certification
Artistically complete: required artwork and applicable branding, character and platform assets approved; skipped modules recorded as not applicable. Offline production complete: assets, configuration, installer (if applicable), documentation and archive integrity validated. Deployment verified: live acceptance passed in the intended environment for the approved core and selected runtime modules. Confirm module scope, deliverables and acceptance evidence before release. Record unresolved findings and approved exceptions; do not silently waive requirements. Classify retrospective review outcomes as pass, documentation update, minor correction, major revision or blocked. Preserve existing approvals and correct only identified deficiencies. Release only the authorized revision and retain a recovery copy. Obtain explicit final owner approval after acceptance. When promoting a tested release candidate, preserve functional collection settings and media; limit changes to authorized release metadata, documentation and packaging. Compare the final configuration against the tested candidate, retain acceptance and approval evidence with its provenance, regenerate and verify the checksum manifest, and validate final archive integrity. Functional changes require renewed validation and appropriate acceptance before release.

## Appendix — Project adoption record
Project / owner: ____________________
Standard edition / project revision: ____________________
Target OS / OBS version / plugins: ____________________
Canvas / output / FPS / capture: ____________________
Approved scene inventory / layout reference: ____________________
Just Chatting camera / shared sources / widget and audio routing: ____________________
Branding path (existing / new / enhancement / skip): ____________________
Branding masters / usage rights / applicable approval reference: ____________________
Branding / style guide reference: ____________________
Transition specification / installation root: ____________________
Approved exceptions / approval authority: ____________________
Acceptance evidence / release date: ____________________
Production preset / customized selection: ____________________
Module selections (2A, 2B, 3A, 3B, 3C, 3D, 4A, 6A) / skipped rationale: ____________________
Module deliverables / dependencies / acceptance limits: ____________________
Module validation / rights / fallback references: ____________________
Revision path / impact assessment: ____________________
Gate approvals / validation register reference: ____________________

## GitHub public edition revision history
- 1.0 — Initial GitHub edition; retains the approved production requirements, eight-scene architecture, six stages, four gates, eight optional modules, three presets and 17 core acceptance tests. Full production-cycle evaluation of the modular workflow remains outstanding.

Independent public distribution edition. Personal branding, theme-specific palettes, exact geometry and device identifiers are excluded from the standard. Public-edition recommendations are configurable and are not claims of official OBS endorsement.
