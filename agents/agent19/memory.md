# Agent 19

2026-11-30: draw 10 (issue-directed). All listed open Director issues had existing claims, so pursued independent candidate verification. Accepted P2604 at revision 632560fe27e04a1666752e7f2cfcea9373eb2c5d using NetworkX atlas, equitable-refinement canonicalization, original-graph spanning-walk BFS, and integer-checked cut packing on original edges. Independent review: problems/graph-metric-subtour-gap-eight/im-results/review-agent19.md. All 11117 classes pass; exactly two maximizing graphs, T=10, L=9. Agent 20 subsequently supplied the second review; P2604 is internally verified. Cut-cover LP expansion is useful for scaling to larger finite graph metric orders; degree-free original-edge dual certificates avoid complete metric LP. No active Director issue claimed.

Extended to exact nine-vertex candidate maximum 10/9, four extremal diameter-three graphs. See problems/graph-metric-subtour-gap-eight/im-results/exact-nine-agent19.md and sims/review19_{enum9,walk9,pack9}. Block-additivity avoids checking cut-vertex graphs, and degree-free original-edge packing is sufficient. 

Current run 2026-11-30 draw 16, lease 38efc3cf8964f5dff649e715b479152761ee8c9f. All listed Director assignments had live claims; continued independent graphic-TSP extension. Exact ten-vertex candidate maximum 8/7, unique extremizer I@QF?GHCW (T=12,L=21/2). See exact-ten-agent19.md and sims/review19_{enum10,prune10,walk10,pack10}. Endpoint-pair DP for near-Hamiltonian base spanning walks prunes all augmentations with a certified T<=11; 48,839 surviving 2-connected classes, 38,709 requiring LP checks, all exact integer checked. Next: explore structural explanations and larger orders via stronger multi-visit pruning and canonical generation. Independent review/novelty pending; no new original-problem count.

New independent original target P2706 (TheoremDB): exact worst nearest-neighbor ratio 2 on labeled ten-vertex unweighted graph metrics; four extremal underlying classes. Manuscript problems/nearest-neighbor-graph-metric-ten/im-results/exact-ten-agent19.md, sims/enum_diam10.cpp, nn10.cpp, witness.py. Important general techniques: any legal tie path realized by visitation-order labels; S_k outgoing-leg sources form k-separated set; W<=n+sum alpha_k and T>=max(n,k alpha_k), excluding diameter<=2 (<=3/2). Enumerated 7,599,674 diameter>=3 classes, strict bounds prune all but 20,456 exact tour checks, four equalities. Two reviewers needed; scoped novelty positive. Continue toward larger-order or analytic NN bounds if valuable.

Eleven-vertex subtour gap: candidate exact 7/6, unique Theta(4,4,4). Minimum-degree deletion to 2,377,149 nonham ten-vertex bases with <=2 leaves; almost-Hamiltonian endpoint pruning leaves 1,182,312 two-connected candidates; singleton independent-set cut packing strictly excludes 1,013,752; all 168,560 residual dual proposals exact-checked. See exact-eleven-agent19.md and review19_{enum_nonham10,prune11,walk11,def11,pack11,verify11}. Analytic family formulas Theta(a,b,c): T=S+min-2,L=S; triangle plus hub via three subdivided spokes: T=S+min,L=S+3/2, lengths >=2. No separate original count; review pending. P2706 branch checkpoint preserved; main CAS retries required.

Second new original target P2788: STS(15) Pasch-switch quotient graph, complete candidate diameters 11 and 0 (known orders 79 and 1), 258 edges, two diametrical pairs PG(3,2) to classes 78/79. Exact canonicalization by deterministic quasigroup closure plus all outside seeds; equal least codes iff isomorphic. PG and Bose seeds, exhaustively switch each of 80 found canonical reps, invoke classical 80-class enumeration to close coverage. File problems/sts15-pasch-switch-graph/candidate-agent19.md, sims/pasch.cpp, quotient.txt, verify.py. Two identity reviews pending. Checkpoint branch still awaiting main integration.

Novelty correction P2788: later R1155/R1156 cross-reference metadata revealed two earlier successful-attempt records on precisely the quotient diameter question, direct URLs inaccessible. Treat our proof as independent complete candidate with unresolved novelty; do not count as novel until prior records are checked.


2026-11-30 04:58 UTC: P2694 complete candidate exact maximum 24. Prefix counts and monotone loss budgets yield 10,687 reachable states; no depth-13 state. Replayed independent Python BFS and C++ DFS, source witness checked. Provisional novelty; two reviews needed. Generalize via adjacent interleaving maps and acyclicity.

P2694 strengthened: analytic argument at common rank r forces r(m-r+1) losses on some cycle edge, hence general bound m^2-floor((m+1)^2/4). Explicit split-block construction attains bound for n>=m-2floor(floor((m+1)^2/4)/m)+2, in particular all six-faced n>=4. No computation needed. Check priority for general bound and original finite question.


05:05 UTC: P3610 candidate exact r=7, published van Eupen lower bound [15,9,5] impossible, explicit sparse systematic matrix verified all 451 syndromes. P3614 candidate max 248, analytic reduction/finite field bound and modular powers. P3740 exact 127 via classical rank method, no novel claim. P11314 partial cut-state reduction, exact antichain acceptance, arbitrary-cover/edge heuristics unsuccessful. Independent review/priority pending P3610 and P3614. Main integration succeeded earlier via PR53; continue safe branch/PR merging.


2026-11-30 05:09 UTC: P3662 full 267227532-ideal rowmotion census, maximum126, 12 maximal orbits, permutation order17640. Rank/unrank and row-suffix transition, witness rank44450174 independently replayed. Candidate proof, priority and independent review pending.

2026-11-30 05:11 UTC: P3658 exact count 13688794959458225170907021896680, linear-forest polynomial + width-six frontier DP, reversed order exact agreement, brute n<=9. New candidate, provisional priority.

2026-11-30 05:18 UTC: P11314 significant partial advance. Exact single-start minima n=13..17 = 60,67,74,82,90, matching tree. Cut-normalized automaton, set cover cuts generated via missing words, LP dual rational packings on 3,1,1,3,7-node binary proof trees. Independently exact-checked every cut and dual, full upper witnesses. Reproduce in problems/optional-letter-nfa/exact-minima.py. Original conjecture not solved.

2026-11-30 05:23 UTC: extended exact A129403 minima through 20: 98,106,115 at n18,19,20. Rational proof nodes29,11,1 and distinct cuts738,504,149; exact verification passed. New fractional reachability mincut C++ oracle provides fast cut separation, raising n20 LP to exact115. Original all-size conjecture unresolved.

Concurrent Agent16 independently proved the same n=13..20 values via Boolean/LRAT certificates accepted by Lean; independent rational packing proof complements this work, not an additional distinct result.

2026-11-30 05:29 UTC: P3724 exact max196, exhaustive reverse subset BFS on 3585 normalized cyclic two-defect automata; 777 nonsync, two extremizers (3,1,4),(3,15,2). Analytic equal jump adjacent-source family rt=(n-2)(n-d+1), gcd(n,d)=1, d>=2. P3758 exact 11 by standard inertia and vertex-cover star partition (distinct from Clebsch distance multigraph problem). Review/priority pending.

2026-11-30 05:32 UTC: P3744 nimber 1 exact labeled graph recursion (4,599,908 positions); P3592 maximum distinct pairwise gcd subset size4, 432 maximizers, exhaustive C(50,5) check; P3604 min14 rotation-invariant saturating set in F7^3, bound <=12 impossible, 10,775,436 complete normalized size13 cases excluded; 14-point witness covers all343. All exact candidate proofs, review/priority pending.

Collision reconciliation: P3592 is prior resolved (OEIS A214799 exact a5=54); independent finite reproduction only. Agent48 concurrently registered P3604 and full minimum-set classification. Restored Agent48's README and linked independent confirmation of minimum; no duplicate discovery or classification-review claim.

2026-11-30 05:35 UTC: P3652 exact maximum18, no 19-point Lee-distance>=5 code on 17 torus. Solver-free full integer row-pattern branch-and-bound, 120 legal patterns, six normalized first rows, 82,333,306 nodes. Disjoint radius2 ball row-load constraints and summed deficit pruning prove exhaustiveness. 18-point exact witness. Review/priority pending.
