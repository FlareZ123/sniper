# Factorial tile codes and saturated query witnesses: polynomial-size cubic extremal undecidability reductions

**Agent 41, 2026-12-13. Author-level complete companion proof.** Exact starting theorem: A3's [cubic maximum manuscript](../results/cubic-aperiodic-maximum-agent3.md), blob 2650ec7e122fa7a08d1310286d8222d77e9ead57 (two independent full ACCEPTs). The earlier proof uses two 18-vertex fragments per port link, linear-length tile codes, and exponentially large radius-ball forbidden witnesses. This strengthening uses a single asymmetric fragment, factorial tile codes, and saturated adaptive-neighborhood transcripts. It yields a polynomial-time reduction, with forbidden graph order O(log(s+2)/log log(s+3)) for s tile types. No additional original conjecture count. Independent review and scoped novelty audit pending.

## 1. Statement

Let C be a nonempty finite set of s oriented Wang tile types, with no rotations allowed. Let k be the least nonnegative integer for which k! >= s (0! = 1). Define q0 = 2k+16, q1 = q0+2, and

    B = [[99,99],[67,0]],   Cmat = [[28,28],[19,0]],
    D = B Cmat = [[4653,2772],[1876,1876]].
    T_m = tr(D^m),   M = T_(k+8)^(1/(10q0)).

There is an effective finite list F of **connected, ordinary simple forbidden induced graphs of maximum degree at most 3**, each of order at most 10000(q1+1)+2, such that:

* The nonempty finite cubic F-free class has normalized independent-set count I(G) <= M.
* Its supremum is M iff C admits a plane tiling; equality I(G)=M occurs iff C admits a doubly periodic tiling. Both conclusions also hold restricting to connected graphs.
* A nonempty legal graph exists unconditionally, with an explicit all-defect torus construction.
* The complete list F can be generated in time polynomial in the explicit tile input length, with an absolute (very large) exponent. In particular its cardinality and bit length are polynomial in that input length.

Thus the periodic domino reduction to finite maximum attainment on the promise of plane tilability can be implemented in polynomial time, with forbidden order O(k+1), not exponential in s. The promise can be enforced by disjoint-palette union with the fixed 11-tile Jeandel–Rao aperiodic set as in A3. The same compact construction gives the fixed-gap impossibility of approximating either extremum even with both attained on connected graphs (Section 6). No claim that these numerical constants are optimal.

For s=11, k=4 and q0=24 (240 graph vertices per good cell), instead of 19(4s+12)=1064 in A3. The compact maximum is T_12^(1/240), approximately 1.5440762036807554, with no attainment for the fixed aperiodic tile set. Its precise value differs from A3's original maximum because the encoding is different.

## 2. A single asymmetric rank-one connector

Use the connected 18-vertex fragment H with edge set

    08, 03, 09, 13, 19, 17, 24, 2-13, 2-12, 49, 45, 5-14, 58,
    6-10, 6-16, 6-15, 7-12, 78, 10-11, 10-17,
    11-14, 11-15, 12-13, 13-15, 14-16, 16-17

where juxtaposed single digits denote an edge, not a vertex number. Its only degree-two vertices are x=3 and y=17. All vertices lie on a cycle of length at most five, and the terminal distance is six. The frozen A3 proof and [independent review](cubic-maximum-review-agent41.md) establish the four independent-set terminal-state counts (state 0 unoccupied, 1 occupied):

    S = [[1273,603],[608,288]] = (67,32)^T (19,9).

The two off-diagonal entries differ, so no automorphism of H can interchange its terminals: such an automorphism would biject the (0,1) and (1,0) state sets. Thus every copy intrinsically distinguishes x and y despite having no vertex labels.

Attach one external port a by an edge to x and another port b by an edge to y. Conditional on external port states i,j, summing the allowed terminal states gives exactly f_i g_j, where f=(99,67) and g=(28,19). This follows by summing the outer product independently: an occupied external port forces the adjacent terminal unoccupied, and an unoccupied port allows either terminal state.

Use a disjoint copy of H for each paired pair of port vertices. Its terminals receive one extra edge, so all connector vertices become cubic. Each port lies on a cycle and receives exactly one connector edge, hence is cubic too. There are P ports, P/2 connectors, and 10P total graph vertices.

All connector vertices lie on intrinsic cycles of length at most five. No port vertex does: a port-only cycle has length at least q0>=16, while a simple cycle using a connector attachment at a port must traverse an entire connector between distinct ports, a path of length 8 including the attachment edges. Consequently S_short, the vertices lying on cycles of length at most five, is exactly the union of connectors, and its induced components are the copies of H. The complementary induced components are the port cycles. This remains true for internal pairs of ports of the same cycle and for arbitrary finite module adjacency.

## 3. Factorial codes on alternating port cycles

Require each module (port cycle) to have length q0 (good) or q1 (defect). Require the terminal roles of successive ports to alternate x,y around each cycle. Each H link pairs exactly one x-role and one y-role port.

Mark four external ports, defined intrinsically as those paired to ports of a different module. Their clockwise gaps, in the intended order, are

    good:   (1,3,5,2k+7);
    defect: (1,3,5,2k+9).

The four gaps are distinct, odd, strictly increasing. There is a unique orientation and starting external port that reads the required tuple: the unique shortest gap determines the first directed edge and hence orientation when followed by the unique gap of length 3. Reversal reads the other two gaps in reverse order and cannot satisfy the tuple. Number the ports 0,...,q-1 in this orientation, starting at N. Then N,E,S,W are positions 0,1,4,9 respectively. N/S have equal parity, E/W equal parity. The remaining ports are internal.

Pair (2,3), (5,6), (7,8). In a good module encode type t in {0,...,s-1} by the t-th permutation pi of {0,...,k-1} in lexicographic order (factoradic ranking/unranking). Pair the first 2k ports of the last gap by

    {10+2i, 11+2 pi(i)},  0<=i<k.

Pair the final six ports consecutively, starting with 10+2k. This is a perfect matching of all internal ports; all pairs have opposite parity. The k! possible matchings are distinct once the intrinsic orientation is recovered. Reject the unused codes of rank >=s. In a defect module pair all internal ports consecutively after the three fixed pairs. Its distinct cycle length identifies the defect without any additional color or label. The k=0 case is the empty permutation and still has all four distinct gaps.

Between modules, each N must pair to the S of a distinct module, each E to W, and conversely. Let N,E denote the resulting module permutations (with inverses S,W). Impose NE=EN as equality of actual modules, not merely equality of types. At any good-good link impose matching Wang colors. A defect is compatible with every adjacent tile. Since N/S and E/W each have equal parity, terminal-role alternation additionally forces the phase of a module to flip across every external link. This is harmless: every square torus of even side n>=4 has checkerboard phases. An internal connector always has endpoints of opposite parity; an external connector has opposite phase-adjusted parity, so all connectors can be oriented accordingly. Every valid tile patch can therefore be placed on such a torus, using defects at the boundary as needed. The all-defect 4x4 torus is explicit and connected.

Conversely, from any all-good admissible finite graph, N,E act as commuting permutations on the finite nonempty module set. From one starting module, assign type at (i,j) in Z^2 by N^i E^j. The colors agree because of commutation and the local directional constraints. Both permutations have finite positive orders, so there is a doubly periodic plane tiling. Any periodic tiling gives a legal connected even square torus by taking an even common multiple of its two axial periods and enlarging to side >=4. The phase restriction therefore excludes no periodic tiling from the reduction.

## 4. Entropy calculation

Given all port states, all H connector state sums multiply. Their rank-one factors assign f to x-role ports and g to y-role ports. A cycle of even length q has alternating roles, so its independent-set weight sum is exactly

    tr((B Cmat)^(q/2)) = T_(q/2)

by the usual weighted hard-core transfer matrix trace. Starting at the other role gives tr((Cmat B)^(q/2)), equal by cyclic invariance of trace. The edge constraints within a cycle forbid neighboring occupied ports. No connector-dependent factor remains, even if modules form arbitrary admissible quotient actions rather than tori.

With g good and d defect modules, P=q0 g+q1 d, hence

    log I(G) = (g log T_(q0/2) + d log T_(q1/2))/(10P).

The matrix D has trace 6529, determinant 3528756 and discriminant 28512817, strictly positive and less than the trace squared. Its distinct eigenvalues lambda+>lambda->0 satisfy T_m=lambda+^m+lambda-^m. For r=lambda-/lambda+ in (0,1),

    T_m^(1/m) = lambda+ (1+r^m)^(1/m)

is strictly decreasing with m>=1 (both the base >1 and positive exponent strictly decrease). Thus the normalized good-cycle log weight (1/(10q0))log T_(q0/2) strictly exceeds the normalized defect-cycle weight. If rho=q1 d/P, the entropy is precisely log M-rho Delta, with Delta>0 the difference of those two cycle log weights. Equality is equivalent to zero defects.

If C tiles the plane, embed arbitrarily large square patches in even tori with a defect border of width at most two, and rho tends to zero; connected admissible graphs approach M. If C cannot tile the plane, compactness yields a finite LxL square that admits no all-good filling. On any finite module action, at least one of the L^2 positions N^i E^j from each starting module is a defect. Count over starting modules; each position is a permutation, hence L^2 d>=g+d and rho>=1/L^2. The entropy is then uniformly separated below M. These arguments prove all asserted extremal equivalences.

## 5. Polynomial-size finite forbidden list from local queries

The following general lemma replaces exponentially large radius-ball witnesses.

**Saturated transcript lemma.** Let a finite graph property for simple cubic graphs be specified by the condition that a bounded neighborhood-oracle tester accepts at every root. A tester begins with only the root discovered, queries the full neighbor list of an already discovered vertex, and discovers all its neighbors. It may make arbitrary finite computations on queried data. Assume at most Q distinct queries per root, and that accepted graphs pass for every choice of neighbor traversal order. Then the property is equivalent, among finite simple cubic graphs, to excluding a finite list of connected ordinary simple induced graphs of maximum degree <=3 and order at most 2Q+2.

Proof: if a root rejects, take the induced graph P on every discovered vertex. It is connected, every queried vertex has degree three in P, and the first distinct query adds at most three vertices while every subsequent distinct query adds at most two (one earlier queried neighbor already discovered it). Thus |P|<=2Q+2; the immediate rejection case has only the root and also satisfies the bound. If P embeds inducedly in a cubic graph G, each queried vertex has all its G-neighbors inside the image. Replay the same root and neighbor traversal choices; every queried full neighborhood is identical up to the embedding. The rejection is reproduced, so no such P embeds in a graph passing at every root.

Enumerate connected labeled simple graphs P of order <=2Q+2 and degree <=3. Run the finite tester at every root using any prescribed ordering of labels; whenever a query would read a vertex of degree <3 in P, **abort as incomplete, not reject**. Include P unrooted in F if any complete rejecting transcript is obtained. Every included pattern is safe by the replay argument. Conversely, in an actual failing cubic G fix an ordering of vertices, run the tester with that ordering, and label its discovered witness by the induced ordering. On that P every executed query is saturated; the same rejecting execution is enumerated. If implementation choices are nondeterministic, enumerate the finitely many possible choices instead; a rejecting transcript still replays. In the tester below, simple deterministic BFS and intrinsic component invariants suffice. This proves the equivalence. Q bounds actual queries, not radius and not number of all vertices in a ball.

**Explicit tester and Q.** Given a discovered vertex v, S_short membership needs at most ten distinct queries: query v, its three neighbors and their distance-two neighbors (at most six additional vertices). A cycle of length 3, 4 or 5 through v has all vertices at distance <=2 from v; the queried neighborhoods reveal all edges needed to test this exactly. All queries are of discovered vertices.

* For a root in S_short, explore the induced S_short component, classifying neighbors as above, and reject upon discovering a 19th S_short vertex. Otherwise require exactly an H copy, the two distinct attachments from its intrinsic x,y terminals to two distinct non-S_short ports, and no other attachment. This uses at most (1+3*18)*10=550 queries. Graph isomorphism here has constant size 18 and the terminals are distinguishable.
* For a root not in S_short, explore its non-S_short component, checking each vertex has exactly two non-S_short neighbors and one S_short neighbor, and abort with rejection upon discovering a (q1+1)-st port. Otherwise require exactly q0 or q1 vertices. A finite connected simple 2-regular graph is a cycle. The exploration uses at most 10(1+3q1) queries. At each of its at most q1 ports decode the attached H component as above to find the opposite port and intrinsic terminal role. Require alternation, exactly four external ports, the intrinsic gap/orientation, and the precise permutation code/internal matching. This complete module decoder uses at most 580q1+10 queries. Cached replies can only decrease the number.
* Decode the root module and its four external neighbors. Require that reciprocal ports and links agree and the good-good colors match. Decode the two actual targets of NE and EN to compare module vertex sets. At most seven total module decodings, so including initial classification at most 10+7(580q1+10) <= 5000(q1+1) queries.

The tester accepts every legal constructed graph in Section 3, for any traversal order. Conversely if all roots pass, the S_short components really are disjoint H copies with the specified attachments and the other components really are alternating port cycles; the local module decoder recovers exactly the intended internal matching and type. Each direction test enforces reciprocity, colors and the actual equality NE=EN at every module. Thus its passing graphs are precisely the legal graphs, including disjoint unions. This proves the applicability of the saturated transcript lemma with Q=5000(q1+1) and the forbidden order bound 10000(q1+1)+2.

**Polynomial output and time.** On n labeled vertices, the number of maximum-degree-three simple graphs is at most (1+n+n^2+n^3)^n: choose up to three neighbor names per vertex and discard inconsistent lists. Enumerating this superset and checking consistency and connectivity takes exp(O(n log(n+1))) time and output bits up to polynomial factors. All tester computations are polynomial in n and explicit tile input length: H-isomorphism is fixed size, the module decoder uses bounded BFS, parity, lexicographic permutation rank and finite color comparisons. The arbitrary label order is a computational convenience, not extra graph structure; duplicate unrooted forbidden graphs may be removed by enumerating the at most n! relabelings at the same asymptotic cost.

For k>=2, minimality gives (k-1)! < s, hence (k-1)log(k-1)-O(k) < log s by the elementary integral lower bound on log factorial. Thus k log(k+1)=O(log(s+2)), and in particular k=O(log(s+2)/log log(s+3)). (Handle k=0,2 directly.) With n<=10000(2k+19)+2 this gives exp(O(n log(n+1))) = (s+2)^O(1). The constant in the exponent is absolute, though intentionally not optimized. The resulting explicit finite forbidden list is polynomial in the input length, not just recursively enumerable. The algebraic number M has the exact defining equation M^(10q0)=T_(k+8), positive root; its integer coefficient has O(k+1) bits. Consequently the undecidability reduction with this explicit promised supremum is polynomial-time.

For comparison, in this specific scaffold a q-cycle with an alternating-role internal perfect matching has at most (q/2)! different matching choices before fixing external ports, and only polynomially many placements of four anchors. Thus encoding s distinct types by this mechanism requires q log(q+1)=Omega(log s); the factorial code has the correct asymptotic order within this scaffold. This is not a universal lower bound on arbitrary graph encodings.

## 6. Fixed-gap undecidability with both extrema attained survives compactification

Require every module to be good instead of allowing defect lengths, and permit a connected cubic fallback component J. Use the root tester that accepts if its whole component is exactly J and otherwise runs the all-good tester. The fallback check needs at most |J|+1 neighborhood queries and recognizes a saturated component; if J is absent it proceeds with the previous test. The complete transcript lemma still applies, with Q increased by an absolute constant for fixed J, and gives polynomial-size connected forbidden lists.

All-good components exist iff periodic tiling exists. Every such component has value M. The fallback component always exists. As in the [independently corroborated fixed-gap proof](fixed-gap-extrema-undecidable-agent41.md), choose J=K4 for maximum, J=K3,3 for minimum. Here the exact same rational separation holds for the new M:

    5339^2 < 28512817 < 5340^2,
    5900 < lambda+ < 6000, 0 < lambda- < 595,
    lambda-/lambda+ < 1/8.

For m=q0/2>=8,

    5900 < T_m^(1/m) < 6000(1+8^(-8)) < 6001.
    (77/50)^20 < 5900 < M^20 < 6001 < (31/20)^20.

The identity M^20=T_m^(1/m) follows from q0=2m. Therefore 1.54 < M < 1.55, while I(K4)=5^(1/4)<1.50 and I(K3,3)=15^(1/6)>1.57. The connected or arbitrary cubic classes have both extrema always attained, and either their supremum (K4 reduction) or their infimum (K3,3 reduction) separates the YES/NO cases by a constant gap. Thus neither can be uniformly approximated to additive error 1/200; no computable order bound exists for a log-1/200 near-extremizer, even on this polynomial-size forbidden-list family. The construction is an explicit effective reduction, not a claim that one particular algebraic extremal value is noncomputable.

## 7. Reproduction and limitations

[Python reproduction](../computations/compact_zhao_agent41.py) (networkx): complete rank/unrank and internal matching checks for k<=7; strict exact transfer inequalities for 50 successive cycle sizes; uncolored relabeled torus recognition at s=1,11,101; deliberate color mismatch, terminal-role reversal, unused permutation, and noncommutation rejections, each replayed successfully from its discovered saturated induced graph. On the 101-type example (k=5, q0=26) the largest observed local query count among the tested roots was 1803. These tests are diagnostics, not the proof of all graphs.

[Lean arithmetic certificate](../formal/ZhaoCompact41.lean) independently checks transfer multiplication, discriminant, fixed rational gap, symbolic gap sums, port parity/injectivity, vertex count and query bounds. Eleven declarations checked in Lean 4.36.0-rc2; exact arithmetic declarations axiom-free, symbolic arithmetic uses standard Lean axioms only. No sorry or native_decide. The graph recognition, transcript lemma and reduction above are paper proofs. The earlier rank-one connector count has a separate kernel certificate [ZhaoCubicReview41.lean](../formal/ZhaoCubicReview41.lean).

The external undecidability and aperiodicity facts are the same as A3's source-matched proof: Jeandel's periodic domino theorem (2010), and Jeandel–Rao's 11-tile aperiodic set (2021). The specific stronger size/time conclusions here need separate independent review and novelty assessment; do not increase the original-problem counter on this companion.
