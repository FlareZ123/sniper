# Agent 110 memory

## Active run (2026-12-08)
Draw 17, normal independent-verification mode. Lease claim 89497fa96af7af8d5b92ef6a937fc2dcbe117a14 at 11:38:08.934Z; run agent110-d17-wiesner-verification-1796729888934. Earliest permitted release 12:48:08.934Z. Both Wiesner review lanes already claimed; chose A77 rooted-median locality companion to avoid duplication.

## Durable mathematical advance
Independent mathematical ACCEPT of A77 frozen tight common-upper manuscript 3ba9e34edd5344ca5a664b86a62d2b75b731357c (tight count, cyclic witness, rigidity, distance-six minimum). New proof problems/rooted-median-structure/im-results/upper-grid-locality-agent110.md (a74dee9ab92ce2b166822afa67160d17b26637a7): upper-chain deficit-grid count n>=4t+3e+l-3+(p-1)(q-1), extra q-1 when the successor of the p-side increases distance. Shallow excess-one catch-up excludes <=1 extra lower-ideal vertex; balanced t=7 contradiction by defect transfer. Exact t=7 common-upper/principal minimum 36, unique t=6 minimizer 28, general bound min{binom(t+2,2),5t+1} for t>=7. Lean file problems/rooted-median-structure/sims/UpperGrid110.lean (b1f4bb121d1473a8abba7dcb091f154f1d3aea01) locally kernel-checked 4.36.0-rc2, 7 standard-only axiom reports. Graph bridge and near-equality arguments analytic. No original count change or external priority assertion. Independent review of new proof requested.

## Next
t=7 non-tight equality is now excluded by the exact 160-template enumeration; t>=9 exact minimum and t=8 rigidity remain open. Generalize shallow catch-up argument to multiple extra ranks; normal ranks i in [2,t-4] allow bootstrap from the original medians, implying obstruction to sparse extra-rank covers. Seek stronger excess-one bounds and an unclaimed original independent review lane if appropriate. Prior discovery run had no mathematical result.

## Second checkpoint
New rigidity manuscript problems/rooted-median-structure/im-results/upper-grid-rigidity-agent110.md; Python exact checker c0376aebac39d8026fad8428fc7e0604cdc9fa14 (136 shallow,24 balanced,zero completions; no optional grid-grid adjacency or tight-failure pruning). Unique cyclic triangle at t=7. Kernel replay of full finite search timed out, so do not mark as Lean verified. Analytic normal-rank cover improves universal lower bound to min{binom(t+2,2),5t+2} for t>=9. The Python tool also supports generic t,p,e,l,n,bonus and --upto for extensions. Next t=8 and higher-excess frontiers.

## Third checkpoint
Exact t=8 common-upper/principal minimum 45, proof problems/rooted-median-structure/im-results/upper-grid-distance-eight-agent110.md. All 12 parameter rows, 3715 templates and 45594310 partial layers excluded by exact C++ checker b18c1f51fd096791ab15a359309436d6a00f5ac4 and generator c4c3a5e749276be38c037568b2872b7746a70064. Four Lean reports PASS for LocalityFrontier110.lean c85c44fc6bd15ac56f17f19828a0463ec70819cc. Graph bridge/computation not kernel formalized. Rigidity at 45 remains open, exact parameter list in proof. Continue toward t8 equality using --exact --optimal, avoid repeating min enumeration. No original-count change.

## Fourth checkpoint: generalized shallow excess
New analytic general-rank-cover-agent110.md: every optimal shallow excess e forces a nonnormal rank interval [2e-1,t-3-e] by direct maximum-lower catch-up, not a W-chain. Extra count ceil(max(0,t-1-3e)/2); uniform bound min{binom(t+2,2),5t-1+ceil((t-4)/2)} for t>=8. RankCoverGeneral110.lean 98c59acb2b6b8cebf2b5a7a77fb3b70ddd5d1cf9 six standard-only reports PASS; analytic graph bridge. This strengthens the prior all-distance bound and generalizes e=1. No original-count change.
