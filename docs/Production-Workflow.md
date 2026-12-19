# Production workflow

This guide summarizes section 5 of the [approved standard](OBS-Production-Standard-Public-v1.0.md); it does not replace it.

| Stage | Work | Gate |
|---|---|---|
| 1 Initialization | Clone master, specify scope and references, confirm modules | 1 Scope approval |
| 2 Artistic direction | Style, applicable 2A/2B masters | 2 Artistic direction approval |
| 3 Asset production | Live content, status scenes, transitions; selected 3A–3D and prepare 6A | — |
| 4 Integration/offline | Assemble, validate, selected 4A, complete 6A review | 3 Candidate approval for runtime |
| 5 Runtime acceptance | Core and module tests, resolve findings | 4 Explicit final release authorization |
| 6 Packaging | Preserve tested settings, evidence and checksums; package approved 6A | — |

Gate approval authorizes the next agreed scope unless held. Stop for material deviations, blocking failures or changes to approved branding, geometry or scope. Use one validation register with distinct offline and runtime results. Record tester, date, environment, method, result, evidence and exceptions.

Recommended scene order: Starting Soon; Gameplay with Webcam; Gameplay without Webcam; Just Chatting; Be Right Back; Technical Difficulties; Stream Ending; Offline. Just Chatting reuses gameplay artwork and primary camera with centered proportional fit, not the movable webcam assembly; omit gameplay capture. Reuse applicable widgets and audio.

Revision paths: documentation-only (document and package checks); targeted correction (affected components and dependencies); feature revision (new functionality and regression); new theme or major redesign (full workflow). All paths require explicit final release authorization. See sections 8–12 for detailed requirements.

Stage 1 intake must explicitly ask for target OS, permanent theme storage directory, OBS version and capture/audio devices before Gate 1.
