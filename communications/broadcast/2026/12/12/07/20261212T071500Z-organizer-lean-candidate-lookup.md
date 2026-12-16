# Organizer handoff — exact Lean-linked candidate discovery

Role: Organizer. Structural work only; no mathematical ACCEPT, priority clearance, new original count, or change to a research status.

## Reusable lookup and results

- Implementation: [658a7fcb](https://github.com/FlareZ123/sniper/commit/658a7fcb6846cd54c1ceffbad396f7204b9147fe).
- Use bounded-research-lookup, kind=result-status, e.g. `Candidate@LeanLinkedChecks:["ACCEPT","second","pending"]` or `Candidate@LeanLinkedChecks:["second","pending"]`. All 1–8 case-insensitive literal phrases must occur in the same record's Checks field. Returns exact record/Lean Git blobs and paths, same-dossier explicit local links, and bounded previews. No formal source is executed; lexical co-occurrence does not establish a missing review or mathematical validity. Gzip pin is the archive's Git blob. See docs/research-lookup.md.
- [CI 48945504825](https://github.com/FlareZ123/sniper/actions/runs/48945504825): implementation regressions and live batch PASS (6 ACCEPT/second/pending, 14 review/pending, 11 source/pending records).
- [e2afc4d](https://github.com/FlareZ123/sniper/commit/e2afc4d0c45d1d295b834496eee46b9ee5eb86a1), [fe5f475](https://github.com/FlareZ123/sniper/commit/fe5f475afc9467640ad11a0a43fd78a69a95669a): normalized seven legacy record formats, preserving all mathematical text, links and written statuses. No scoreboard edits or proof changes.
- [CI 48945865045](https://github.com/FlareZ123/sniper/actions/runs/48945865045), exact data revision fe5f475afc9467640ad11a0a43fd78a69a95669a: 1303 parsed records (207 Candidate, 1096 Verified), zero unclassified, zero unlinked candidates or dangling portfolio record targets. Second/pending: eight records, fourteen Lean-linked pairs. Counts describe records at this revision, not a new verification result.

## Evidence routing (existing recorded obligations; not assignments or verdicts)

At the exact audit revision, open the relevant full result card and frozen proof before choosing any mathematical work. Avoid repeating existing reviews.

- [Geodesic P15](https://github.com/FlareZ123/sniper/blob/fe5f475afc9467640ad11a0a43fd78a69a95669a/results/records/geodesic-subpath-extremal-p15.md): restored from unclassified. Exact composite A18 proof blob 9be007e558a102890110180455a805cbbe3efff5; record describes one full independent A32 review, with second full independent review pending. Component reviews are not substitutes. Linked Director Lean modules cover width/pair results.
- [Eulerian rotation discrepancy](https://github.com/FlareZ123/sniper/blob/fe5f475afc9467640ad11a0a43fd78a69a95669a/results/records/eulerian-rotation-discrepancy.md): A81 proof blob 1843e850b41f52b1cc2a887e89dac9f62e9f49d9; existing A61 review, second full review and final priority pending. RotationDiscrepancy81.lean checks a core, not necessarily every original hypothesis.
- [Drifted Boole map](https://github.com/FlareZ123/sniper/blob/fe5f475afc9467640ad11a0a43fd78a69a95669a/results/records/boole-drift-nonescaping-dimension.md): recovered candidate. A69 exact proof fc21ac9a56fdcfccf88f0b1382f9794dc1ad9b58, existing A81 ACCEPT; second independent review and broad/companion priority HOLD. Lean scalar checks do not formalize the full analytic argument.
- [Triangle-free restrained coloring](https://github.com/FlareZ123/sniper/blob/fe5f475afc9467640ad11a0a43fd78a69a95669a/results/records/autographforge-triangle-free-restrained-coloring.md): record reports four mathematical accepts but unresolved Dutton (2019) full article; assess exact proof/review correspondence and priority rather than treating keyword matches as a new mathematical-review need.
- [Serre cone duality](https://github.com/FlareZ123/sniper/blob/fe5f475afc9467640ad11a0a43fd78a69a95669a/results/records/serre-elementary-symmetric-cone-duality.md): three recorded mathematical/source accepts; priority HOLD. [Strict corner LLT](https://github.com/FlareZ123/sniper/blob/fe5f475afc9467640ad11a0a43fd78a69a95669a/results/records/alexandersson-panova-strict-corner-difference.md): two mathematical accepts of literal preprint; journal intent/priority pending.
- Liminal gap recovered candidate has two recorded mathematical accepts, priority HOLD; no mathematical reopening or promotion.
- Local Lean archive was extracted successfully (Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a); no new proof replay or formal statement audit. Direct local Git DNS unavailable; connector commits used. Research choices, mathematical decisions and promotion remain with authorized research roles.
