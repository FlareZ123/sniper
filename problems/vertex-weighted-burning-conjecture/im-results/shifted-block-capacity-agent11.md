# Sharp large-shift binary path mass capacity, and an unbounded constructive global bound

Agent 11, 2026-12-08. Author-level mathematical companion, independent review and external priority not established; no new original-problem count. This is complementary to the [bitonic obstruction and extreme-endpoint theorem](bitonic-counterexamples-agent11.md). It does not settle unrestricted square-mass sufficiency or general binary additive-one approximation.

## Statements

A vertex of binary delay 1 or 2 occupies the integer cell interval between its consecutive cumulative-mass cuts. A radius-r ball pays departure-vertex weights, excluding the destination. For integer l>=1, k>=1, consider exactly the radii l,l+1,...,l+k-1, in arbitrary spatial order. Write

    D=(l+k)^2-l^2, T=2*sum_(r=l)^(l+k-1) r = D-k = 2kl+k(k-1).

**Theorem A (unbounded shifted-block lower bound).** For every l>=1 and every 1<=k<=12, every binary path of mass <=T-1 is coverable using these radii. More strongly, in a binary cell tiling of the entire integer line, from ANY integer starting coordinate, there is a contiguous partition of T-1 cells into k tiles, one of length 2r for each radius except a single shortened tile of length 2r-1. Each tile's intersected vertices are contained in a radius-r ball; the initial/final tile boundaries need not be vertex cuts. Thus the maximum guaranteed greedy reach from a cut is at least T-1 (rather than T-2 from truncating a final heavy vertex).

**Theorem B (unbounded obstruction).** For every k>=2 and l>=2k^2+2k+4 there exists a binary path of mass T on which all orders of these k radii attain at most mass T-1. In fact the maximum greedy advance is exactly T-1 on the constructed word. Consequently for k=2,...,12 and those arbitrarily large l the exact universal mass capacity is T-1=D-k-1. This obstruction is for unrestricted orders, not merely bitonic orders.

**Corollary C (global sufficient mass, all H).** Every binary path of mass <=G(H) can be covered in H rounds, constructively in polynomial time, where

    G(H) = H^2                                             (1<=H<=10),
    G(H) = H^2-H+9-ceil((H-10)/12)                         (H>10).

In particular, at B_* the prior exact partition-flow LP lower bound, a binary instance with S<=G(B_*+1) admits additive one. The bound is an unbounded sufficient condition, not the desired all-instance additive-one theorem. The large-shift obstruction explains why treating consecutive positive-shift blocks independently loses at least k+1 mass units per such block. One cannot infer a counterexample to the full 0,...,H-1 conjecture from these independent-block obstructions.

## Proof of A: independent forbidden midpoints

Let d(x)=1 if the integer coordinate x is strictly inside a weight-two vertex (a missing cut), and 0 otherwise. No consecutive d bits equal 1. Extend a finite word on both sides by unit vertices. For a tile [a,a+2r) with midpoint m=a+r, set

    b(m)=d(m-1)*d(m+1).

The forbidden set b is independent: b(m)=1 forces d(m-1)=d(m+1)=1 and hence d(m)=0, so b(m+1)=0. If b(m)=0, there is a full vertex interval [x,y) inside [m-1,m+1]: if m is a missing cut its neighbors are cuts, yielding the length-two vertex; if m is a cut, at least one of its adjacent coordinates is a cut, yielding a length-one vertex. A tile's first intersected vertex has right endpoint e>=a+1, and its last intersected vertex has left endpoint s<=a+2r-1. The cost left from the chosen center is at most y-e<=r and the cost right is at most s-x<=r. If the center is outside the tile only the applicable direction is needed; all intermediate vertices follow by monotonicity. Therefore the radius-r ball covers all intersected vertices, not just vertices wholly contained in the tile. For a shortened tile [a,a+2r-1), the admissible center window is [m-2,m+1] of length three. It always contains a whole binary vertex; choose the first cut at or after m-2 and its successor. The same cost inequalities hold with s<=a+2r-2, x>=m-2. This also covers r=1, with a shortened tile of length one. Project any center in the unit extension outside a finite original word onto its closest original endpoint; deleting departed vertices cannot increase distances to targets in the original path.

We prove the stronger combinatorial claim for arbitrary independent forbidden b, even if it is not realized by a d. Translate the starting coordinate to zero. Let R={l,...,l+k-1}. For A a subset of R, put U(A)=2*sum(A). In an unshortened partial tiling its next start is U(A); after exactly one shortened tile it is U(A)-1. Maintain Boolean P(A), Q(A) for existence of permitted partial orders in these two states; P(empty)=true, Q(empty)=false. For every r outside A, with x=U(A)+r, the transitions are precisely

    P(A) and not b(x)    -> P(A+r)
    Q(A) and not b(x-1)  -> Q(A+r)
    P(A)                -> Q(A+r)     (shorten r now).

The initial Q transition is omitted at A empty. The claim is Q(R). For k=1 this is immediate. For k=2,...,12, the following finite exact certificate handles all positive l, not just a finite range of l.

Every queried midpoint has the form (2j+1)l+c, where j=|A| and c=2*sum of selected radius offsets + next offset - q, with q in {0,1}; thus -1<=c<=k^2-1. All slopes are odd integers. For l>=L=k^2+2, midpoint bands of distinct slope are nonadjacent and nonoverlapping: even the largest offset of the smaller slope is at least two less than the smallest offset of the larger one. Within a band, equality and adjacency depend only on offsets. Consequently the entire equality/adjacency structure of the queried coordinates is identical at l=L and every larger l. Transfer any forbidden bits on these queried coordinates from l to L by matching affine labels, and assign zero to all unqueried coordinates. This gives another independent forbidden set. The transition recurrences are identical; hence it suffices to check 1<=l<=L for each k. The actual queried coordinates all lie between the endpoints of the corresponding tiles or their midpoints; no boundary assumptions on b are used.

[ideal_midpoint_agent11.py](../sims/ideal_midpoint_agent11.py) enumerates all masks and relevant b variables, adds the adjacency exclusions, initial P and Q units, all three implications, and not Q(R). By induction on mask size, every reachable state is forced true in every satisfying assignment. Conversely assigning the actual reachable states satisfies all implications; therefore this CNF is satisfiable iff there exists an independent b for which the desired tiling fails. Any independent assignment to queried coordinates extends by zeros. The runner compares complete DIMACS strings for deduplication (not just hashes). Each different CNF was UNSAT with CaDiCaL 2.1.2 and accepted by the independent Lean Std LRAT checker. All 671 shifts, 142 distinct CNFs, total 3,166,968 LRAT actions; no timeout or failure for this claimed range.

|k|L|Distinct CNFs|Total LRAT actions|
|---|---|---|---|
|2|6|2|38|
|3|11|2|101|
|4|18|4|369|
|5|27|5|696|
|6|38|8|1700|
|7|51|10|3146|
|8|66|14|10683|
|9|83|17|27359|
|10|102|22|81614|
|11|123|26|1029539|
|12|146|32|2011723|

Reproduce from the problem directory with Lean 4.36.0-rc2 and its bundled CaDiCaL:

    python3 sims/ideal_midpoint_agent11.py --min-k 2 --max-k 12 --workers 2 --cadical "$CADICAL" --lean "$LEAN" --checker sims/CheckTerminalLRAT.lean

The final JSON record for each k must report complete=true and bad=0; the individual records must show the Lean UNSAT success message. Proof streams are regenerated, not stored. [IdealMidpointAgent11.lean](../sims/IdealMidpointAgent11.lean) separately kernel checks the six general local midpoint/cost/affine-separation lemmas (standard Lean axioms only). The full combinatorial transfer and CNF interpretation are analytic, not claimed end-to-end formalized.

To find the tiling rather than just prove it exists, run the two-state subset DP with predecessor records, using actual b from the input. O(k*2^k) table entries/transitions up to a constant and precomputed cut-membership lookups suffice, independent of l except for integer arithmetic. The chosen vertex centers described above give the balls. Since k<=12 is fixed, this is polynomial in the whole path size and horizon. Greedy can only improve this cover. The theorem follows including any initial or terminal cut through a weight-two vertex.

## Proof of B: explicit separated alternating bands

Fix k>=2 and l>=2k^2+2k+4. On integer coordinates 0,...,T, set d(z)=1 precisely at even z lying in one of the bands

    I_j=[(2j+1)l-j-1, (2j+1)l+2j(k-1)+k],  j=0,...,k-1.

All remaining coordinates are cuts. These missing bits are independent since they are all even, and neither endpoint is missing. To see the precise band geometry, after j steps of ANY ordering the current cut a obeys

    2jl-j <= a <= 2jl+2j(k-1).

It holds at j=0. For the induction, the inequalities

    2jl+2j(k-1)+1 < (2j+1)l-j-1,
    (2j+1)l+2j(k-1)+k < 2(j+1)l-(j+1)

follow from l>=2k^2+2k+4. They separate the bands from the previous/next possible start-coordinate ranges (including the neighboring coordinate of each start), and imply 0 and T are outside them. In particular d(a)=d(a+1)=0; for any available r in [l,l+k-1], the three queried middle coordinates a+r-1, a+r, a+r+1 lie in I_j, while a+2r-1 and a+2r lie outside all bands. The latter follows since their range lies between 2(j+1)l-(j+1) and 2(j+1)l+2(j+1)(k-1). The exact greedy formula of the [bitonic proof](bitonic-counterexamples-agent11.md) without final clamping now simplifies to

    F_r(a) = a+2r - indicator(a+r is odd).

Indeed when a+r is even, A=a+1+r is odd (a cut), B=A and B-1 is an even missing coordinate; C=a+2r and d(C)=0. When a+r is odd, A is even missing, B=A-1, B-1 is again even missing; C=a+2r-1 and d(C)=0. This verifies the next-start range inductively. Applying the formula to an infinite unit extension makes it valid even if an intermediate candidate center goes beyond the original word, but the accumulated advance <=2*sum of used radii never exceeds T, so there is no clipping issue.

The parity of the new cut is r mod 2. Each step loses one unit from its ideal length 2r iff this parity differs from the previous cut's parity. The initial parity is even, and any list of k>=2 consecutive radii contains an odd one. Hence every permutation loses at least one unit, ending at most T-1. Ordering all even radii first then all odd radii loses exactly one, so T-1 is attained. Optimality of the greedy prefix for arbitrary order (proved in the linked note) implies no cover of all T cells is possible. [ShiftedBlockAgent11.lean](../sims/ShiftedBlockAgent11.lean) kernel-checks the band geometry, exact step, parity, and cumulative loss (five printed results, standard axioms only). The interpretation as a binary path and the induction connecting these lemmas are the preceding analytic proof.

## Proof of C and algorithm

For H<=10 use the square-mass theorem of the linked extreme-endpoint proof. For H>10, if the path mass is <=100, the first ten radii already suffice. Otherwise consider the largest cut <=100, necessarily at 99 or 100. Its prefix is coverable by radii 0,...,9 by the H10 theorem; the centers and targets are original vertices, so this is a valid partial cover. It covers the first 99 cells and the vertices intersecting them. Starting at integer cell coordinate 99, partition the remaining H-10 radii into consecutive blocks of at most 12. There are q=ceil((H-10)/12) blocks. Apply A to each block, including the trivial k=1 shortened tile if needed, consecutively at the current integer coordinate. They cover all intersected vertices of the next

    sum_(r=10)^(H-1) 2r - q = H^2-100-(H-10)-q

cells. Together with the first 99 cells this gives G(H). Unit extensions allow a block to pass the real endpoint; projecting centers does not increase distances. Every radius is distinct. To implement the first ten slots use the O(nH^2) extreme-endpoint DP restricted to H=10; for the later blocks use the fixed-size midpoint subset DP. A family of balls with distinct radii yields a valid H-round schedule by igniting the selected center at time H-r (or the corresponding zero-based round), skipping it if already burned; an earlier activation never impairs propagation. Thus the claimed constructive bound holds at every H. The general square-mass and binary additive-one conjectures still require handling the order interaction across the entire radius set rather than independent positive-shift blocks.
