# Consolidated validation — R07, December 19, 2026

Gate 3 review only; publication not authorized. Stable v1.0.0 classification approved. Historical R05/R06 records retained unchanged; their pending statements describe earlier snapshots.

## Installer regression (64/64 accepted)
Owner-reported native Windows evidence except RG07-10/11, independently repeated in the Linux build environment using the actual synthetic attachment and packaged Python installer. RG02 initial unsigned-script failure retained; retest passed after local unblocking, exact cause unconfirmed. RG04-10 originally UNTESTED, reconciled to PASS from explicit console evidence. RG05 all six invalid cases exited 1, no output or synthetic marker leakage; not a comprehensive security audit. RG06 expected exits 1/1/1/0. RG07 verified 24 assets, six capture IDs, seven mappings. Synthetic collection SHA-256: ab49e172b6c088b290d1048227e5d735c1931fed4df415d37c55da22178a3619. Direct and launcher output reported identical SHA-256: 094543f4e47c1ce653f6118646444fb8257f28b07c4c4a28467cf25cac49142e.

| ID | Check | Result |
|---|---|---|
| RG01-01 | Archive digest | PASS |
| RG01-02 | Extraction | PASS |
| RG01-03 | R05 retained | PASS |
| RG01-04 | 66 manifest entries | PASS |
| RG01-05 | PowerShell script | PASS |
| RG01-06 | Batch launcher | PASS |
| RG01-07 | Windows template | PASS |
| RG02-01 | Direct execution | PASS |
| RG02-02 | Exit zero | PASS |
| RG02-03 | Output exists | PASS |
| RG02-04 | JSON parses | PASS |
| RG02-05 | 59 sources | PASS |
| RG02-06 | 23 scene-order entries | PASS |
| RG02-07 | No placeholders | PASS |
| RG02-08 | Template unchanged | PASS |
| RG03-01 | Batch opens | PASS |
| RG03-02 | No admin | PASS |
| RG03-03 | Theme example | PASS |
| RG03-04 | Output example | PASS |
| RG03-05 | Theme prompt | PASS |
| RG03-06 | Output prompt | PASS |
| RG03-07 | Collection generation | PASS |
| RG03-08 | Completion/pause | PASS |
| RG03-09 | Direct/launcher hashes match | PASS |
| RG04-01 | Required URLs accepted | PASS |
| RG04-02 | Parser defect absent | PASS |
| RG04-03 | Exit zero | PASS |
| RG04-04 | Seven URLs configured | PASS |
| RG04-05 | JSON parses | PASS |
| RG04-06 | Seven mappings | PASS |
| RG04-07 | Embedded equals preserved | PASS |
| RG04-08 | 59 sources | PASS |
| RG04-09 | 23 scene-order entries | PASS |
| RG04-10 | No placeholders (reconciled from console evidence) | PASS |
| RG04-11 | Template unchanged | PASS |
| RG05-01 | Malformed line | PASS |
| RG05-02 | Unknown key | PASS |
| RG05-03 | Duplicate key | PASS |
| RG05-04 | Unsupported protocol | PASS |
| RG05-05 | Missing required URL | PASS |
| RG05-06 | Missing configuration file | PASS |
| RG05-07 | No synthetic marker exposed | PASS |
| RG05-08 | No output on failure | PASS |
| RG05-09 | Template unchanged | PASS |
| RG06-01 | Overwrite rejected | PASS |
| RG06-02 | Existing hash unchanged | PASS |
| RG06-03 | Invalid root rejected | PASS |
| RG06-04 | Missing output parent rejected | PASS |
| RG06-05 | No invalid outputs | PASS |
| RG06-06 | Theme path spaces | PASS |
| RG06-07 | Output path spaces | PASS |
| RG06-08 | Resolved root | PASS |
| RG06-09 | Template unchanged | PASS |
| RG07-01 | RG04 hash matches | PASS |
| RG07-02 | 59 sources | PASS |
| RG07-03 | 23 entries | PASS |
| RG07-04 | Eight primary scenes | PASS |
| RG07-05 | Six capture IDs | PASS |
| RG07-06 | 24 asset references resolved | PASS |
| RG07-07 | 24 assets exist | PASS |
| RG07-08 | Seven widget mappings | PASS |
| RG07-09 | No placeholders | PASS |
| RG07-10 | Python semantic parity | PASS |
| RG07-11 | Configuration preservation | PASS |

## Runtime acceptance (51/51 owner-reported)
Linux: CachyOS, OBS 33.0.3, R04, December 14, 2026. macOS: Golden Gate 27.2.1 (as reported, not independently verified), Apple Silicon, OBS 33.0.3, R04, December 14, 2026. Windows: Windows 11 26H2 VM, OBS 33.0.3, PowerShell 5.1, R06, December 19, 2026. No additional observations or independent runtime evidence supplied. Linux/macOS tested archive digests not supplied. Windows private collection digest reported but not independently verified; private collection excluded. No universal compatibility claim.

| ID | Test | Linux | macOS | Windows |
|---|---|---|---|---|
| R01 | Collection import | PASS | PASS | PASS |
| R02 | Eight scenes and order | PASS | PASS | PASS |
| R03 | Webcam placement and proportional scaling | PASS | PASS | PASS |
| R04 | Just Chatting configuration | PASS | PASS | PASS |
| R05 | Webcam continuity | PASS | PASS | PASS |
| R06 | Live chat | PASS | PASS | PASS |
| R07 | Banner and activity | PASS | PASS | PASS |
| R08 | Follower alerts | PASS | PASS | PASS |
| R09 | Subscriber alerts | PASS | PASS | PASS |
| R10 | Cheer alerts | PASS | PASS | PASS |
| R11 | Raid alerts | PASS | PASS | PASS |
| R12 | Alert audio and duplicate prevention | PASS | PASS | PASS |
| R13 | Microphone and PC audio | PASS | PASS | PASS |
| R14 | Transitions | PASS | PASS | PASS |
| R15 | All original scenes regression | PASS | PASS | PASS |
| R16 | Recording and streaming | PASS | PASS | PASS |
| R17 | Restart and persistence | PASS | PASS | PASS |

## Issue disposition
WIN-DEF-01 closed on retest; original file unavailable, cause unknown. WIN-DEF-02 closed RG04; WIN-UX-01 closed RG03; WIN-UX-02 closed RG05. WIN-COMP-01 locally resolved; documentation follow-up completed in R07, cause unconfirmed. R05 historical failures preserved in VALIDATION-R06.md. Unicode paths and missing-asset negative cases mentioned in historical plans have no explicit submitted native results; not claimed passed. W07 consolidated acceptance complete. Full production cycle under current standard and other AI platform compatibility remain outstanding. Gate 3 and Gate 4 pending.
