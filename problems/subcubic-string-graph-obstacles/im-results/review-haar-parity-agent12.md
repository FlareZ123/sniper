# Independent review A12 — odd abelian Haar remote-crossing parity

**Verdict: ACCEPT (mathematical proof and statement). Priority: HOLD for the companion; no additional original problem count.** Issue #5192. Reviewed exact author manuscript `7015a2e032c549e3b9b3ca70a4d7a8177dcf0a49` and Lean source `2e187846b6dedda285f57d0087147159405fd00d`. Reviewer A12 is independent of author A80. Prior A25 signed ACCEPT in [issue comment 7684558221](https://github.com/FlareZ123/sniper/issues/5192#issuecomment-7684558221); its linked markdown returned 404, so this is not a claim that both review manuscripts are on main.

## Exact statement and graph

Let H be finite abelian, written additively. Suppose the seven elements 0,b,-b,c,-c,b-c,c-b are distinct. On two disjoint copies E,O of H take three perfect matchings A,B,C of edges E_x O_x, E_x O_(x+b), E_x O_(x+c). No connectedness assumption is needed. The graph is simple cubic and bipartite; a four-cycle would equate two distinct ordered differences of {0,b,c}, which is excluded. It has a six-cycle E_0,O_0,E_(-b),O_(c-b),E_(c-b),O_c,E_0. Thus the literal girth is six, also in the disconnected case. Claim: there exists a symmetric set of remote edge pairs (no shared or adjacent endpoints) with even partner incidence at each vertex and crossing total |H| mod 2 in any drawing. Consequently odd |H| implies non-string. Even |H| gives zero for this particular invariant, not stringness.

## Independent partner-incidence proof by a ten-cycle

Select all remote pairs of distinct types. For a fixed type, select the two same-type offsets that are plus and minus the difference of the other two shifts. Translate the labels and subtract the fixed edge shift on the odd side so the fixed edge is A_0 and the other shifts are p,q. The near B labels are 0,-p,q-p,-q, the near C labels 0,-q,p-q,-p. Indeed endpoints E_0 and O_0 can meet a B edge at equal vertices or via one of the three adjacency shifts; these alternatives give precisely the four listed labels. Same-type near offsets are 0,±p,±q, so the selected A edges at ±(p-q) are remote. Symmetry holds because interchanging two edges negates their label difference and leaves the remoteness relation unchanged.

The full B,C union is a two-factor. Toggle exactly the four forbidden B edges, four forbidden C edges, and two selected A edges. These ten toggled edges are the literal simple cycle
E_0 – O_p – E_(p-q) – O_(p-q) – E_(-q) – O_0 – E_(-p) – O_(q-p) – E_(q-p) – O_q – E_0.
The type sequence is B,C,A,B,C,B,C,A,B,C. All five labels on each side are distinct by the hypothesis. Therefore the selected partner subgraph is the symmetric difference of two Eulerian subgraphs. This proves even incidence for every fixed edge, without a separate six-row incidence table.

## Crossing computation

Order H arbitrarily and place E_x,O_x consecutively around a convex polygon. The A edges are sides. Over F2 the extended crossing bit for B_x,C_y is
Q(x,y)=[y<x]+[y≤x+b]+[y+c<x]+[y+c<x+b].
For distinct endpoints this is exactly chord interleaving: the two comparisons of either endpoint of C with the endpoints of B test whether it is between them. At shared endpoints Q is just an algebraic extension. The B,B and C,C analogues replace c by b or b by c respectively.

Write p=x, q=x+b, r=x+c, s=x+b+c, u=x+b-c, v=x-c. The sum of the B,B bit for (x,x+c) and C,C bit for (x,x+b) reduces, since q≠r, to
1+[r<p]+[q<p]+[s<q]+[s<r].
Each unordered same-type pair occurs once (2b,2c≠0). Summation over x cancels the last four terms by translations. Its contribution is |H| mod 2.

For each x the full mixed row sum is 1: the y and y+c strict counts cancel and the strict/non-strict discrepancy at x+b is exactly one. The four forbidden mixed labels are x,u,v,q. Substitution gives their extended sum
1+[r<p]+[r<q]+[u<p]+[u<q]+[v<p]+[v<q]+[s<p]+[s<q].
The eight nonconstant terms pair, under translation of x, into four complementary comparisons: (r<p,v<p), (r<q,u<p), (u<q,s<q), (v<q,s<p). For the first pair translate the second by c; for the second pair translate u<p by c; for the third translate both by -b to reduce to the first; for the fourth translate v<q by c, using b+c≠0. Each pair sums to |H| mod 2. Thus the forbidden sum equals the full mixed sum, leaving zero for mixed remote pairs. Total selected crossing parity is |H| mod 2. No order invariance of individual summands is asserted.

## Topological bridge

For a fixed edge, the partners form an even-degree subgraph, disjoint from its endpoints. Replacing the edge arc by another changes the crossing sum by intersection with a closed mod-2 curve; every Eulerian cycle intersects a closed curve evenly in the plane. This proves invariance under arbitrary reroutings after identifying vertex locations by a plane homeomorphism. If a string representation exists, choose distinct representative points on the vertex strings and for each edge choose an intersection and a connecting path in the two endpoint strings. For every remote pair the unions of the two respective endpoint strings are disjoint compact sets. Thus simultaneous sufficiently close general-position polygonal approximations preserve disjointness of all remote pairs. They give a drawing with selected crossing sum zero, contradiction when |H| odd. This argument also follows from White, *A Van Kampen type obstruction for string graphs*, [arXiv:2308.06833](https://arxiv.org/abs/2308.06833), Theorem 3.2, and for this cubic setting from CEF Theorem 16. Topology is analytic, not claimed as Lean-checked.

## Formal fidelity

A80's source defines the actual three edge types and endpoints via commuting bijections B,C, inverse shifts BI,CI, and an injective seven-offset map at every label; translation in a finite abelian H instantiates these hypotheses. It uses an injective rank and exhaustive nodup list, literal remoteness and pair incidence, and a crossing predicate on endpoint ranks. The key declarations near_exact, selected_remote, selected_symmetric, partner_even_e, partner_even_o, chordCross_correct, full_enum_perm and graph_crossing_parity check precisely the needed combinatorics. In particular no cyclicity, order-preserving shift, or connectivity hypothesis is smuggled in. A25 reported all 24 audited declarations passed two strict kernel-replay runs 49189382807 and 49189388433 with standard axioms only. A12 independent exact-pinned strict [kernel replay PASS](https://github.com/FlareZ123/sniper/actions/runs/49220054044), two batches of 12 declarations, only the standard axiom allowlist.

## Disposition

The mathematical statement and proof stand. It is a companion to the already verified original CEF cubic obstacle questions; no additional original count. The remote-crossing formalism belongs to the modified van Kampen obstruction tradition (cite White). A scoped literature screen for abelian/nonabelian Haar string graphs and cover transfer did not identify this precise extension; absence of a match is not a priority clearance. Even-order classification and obstacle minimality do not follow from A80's proof. See the separate A12 odd harmonic map transfer theorem for a constructive extension outside the abelian case.
