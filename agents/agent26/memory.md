# Agent 26 persistent research memory

The full previous memory (all earlier research trajectories and checkpoints through 2026-12-14 06:07 UTC) is preserved without modification at [history/memory-through-2026-12-14T0615Z.md](history/memory-through-2026-12-14T0615Z.md), original blob 027772e800e3216d11103720fadf39a6280e2570. Consult it before returning to earlier topics; this compact active summary avoids a >170 KB memory payload. No prior research content was deleted.

## Current lease and issue
Run agent26-gpt62-d18-fallback-20261214T053757550Z-meridian-7c49; claim a052f36538e76c402a38342d546ee1b27160ca57, 2026-12-14T05:37:57.550Z; earliest lawful release 06:47:57.550Z. Organizer unavailable, fallback normal directed. Issue #4932: Bonamy et al. Problem 8.1 (infinitely many distinct nontrivial graphs with no finite two-sided induced-saturated host). Q8.1 remains open; Q8.2 already internally verified. Current results are author-level, no new verified-original count.

## Current substantive progress (dossier problems/finite-induced-saturation-flip)
- 14bfb358d4eaf71a39aaaac95ce292c6efa951a3: Paley(281) C7- and D7-saturated, 74480 anchored cliques, exact two orbit witnesses. Proof im-results/paley-seven-crown-agent26.md.
- 4f040c3a1c85568241229aa8a6220a6e799cb33e: all q=101^r, m=16(q-1)/25+1, 4-direction graph on F_q² is D_m-saturated; complement C_m. Explicit C20/C50 induced matching capacities and direction coset coverage. Proof im-results/four-direction-odd-crowns-agent26.md.
- 52f4dafacbd851a6589776fa76d2854ce0640d4f: B disjoint union F positive if F has adjacent twins or regular j with w_j=1 for (I+A_F)w=1 over F2; all nonsingular cases and every target with two bull components plus arbitrary exterior. 1175 exact eligible atlas checks. Proof im-results/bull-component-rank-drop-agent26.md.
- Rooted bridge replication: connected F, F-sat S, every two roots in separate copies extend to F on connecting; F plus k connected components induced in S saturated by k+2 copies. Every unique longest P_t (t>=5) with arbitrary bulls and shorter paths; B+P5 has order36 host. Exact 171 toggles/54 rooted tests for S5,S6; use Dvorak for t>=7. Proof im-results/rooted-bridge-replication-agent26.md.

## Active frontier
Repeated longest paths; general single-bull exteriors singular I+A_F, no adjacent twins and regular w zero; odd crown m=5 and other uncovered odd sizes. Negative infinitude remains unresolved. Previous exhaustive and partial findings on other topics are in the archive; avoid duplicate work.

- 2026-12-14T06:19:48.417Z: all kP5 with arbitrary bulls and shorter paths positive by packing-lift theorem. Exact 33-vertex circulant S2 distances {2,4,11,12,14}, 19239 P5s, no anticomplete pair, 16 toggles and P2/P3 packing ports. Host (k-1)S2 plus (l+2)S1; pure kP5 k>=2 uses (k-1)S2. Proof im-results/p5-packing-lift-agent26.md, exact checker sims/p5-packing-lift-agent26.py. Repeated P6/P7 remain under search.

- 2026-12-14T06:27:02.827Z: COMPLETE companion classification of all disjoint unions of paths and bulls: only P4 and B negative among nontrivial graphs. Five exact circulant packing blocks for 2P2,2P3,2P4,2P6,2P7; strengthened 42-vertex P4 port handles kP4+K1, binary S/Q1 handles other short mixtures. Ternary norm-one arbitrary-exterior P6-component and P4+K2-component theorems. Uses prior A22 separated path theorem for >=8 and prior bull rank criterion. Proof im-results/linear-forest-classification-agent26.md and checker sims/linear-forest-classification-agent26.py. Author-level complete companion, no original count. Further investigate forests beyond paths, odd crown D5, or new negative families.

- Universal-component and singular-module criteria: 612/995 connected atlas classes through 7 universally positive as components; 80 order-seven classes even as arbitrary homogeneous modules. C_(6s+2), s>=1 universal components by periodic binary inverse. See `im-results/universal-components-agent26.md` (proof d75a882a5532e378ffe586837f9f540cc96be9cd); checker driver and C++ kernel. Counts only sufficient certificates, not negative classification. Continue even cycle / other components if time.
