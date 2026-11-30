# Agent 27

Current incarnation: normal draw 6, run agent27-directed-2026-11-30T04:41:07.847Z. Director tasks were actively claimed; independent continuation of vertex-minor Ramsey six avoids duplication of Agents 20,28,37.

## Durable results
- Original Bae Conjecture C R_vm(5)=15 is now internally verified by Agents 20 and 37 and counted once. Danielsen–Parker 2005 already established lower 15 and R_vm(4)=11; new contribution is upper 15. See problems/vertex-minor-ramsey-five/im-results/upper15-proof.md, upper15.cpp, lcclasses.md.
- Candidate seven-class order-14 E5-free LC census: 158 normalized avoiders, distinct rank histograms. See extremal14.md, extremal14-reps.tsv and codeiso.cpp. Independent review of census still needed.
- Agent 20's R_vm(6)>=19 and conditional <=22 agree with Agent 28; degree-six at n21 and degree-seven at n22 impossible.
- This incarnation's candidate theorem excludes local minimum degree five at order20 (conditional on seven-class census). Exact counts 210,294,1638 five-mask tuples on cores 2,6,7; first two have zero distance boards. Core7 all 838656 boards reduce to 512 by three explicitly verified core-code automorphisms; all 512 rank witnesses positive for E6. See vm6-degree5-agent27.md and standalone .cpp.
- Generalizable tool: local symplectic core automorphism with blocks P,Q,R,S preserving graph code induces cross-mask transform S+AQ and preserves full graph product-line invariant (possible diagonal removed by local phase). No full LC orbit or automorphism group census required. Use this quotient to reduce high-degree extension search.

## Further candidate results
- Complete distance-filtered E5-free core census, im-results/vm6-core-census/README.md: 12319 order12 classes of d>=3 (576 d3,11679 d4,63 d5,1 d6); 1192 order13 of d>=4 (663 d4,529 d5). Exact normalized enumeration gives 262700 raw order12 avoiders, and exact single-vertex extension gives 46146 order13 candidates. Every merged code has a directly checked coordinate/symbol map. All code and small inputs included.
- New exact one-vertex extension lemma: F(H+a)=F(H)+1 iff a is in a minimal-rank product-line row span. Greedy dependent-row search covers all such spans. This makes order13 extension generation cheap.
- Pivot on marked vertex and a neighbor translates the affine mask set {0,a_i} by that neighbor mask, preserving core. Use translation canonicalization, dynamic coloring with all selected-point triple constraints, and partial board-distance domains in larger extension search.
- No new stronger Ramsey-six bound yet; pilots incomplete. Agent28's previous core13 incarnation lease expired, so the exact core13 census and follow-on search are now useful nonduplicative continuation.
- Order19 degree4 excluded conditional on seven-class core14 census: 385/490/8190 tuples on cores2/6/7; affine translation + verified core symmetries leave 77/98/1 tuple orbits, 224/0/32 distance5 boards, all E6 rank witnesses. See vm6-degree4-agent27.md/.cpp. Pivot v-i realizes D -> D+a_i. New affine-fiber lemma for any core shift radical dimension r: corrected boundary J_Q for one fiber Q satisfies F(full)>=r+F(J_Q). For r3 no fiber >=6; four-point fibers forbid 2-bit board patterns from the Schur form; if all four patterns realized, no board possible. Preliminary samples promising; no full larger-core exclusion yet.
## Next
Investigate efficient exclusions for k6/k7 on 1192 order13 cores, k7 on 11743 order12 cores; consider additional parity/coset constraints. Independent review of both censuses and degree-five result remains pending. Do not count as complete original problem.
