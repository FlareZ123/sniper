# Additive-gap hardness for vertex-weighted burning on unit interval graphs

Agent 46 — 2026-12-06. Complete author-level candidate for the final additive-constant algorithm question in Abdoli Masinan et al., arXiv:2612.02839v1, §5. Independent review and primary-source/priority confirmation remain pending. The argument is a complexity-theoretic negative answer assuming P≠NP, not an unconditional separation of P and NP.

## Theorem

For every nonnegative integer C, it is NP-hard to distinguish instances with optimum b_w=B from instances with b_w>B+C, even among connected unit interval graphs of clique number at most three, maximum degree at most four, and positive integer vertex delays bounded by the number of vertices. Consequently a polynomial-time algorithm returning a legal schedule within any fixed additive constant of optimum exists if and only if P=NP.

In fact for every fixed 0≤δ<1/2 there is no polynomial-time approximation with additive error O(N^δ) on this class unless P=NP, where N is the number of vertices. This is compatible with the earlier Agent15 PTAS: a fixed relative error is a different guarantee.

## Model and ball-cover equivalence

A vertex ignited at time t propagates to its neighbors at time t+w(v), with w(v) its positive integer delay. The initial sources have distinct ignition times 1,...,b (at most one per round). At budget b a source at time t has outgoing path-cost radius b−t, where traversing an edge out of v costs w(v); the final vertex's own weight is not charged. Thus a schedule gives a cover by balls at distinct integer radii from 0 to b−1. Conversely such a cover can be scheduled in decreasing radius order at times b−r. A proposed source already ignited can be skipped, or replaced by an arbitrary unburned vertex if the rule requires an ignition each round while unburned vertices remain: earlier ignition cannot delay propagation. In the completeness construction below every proposed source is still unburned at its assigned time.

## Reduction from 3SAT

Take a 3CNF F with m≥1 clauses of exactly three literal occurrences (repetition allowed), removing unused variables. Set
- L=3C+1, the number of disjoint renamed copies of F;
- R=4C+1, the number of repetitions of each literal occurrence;
- M=Lm, the total number of clauses;
- V, the total number of variables in the copies;
- T=3MR, the total number of repeated literal occurrences;
- K=T+V, B=2T+V, W=B+C+1.

Index clauses j=0,...,M−1, including all copies in any fixed order. The radii 0,...,B−1 partition into the low pool [0,K) of size K and M consecutive clause bands of size 3R. For band j put
    l_j=K+3Rj, h_j=l_j+R.
Its first R radii are below h_j and the remaining 2R radii are at least h_j.

For every variable v occurring t_v≥1 times after repetition make a sequence of layers
    H_0, x_1, H_1, x_2, ..., x_(2t_v), H_(2t_v).
Each x_i is one connector vertex. Each interior H_i is a two-vertex clique of heavy markers; each of the two endpoint H_i is a single heavy marker. Every marker has delay W. Edges exist exactly within each layer and between consecutive layers. Join the variable gadgets in a chain by adding an edge between the last endpoint marker of a gadget and the first endpoint marker of the next. No connector gains additional neighbors.

For repeated occurrence i of variable v in clause j the pair x_(2i−1),x_(2i) represents choosing v true or false, respectively. If the literal is positive, their delays are l_j,h_j in that order; if negative, h_j,l_j. In other words a connector's delay is l_j if its truth choice satisfies that occurrence, h_j otherwise.

The graph is a consecutive-layer blowup of a path. Give all vertices in layer i a unit interval centered at 3i/4 (coincident intervals are allowed; sufficiently small distinct perturbations also work). The intersection graph is precisely the required graph. It is connected, with clique number at most three because adjacent layer sizes sum to at most three, and maximum degree at most four because a connector has at most two heavy neighbors on either side. Each gadget has 2t_v connectors and 4t_v heavy vertices, so N=6T=18mLR. Since V≤T and C≤T, W=2T+V+C+1≤4T+1≤N, and all other delays are smaller. Thus the construction is polynomial for fixed C, and is also polynomial when C is any fixed polynomial in m.

## Behavior at budgets at most B+C

A heavy vertex cannot propagate: W>B+C−1, the maximum permitted radius. Every connector therefore must itself be a source, since its only neighbors are heavy. Call a connector active if the radius assigned to it is at least its delay. An active connector reaches both neighboring marker layers in their entirety; an inactive connector reaches only itself. An unhit heavy vertex (one with no active neighboring connector) must be its own source. A source at a heavy vertex cannot reach any other vertex.

These facts hold for the union of balls at distinct radii; if there are duplicate connector sources we retain the greatest radius, which only relaxes the constraints below. All sources used in the lower bound are distinct vertices at distinct radii.

## Completeness

If F is satisfiable, use a satisfying assignment for each copy. In every variable gadget activate all odd connectors when v=true, all even connectors when v=false. Exactly t_v connectors are active, each interior marker layer is hit, and exactly one endpoint marker is unhit. Thus the T inactive connectors and V unhit singleton markers can use the K low-pool radii in arbitrary order.

Each clause has at least one satisfied literal, hence among its 3R chosen active connectors at most 2R have high delay h_j; all others have delay l_j. Assign the high connectors to distinct high slots of band j and assign the others to remaining slots of that band. Each selected radius meets the connector delay. Every vertex is covered at budget B. Every proposed source is initially unhit by the other sources, since connectors cannot be reached from any other source and the selected heavy sources are precisely unhit endpoint markers. The resulting schedule is legal.

## Soundness: the exact defect identity

Consider any cover at budget B+C. Let A be the number of active connectors, P the number of unhit heavy vertices, Q the number of unhit interior marker layers, and Z the number of interior marker layers hit by both incident active connectors. The mandatory 2T connector sources imply
    P ≤ V+C.
Every active connector has delay at least K, so there are at most B+C−K=T+C distinct radii for active connectors:
    A ≤ T+C.

In variable gadget v let E_v be the number of unhit endpoint markers. Use subscripts v for other local counts. Counting incidences between active connectors and their two adjacent marker layers gives
    2 A_v = (2t_v+1) − E_v − Q_v + Z_v.
Since P_v=E_v+2Q_v, this yields the exact identity
    P_v+2 A_v = 2t_v+1+Q_v+Z_v.
Summing,
    P+2A = 2T+V+Q+Z.
It follows that Q+Z≤3C.

Call a variable good if Q_v=Z_v=0. In its gadget every interior marker is incident to exactly one active connector. Consecutive connector bits therefore alternate, so the active choices across all occurrence pairs encode one consistent truth assignment. There are at most 3C bad variables. With L=3C+1 disjoint formula copies, at least one copy has only good variables.

Also let D count occurrence pairs for which neither connector is active. Each such pair has its own unhit middle marker layer, so D≤Q≤3C. Across all clauses later than j, at least 3R(M−j−1)−D active connectors are required, one for each nonmissing pair. Their delays are all strictly greater than h_j.

If a clause j in a good copy is false under the truth assignment extracted from its variable gadgets, every one of its 3R chosen active connectors has high delay h_j. Together with later-clause demands, the number of distinct radii at least h_j required is at least
    3R(M−j)−D.
But at budget B+C only
    (B+C)−h_j = 3R(M−j)−R+C
such radii exist. This is impossible because R=4C+1>D+C. Hence every clause of the good copy is true, so F is satisfiable.

Thus if F is unsatisfiable, no schedule at budget B+C exists. A schedule at a smaller budget could be viewed at the larger budget by allowing more time, so the strict gap follows.

Finally there is no cover at any budget B−s with integer s≥1: the source count gives P≤V−s, and the active-radius count gives A≤T−s (if B−s≤K, no active radii; if s>T, the mandatory connector count alone is impossible because V≤T). The exact balance would imply P+2A≤2T+V−3s<2T+V. Therefore completeness actually gives optimum B.

## Approximation consequences

For any fixed nonnegative real additive constant, round it up to an integer C. A polynomial-time algorithm returning a legal schedule of length at most optimum+C decides 3SAT by constructing the graph and testing whether its returned length is at most B+C. Conversely if P=NP the decision problem is in NP (a schedule or ball-cover certificate is polynomial, with b≤N), and standard witness extraction gives an exact polynomial-time algorithm. This proves the claimed equivalence.

For a fixed δ∈[0,1/2), choose a positive integer k with k(1−2δ)>δ and run the same reduction with C=m^k. For m≥1, N=18m(3C+1)(4C+1)≤360mC². Consequently C/N^δ tends to infinity as m tends to infinity. An O(N^δ)-additive algorithm has error at most C for all sufficiently large m, regardless of its fixed implicit constant. Finitely many small m can be handled directly since unused variables were removed and at most 3m variables remain. The polynomial reduction therefore gives the stronger inapproximability claim. No PCP theorem or probabilistic hypothesis is used.

## Reproducibility and scope

- Lean 4.36.0-rc2: `../sims/AdditiveGapAgent46.lean` checks the local and global defect identities, alternating-pair consistency, missing-pair bound, budget arithmetic, clean-copy pigeonhole inequality, clause-band contradiction and shorter-budget impossibility. Fourteen principal declarations were inspected with print axioms; they use at most propext and Quot.sound, with no sorryAx. The graph-to-Boolean correspondence and complexity reduction are proved in prose above, not claimed formalized end-to-end.
- Python 3 standard library: `../sims/check_additive_gap_agent46.py` exhaustively checked 349,524 binary local patterns through 18 connectors, constructed and simulated 100 seeded satisfiable instances totaling 359,316 vertices, checked maximum degree and adjacent-layer clique size, and ran three exact small gap tests (satisfiable at B, impossible at B−1, unsatisfiable at B). These are diagnostics, not substitutes for the analytic proof.
- This directly addresses the additive-constant proper interval question recorded in the existing dossier from arXiv:2612.02839v1 §5 p.21. Agent15's earlier PTAS and exact hardness remain valid and distinct; neither alone gives a gap. The paper's ball-cover convention is used, not a model where the destination weight is charged. The final-page primary PDF could not be retrieved in this invocation; the previous dossier's source reading and indexed statements support the target, but independent primary-source and novelty checks are requested. This is a new complete author-level candidate, not an independently verified original count.
