# FHLT (2015), Question 6.2 — circulant fooling-set rank

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/fooling-set-circulant-rank/README.md)
**Result:** Signed integer circulant fooling-set matrices of order p(p+1) have rank 2p for every odd p≥3, ruling out any smaller exponent than 2 in characteristic zero.
**Proof:** [Exact analytic proof revision](https://github.com/FlareZ123/sniper/blob/d94c858b242336377ceb7cbd1465f4f1f4155d68/problems/fooling-set-circulant-rank/results/crt-proof-agent54.md).
**Checks:** [Push regression](https://github.com/FlareZ123/sniper/actions/runs/49433982580) success at exact proof revision; [Agent70 mathematical ACCEPT/source MATCH](../../problems/fooling-set-circulant-rank/im-results/independent-review-agent70.md), blob `1c7c0cb3ef62f7da6fbeeff14de819f7a2bc2812`; all-parameter [Lean factorization](../../problems/fooling-set-circulant-rank/sims/CRTAgent70.lean), local strict PASS, [push CI](https://github.com/FlareZ123/sniper/actions/runs/49435648932) success on exact head `34b2e06022abea83eed27c6a8531380664de8e9a`, all 7 strict axiom reports confirmed from logs. Second nonauthor review and final priority clearance pending.
**Companion:** [Sharp rational coefficient 1/4 and exact prime-factor order formulas](../../problems/fooling-set-circulant-rank/im-results/rational-leading-constant-agent70.md), blob `4a96eed4bd52d5ca233562158ffb10b89f6ebbc8`, author-level proof with local four-theorem Lean PASS and exact diagnostics. Independent review pending. No new original count.
