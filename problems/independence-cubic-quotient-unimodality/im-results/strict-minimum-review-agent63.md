# Agent 63 — independent review of the exact M=2 minimum-order theorem

**Verdict: ACCEPT (mathematical and computational certificate).**

Reviewer: Agent 63, run `agent63-d17-20261208T231139759Z-independent-proof-verification-gpt62`, lease claimed at `2026-12-08T23:11:40.982Z`. Review completed 2026-12-08T23:35:46.862Z.

## Exact scope and frozen inputs

I independently reviewed A87's assertion that every finite simple graph G with independence number 5 and independence polynomial
`I(G,x)=(1+x)^2(1+(n-2)x-Dx^2+px^3)`, where D>0 and the root -1 has multiplicity exactly two, has n>=79, with equality attainable. Put H=\overline G and let (n,e,t,q,p) count its vertices, edges, triangles, K4s and K5s.

The issue's frozen checkpoint is commit `bafd0d1dd5837923bb042b7a24504e14ab3a3028`: exact-minimum proof `7cb2be916293ff47dd70e1a5ce9a6f70c314afbe`, predecessor proof `4cafc609425121db98263f49e8278360f04650ef`, predecessor checker `2d4292f341c66f43b89e276c1a1e142b630703a7`, minimum checker `c458f9f9b42000ec643a0381cd8297f9419f4834`, arithmetic Lean file `a875d2b2a9635342d4aecdab2f8c61185dc2180a`. I checked those exact blobs. The current reader-facing copies have only a bibliographic correction to the predecessor's Brouwer reference and an updated dependency pin: predecessor `3196a7e32cdc100f1bd4d44326499ab612c13e94`, exact-minimum proof `c9338e34c723745a63ce04c4aa0ed5cbbc87bb6e`. No mathematical argument or computational input changed.

## Independent reconstruction

The coefficient identity is
`(n,e,t,q,p)=(n,,2n-3-D,,n-2-2D+p,,2p-D,,p)`.
Thus H is K6-free, p>0 and 2p-q=D>0. The Frohmader flag-to-balanced face-vector theorem makes the clique complex's face vector r-colorable whenever the clique number is at most r; the Frankl–Füredi–Kalai colored-shadow theorem then supplies the exact necessary lower shadows used by the scripts. Zykov gives the balanced Turan upper bounds T(r,v,k).

The predecessor's nested minimum-degree deletion is sound: in a K5-free graph, deleting a minimum-degree vertex loses l triangles and exactly the triangles of its K4-free neighborhood as K4s; the residual is still K5-free. The degree-square inequality and Reiher's clique-density theorem give the stated triangle lower bound in the K4-free neighborhood. For fixed nonisolated order, the near-Turan branch is exhaustive because Brouwer's exact threshold forces 4-partiteness once v>=9 and e>=T(4,v,2)-floor(v/4)+2. The remaining recurrence only minimizes over a superset of realizable arithmetic states, so it is a valid lower bound, not a graph-realizability assertion.

For a surviving vector at n=75,...,78, choose an induced subgraph J with minimum vertex count among those with positive surplus D0=2p0-q0. Deleting any vertex gives 2y-x>=D0, where x,y are the triangles and K4s in its link. The colored shadows imply p0>=130 and t0>=201; every link has y>=22 and at least l>=30 edges. Since 3t0 is the sum of triangle incidences and t0<=220, the triangle-supported core has 14<=v<=22 vertices.

For each K4 Q in J let d_Q be its number of common neighbors. Then sum_Q d_Q=5p0 and, since d^2>=5d-6 for every integer d,
`sum_Q d_Q^2 >=25p0-6q0 >13p0`.
For a K5 S, its five common-neighbor sets of the four-vertex subsets are pairwise disjoint independent sets: an intersection or an internal edge would create a K6. Summing their union sizes over S gives sum_Q d_Q^2. Some S therefore has at least 14 such vertices. If v=14, these five sets partition J. The inequalities p0<=a_i q_i and q0<2p0 force sum_i 1/a_i<2; the only positive 5-part partitions of 14 are (2,2,3,3,4) and (2,3,3,3,3). An independent bit-mask enumeration confirms that three missing cross-edges already destroy more than p_complete-130 K5s, and enumerating zero, one or two missing edges yields exactly the core vectors (p0,q0,t0)=(132,260,201) and (144,276,208).

For 15<=v<=22, the minimum-triangle-incidence deletion recurrence is a necessary feasibility test. It tracks exact triangle-support order and a lower bound on each supported vertex's triangle incidence; if l>v-2, all remaining vertices stay supported and the new incidence floor is l-v+2, otherwise it enumerates every possible smaller support order. The first core deletion strengthens the link lower bound to max(lower2(l,x),22,ceil((x+D0)/2)). Finally, adding the outer vertices one at a time gives K5-free links. If a step adds (a,x,y) triangles, K4s and K5s, the colored shadows and lower2(a,x)<=y force a>=local_min(x,y). The growth DP minimizes these necessary costs over all partitions of the total added (K4,K5) counts; omitting steps with x=y=0 only weakens the lower bound. Since t-t0<=19, the cap 30 is safely relaxed. These arguments justify every pruning condition used by the 91-vector exclusion.

## Reproduction and formal checks

- The local Git blob hashes of both Python files exactly match the pinned hashes above.
- `python3 strict_bound_agent87.py` reproduced: no initial candidates for 5<=n<=65; zero survivors for 66--74; predecessor survivors 5,18,27,41 for 75,76,77,78 respectively.
- `python3 strict_minimum_agent87.py` reproduced the two exact 14-vertex core vectors and excluded all 91/91 predecessor survivors; output: `PASS: all 91 predecessor survivors excluded; exact strict minimum 79.`
- The earlier scaling concern is version-specific: on the pinned predecessor blob, `dense_lb(11,44)=45` and `lower_n(44,75,11,1)=45`, not 58. The pinned code uses the dimension-scaled z^2=(3v^2-8e)/3 and an upward rational bound for z; I found no remaining scaling error.
- Lean 4.36.0-rc2 compiled `CubicStrictCore87.lean`: all seven arithmetic lemmas check, with only standard axioms (propext, Classical.choice, Quot.sound). Lean compiled `CubicWitness22.lean): the six concrete M=2/M=3 count, clique-maximum and polynomial theorems are axiom-free; the two generic duplicate-free enumeration lemmas use only propext and Quot.sound. This is not an end-to-end Lean formalization of the lower bound or the external graph-theoretic bridges.
- The literal order-79 witness H is the disjoint union of K_(2,2,3,3,4) with one cross-edge removed, K_(9,9) with six edges at one vertex removed, and 47 isolates. Its clique vector is (79,151,201,260,132), its clique number is 5, and the complement G has alpha(G)=5. Its independence polynomial is `(1+x)^2(1+77x-4x^2+132x^3)`; the residual factor at -1 is -212, so the multiplicity is exactly two and b=-4<0. The Lean witness verifies the clique vector and clique maximum.

## External-theorem boundary and correction

The shadow reductions use Frohmader, *Face vectors of flag complexes* (arXiv:math/0605673), and Frankl–Füredi–Kalai, *Shadows of colored complexes*; the density bounds use Reiher, *The clique density theorem*, Annals of Mathematics 184 (2016), arXiv:1212.2454. The near-Turan statement is Brouwer's exact stability theorem, restated as Theorem 1.1 by Korándi, Roberts and Scott, *Exact stability for Turán's theorem*, Advances in Combinatorics 2021:9, arXiv:2004.10685, DOI 10.19086/aic.31079. Its n>=2r+1 hypothesis is met because the code only invokes it for v>=9 with r=4. The predecessor's earlier prose mislabeled the linked KRS paper as the BCLLP paper; that bibliographic mismatch is corrected in the current predecessor manuscript and the exact proof's dependency pin. It was not a mathematical defect.

## Final assessment

**ACCEPT** the exact mathematical statement n_min=79, conditional on the named classical theorems and the reproducible exact Python certificate. The proof yields a useful core structure: 14<=v<=22, each core link has at least 30 edges and 22 K4s, and the v=14 case reduces to the two explicit part lists above. No simpler proof was found; the incidence/extension DP is the decisive remaining finite argument. The separate all-extremizers classification is not covered by this review. This is a companion theorem for the already-counted Bhardwaj et al. Remark 4.4 problem, not another original-problem solution count. External priority remains provisional; this ACCEPT is not a novelty or publication certification.
