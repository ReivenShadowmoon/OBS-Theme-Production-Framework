# R06 validation — private review, not authorized for publication

Authorization: WIN-DEF-02, WIN-UX-01, WIN-UX-02 approved December 19, 2026. R05 retained unchanged.

## Owner-reported evidence
- R04 Linux and macOS: 17/17 runtime PASS each; see VALIDATION-R05.md for environment and limitations.
- R05 Windows 11 26h2 VM, OBS 33.0.3, Windows PowerShell 5.1.26100.9444: W01 environment accepted; W02 6/6, W03 9/9, W04 9/9 PASS. W04 requested example paths.
- W05-01–03 PASS (59 sources, 23 scene-order entries, eight primary scenes). W05-04 initially FAIL; original JSON deleted, diagnostic inconclusive. Retest 01 all six identifiers PASS, 59 sources, 23 entries; reported SHA-256 66D879DC394107563195A6225132145BF955CB285417A7565DBFE259B141650D. WIN-DEF-01 closed, cause not established.
- W05-05 PASS. W05-06 and W05-08 FAIL during private widget configuration; W05-07 blocked. Diagnostic 01 reproduced Split overload error (2 interpreted as invalid StringSplitOptions); alternative -split '=', 2 returned two parts; URI validation True. WIN-DEF-02 confirmed.

## R06 build and regression
Only Windows PowerShell script, documentation and manifests changed. Batch launcher unchanged. Safe diagnostic hints use fixed strings, numeric line numbers and recognized widget keys; raw exception text is not emitted. Static review and archive/manifest checks performed; no PowerShell executable available in build environment. Native R06 execution pending.

Retest package integrity, direct and batch execution, prompts, missing optional URL file, all seven required URLs including embedded equals signs, missing/invalid/duplicate keys, missing required URL, missing assets, spaces/Unicode paths, overwrite protection, JSON structure and Python semantic parity. Confirm diagnostic output never includes synthetic secret values. Then run all 17 native OBS tests. Gate 3 and Gate 4 pending.
