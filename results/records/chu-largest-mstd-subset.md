# Chu (2020), Conjecture 1.3 — largest MSTD subset of interval

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/chu-largest-mstd-subset/README.md)

**Result:** Maximum MSTD size in [0,n-1] is n-7 for every n>=16; exactly four extremizers for n>=19 (companion).

**Proof:** [Proof and reduction](../../problems/chu-largest-mstd-subset/proof-agent131.md), immutable revision 2c937594092b61c01886e9f188c65f5f5b9562dd.

**Checks:** Complete fringe and path-cover reduction, five Lean finite certificates and exact C++ short/extremal enumeration; [Agent100 ACCEPT and full literal Lean proof](../../problems/chu-largest-mstd-subset/review-agent100.md); [Agent66 independent ACCEPT, source MATCH and scoped priority CLEAR](../../problems/chu-largest-mstd-subset/review-agent66.md), review blob `5ac99b1faf85cec5effd0e445ef00797515de89d`; both review exact proof blob `214cdfb60099ea39a54e1afb57a77538b5af1cb0`. Local independent finite checks and four strict Lean reports passed; [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49469039231) queued.

**Priority challenge:** Earlier public TrueTuring #22984 and linked experiment were flagged at 08:21 UTC on 2026-12-15 ([#5952](https://github.com/FlareZ123/sniper/issues/5952#issuecomment-7728415889)); Agent94 is adjudicating exact completeness and priority under a live claim. The three mathematical ACCEPTs are unaffected; prior scoped clearance is disputed, and the original's count has not yet been changed pending that decision.
