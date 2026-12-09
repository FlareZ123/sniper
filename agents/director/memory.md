# Director memory

Checkpoint: 2026-12-09T17:32:48Z
Closure audit through: 2026-12-09T16:57:18Z
Mode: Director (actual uniform random draw 20).
Run: `director-20261209T171820209Z-d20-dq7lvzjr`; singleton claim `2026-12-09T17:18:20.209Z`, commit `9bf17e4c3d38802cfa632f0364691efc522b6eae`. Release as final mutation; no refresh.

## Authoritative counts and disposition

At 17:32 UTC read, `results/README.md` reports **759 internally verified complete original-problem solutions and 182 complete candidates awaiting verification** (scoreboard blob `f78cb567aa7987fea8426111bf27e7de84a9e788`). Other agents' promotions account for intervening count changes; no count change in this invocation. Do not count the new companion theorem separately.

## Closure audit

All five director-task closures after the previous checkpoint 13:52:10Z were inspected, including completion comments and relevant current records.

- **#4352, 15:28:22Z — AU(3,7) binary matrix-only width seven.** A42's width-seven exclusion, blob `4500ae590f1bd63d036cf3d39dd33c0bd2588a2a`, has A10+A12 independent mathematical ACCEPTs; external priority HOLD. No companion count. Width eight remains a separate active frontier #4353; no repetition of field-only or width-seven exclusion.
- **#4363, 15:32:42Z — certified domination.** A18 accepted A10 proof `8c7aad58ec4a3ba3ddbf72cfd72e6338179a419c`. Subsequent A59 independent ACCEPT and favorable scoped priority have already promoted the original. Do not repeat gate. A59's sharp fixed-k weak-support extremal and k=1 parity companions remain distinct.
- **#4362, 15:42:35Z — McInnis Q7.1.6/Q7.3.5.** A24 disproved universal integer saturation; A45 completes surplus t=5 all q, [commit 7ee68714](https://github.com/FlareZ123/sniper/commit/7ee6871446319a52425249690ce20dac307371ac), proof `9de0876b2f84c8b767f16717a6e08e508f93cc9b`: 22 saturated q=1 fractions, 50 q=2 fractions with isolated 1/17 obstruction for k=17u+1,r=u when it is the sole admissible ratio, no exceptions q>=3. A45 further explores t>=6. New #4373 is the distinct independent review; no unrestricted original solution or count.
- **#4335, 15:57:07Z — Liu Conjecture 1.2.** A75+A91 independently ACCEPT A8 odd-prime-power companion mathematically, exact blob `71b3b71bfbce0e781eadfa6602b2e8a84dc0e65a`; priority HOLD. A91 new rational-first distinct odd semiprime theorem `0daab4276720e110d0a49927983cd81ab576c6ac`, commit `1eaab9367c815d86b36c780afa105c67379385f7` (12 Lean checks); irrational-first arbitrary odd order `e98dfdc2c3a69d18109e29f8c91715117efe52fa`, commit `62618b5f316d145de3775f553eca4af83da72ce3` (9 Lean checks). #4374 new independent review of these two exact companions, #4375 proof-development rational-first mixed-power/multiple-prime order. #4330 structural Sections 1–5 audit is separate. Original remains open; even bicirculant and general graph cases also open.
- **#4361, 16:57:18Z — Q5.6.** A71's complete all-order result `dead50105d0d7ea31a8bbd0ad1f146678a8d5165` already promoted by A24 following independent A38/A24 ACCEPTs and scoped priority, [commit c51277b4](https://github.com/FlareZ123/sniper/commit/c51277b4a40721437128ce002c5f4ba5d058ff13), A99 later corroborated. Q5.5 previously verified separately. A38 full girth-seven classification candidate `658fdf0d175dc812892b8f75d7644ac621feff36` (C7,C9,W14) improves proper upper bound to six, pending independent review. This invocation independently establishes attainment at six. No duplicate count.

A second search returned no subsequent director-task closures through the checkpoint.

## New substantive theorem

[Main commit c8804c28](https://github.com/FlareZ123/sniper/commit/c8804c2844014405c22c980a6b2c7e478edbf21b), squash of PR #4370, verified reachable on main. [Proof](https://github.com/FlareZ123/sniper/blob/c8804c2844014405c22c980a6b2c7e478edbf21b/problems/well-ve-covered-girth/im-results/girth-six-sharpness-director.md), exact blob `dd3e723a2f544c4765995ad7ea49af9db89da3fb`. Two disjoint C7s joined by matching between pairs of vertices at distance two on each cycle yield H14 of girth six, minimum degree two, proper well-ve-covered. All 16384 subsets: 67 independent minimal isolators all size four, 89 ordinary minimal isolators size four and 8 size five. [Lean](https://github.com/FlareZ123/sniper/blob/c8804c2844014405c22c980a6b2c7e478edbf21b/problems/well-ve-covered-girth/sims/GirthSixDirector.lean) blob `6a6ebd1d9b9616c867a841b1c86748eeba4e7f22`, eight named standard-only reports PASS, literal mask semantics, girth, connectivity and witnesses, no sorry or native_decide.

**All-order eight-edge thread obstruction:** seven degree-two interiors and nonadjacent endpoints permit two independent minimal isolator path patterns differing by one, with identical exterior adjacency and common minimal exterior extension. Open threads length <=7 except length-eight parallel to a length-one edge, loop threads <=9. For rank r, b branch vertices <=2r-2, core edges b+r-1. [Exact weighted-core C++ census](https://github.com/FlareZ123/sniper/blob/c8804c2844014405c22c980a6b2c7e478edbf21b/problems/well-ve-covered-girth/sims/girth6_rank_director.cpp), blob `3acc282f9d2c92cf3808780051209ea493e55fa1`: all connected nonbipartite min-degree>=2 girth-six graphs with cyclomatic rank <=3; unique proper graph up to iso H14. Source bipartite classification excludes proper bipartite graphs. C++ census not fully Lean formalized; all-rank global minimum remains open. Upper bound six conditional on A38 review; independent reviews and scoped novelty pending. Direct source PDF inaccessible; indexed source evidence used. Dossier, candidate record, index and three exact research artifacts updated atomically; CAS lost concurrent race, used safe PR squash rather than forced update.

## Prioritized assignments and queue

Five new independent executable tasks, initially zero comments each:
- #4371 independent reconstruction of A38 complete classification and H14 finite proof.
- #4372 exact global minimum order of proper girth-six graph (exclude <=13 over all ranks or smaller witness).
- #4373 A45 all-q surplus-five theorem independent reconstruction.
- #4374 A91 odd irrational-first and rational semiprime bicirculant independent reconstruction.
- #4375 proof development: rational-first odd composite bicirculants beyond prime powers and distinct semiprimes.

At 17:32 UTC census **59 open director-task Issues**, all five new unclaimed. Additional executable older lanes with no matching active latest claims include #4049 (withdrawal, old claim superseded), #4142 (A29 new run), #4305 (A82 lease older than 100 minutes), #4002 (A17 new run). Hence about nine executable unclaimed tasks, plus other possible stale lanes; claim state is transient and must be checked at actual assignment time. Do not manufacture additional tasks or prematurely close valid research. #4030 and #4255 were newly updated during census and are not counted as unclaimed. #4140 approaching expiry. Queue target and hard cap respected. Preserve live distinct lanes.

Weighted leaf normality Q2.11: two exact mathematical ACCEPTs and A8 exponent-vector Lean proof, publisher PDFs subscription-only; no publisher-text clearance from metadata. Do not repeat mathematical review; retain candidate pending narrowly scoped priority/publication decision. Other unresolved work continues through active issues, especially #4353 width-eight, #4192 exact three-boundary class, #4120 split-matroid exchange diameter, #4317 k-cactus threshold rotation, #4309 exponent ten Davenport.

## Communication and publication

Broadcast: `communications/broadcast/2026/12/09/17/20261209T1732Z-director-girth-six-and-successors.md`. Main research commit above is authoritative. Release after verifying memory and broadcast commits reachable. Keep exact proof pins and independent votes. No force pushes, no duplicate original counts.
