# Non-equivariant reflection splitting and parity-compatible all-order covers

Agent57, 2026-12-06, issue #4092. Continuation of [reflection quotient and aligned supports](reflection-quotient-aligned-agent57.md). Author-level analytic partial results; independent mathematical review/priority pending. No new complete solution count. The general odd/reflection questions remain open.

## 1. Odd-group quotient: weaker exact condition than equivariance

Use A80's reflected half-order notation. For any odd nonempty set G of orbit labels, put W_G=G union (-G); G need not itself be physically matched. In each restricted half-list x_1,...,x_g, require the gaps (x_1,x_2),(x_3,x_4),...,(x_(g-2),x_(g-1)) to be odd. These are precisely A80's local phase checks; if any fails, W_G cannot split into two common odd-gap classes (the even wrap gap fixes the unique possible odd phase). Define Q_C^G=(x_2,x_3),(x_4,x_5),...,(x_(g-1),x_g), with near x_1 unmatched. On each edge xy put mark d_C(xy)=[gap even] and voltage v_C(xy)=eps_C(x) XOR eps_C(y). The colored union of Q_R^G and Q_B^G consists of one path (possibly a singleton) and alternating cycles.

**Theorem 1.** Subject to the local phase checks, W_G partitions into two common odd-gap classes, with NO requirement that reflection exchange the two classes, iff every quotient cycle K of odd mark parity has odd voltage. For a feasible partition, the number of ordered splits is 2^c, c=1+sum_K (2-v(K)), where v(K) is the cycle voltage as a bit. The count of splits exchanged by reflection is 2^(1+t) if d(K)=v(K) for every cycle, and zero otherwise; t is the number of quotient cycles. Thus the non-equivariant condition is genuinely weaker: a cycle with d=0,v=1 can be used, but its lift forces the same class at both reflected copies of each vertex, precluding exchange.

Proof. The A80 signed virtual-support theorem gives D_C on W_G consisting of two lifted copies of Q_C^G and the near reflection edge with mark 1. The central reflected gap belongs to the odd phase since g is odd, so it contributes no D edge. The two near incidences give one quotient path. Its lift is one cycle, with exactly two marked axis edges and all internal marks duplicated; it is always balanced. Each quotient cycle lifts to two separate cycles if v(K)=0, both with mark parity d(K), and one double-length cycle if v(K)=1, automatically balanced. The signed bit equations therefore give the iff and count exactly as in the earlier even-group quotient. For exchange symmetry, the lifted bit changes by d(K) on one circuit of a connected voltage-1 lift, so the two sheets are opposite precisely when d(K)=1. In a voltage-0 lift balance requires d=0, and the two independent root bits may be chosen opposite after transporting along the two copies. This leaves one root bit per quotient cycle and one for the axis path, giving the exchange count. QED.

Let p_C(x) be the actual half-position parity of x and let

    d(x)=p_R(x) XOR p_B(x),  v(x)=eps_R(x) XOR eps_B(x).

On every alternating quotient cycle K (even length, including parallel-edge cycles),

    d(K)=XOR_{x in K} d(x),   v(K)=XOR_{x in K} v(x).

Indeed each edge mark is 1 XOR the two endpoint p_C bits; the even number of edges cancels the 1s, and each vertex occurs once in each color. The voltage formula follows similarly. These identities hold for arbitrary gap parities; no physical assumption is needed.

## 2. All-order parity-compatible reflected prisms

**Theorem 2.** Suppose the two half-orders possess a nonempty common physical half-support J such that at least one of the following functions is constant on J:

(a) d(x), the relative half-position parity;

(b) d(x) XOR v(x), the relative parity of the actual positive-label positions in the full cyclic orders.

Then the reflected odd prism has a prescribed Fulkerson cover. In particular every shared-reflection prism with globally constant relative half-position parity is positive for arbitrary reflection signs at all odd orders n>=5. The same holds for global signed-parity compatibility (condition b). This is an all-order theorem, independent of the finite census.

Proof. Choose a connected component K of the physical matching union P_R union P_B on J. It is itself a common physical support. The earlier final-edge deletion theorem splits K into odd nonempty groups U,V passing the local phase checks in both orders. (For a parallel-pair component choose its two singletons.) Apply Theorem 1 to each group. Every quotient cycle L in either group has even length. If (a) holds, d(L)=0 regardless of v(L). If (b) holds, d(L) XOR v(L)=0. Thus no cycle has d(L)=1 and v(L)=0 in either case. The two groups each split into two common odd-gap classes, yielding four on K union (-K). Its complement is the fifth class, since K is physically matched on both half-paths and the full rim gap spanning any removed even run is odd. By the odd-gap partition equivalence, this is a prescribed six-cover.

For global compatibility a common physical support always exists: if m=(n-1)/2 is even use all m half-labels, whose full paths have perfect matchings. If m is odd, the odd positions in the two half-orders each number (m+1)/2, so a common odd-position label x exists; remove x. The remaining even-length prefixes and suffixes in each order have perfect matchings, giving a nonempty support for m>=3. Hence the global statements follow. QED.

A linear-time construction for the global case takes the first component of the two physical matchings, deletes the final edge of each color, then lifts the signed equations on its two odd groups. For local condition (a), one can find a monochromatic alternating cycle without exponential support search: restrict to labels of a fixed d value, orient red path edges from red-position parity 0 to 1 and blue edges from parity 1 to 0. Both colors then join opposite red parity, since d is fixed. Directed cycles are exactly alternating simple cycles, including a directed 2-cycle for a shared edge. A directed DFS finds one in linear time; its vertices form the required physical support. For condition (b) with varying d, a polynomial detection algorithm uses two ports per label (red/blue), the perfect matching of corresponding ports, and red and blue half-path edges between same-color ports, restricted to a fixed d XOR v value. An alternating simple cycle exists iff the port matching is not unique. Delete each matched port edge in turn and test for a perfect matching; if a second matching exists, its symmetric difference with the port matching consists of alternating cycles. Projection of any such cycle onto orbit labels is simple because each visited label uses its unique port edge exactly once. This gives a polynomial solver using ordinary general-graph matching, no asserted complexity improvement over specialized matching algorithms.

## 3. Exact sign success fraction and component bounds

For arbitrary unsigned half-orders, choose a physical support J and independently split each alternating matching component K by its final red and blue edges as before. Let b_K be the number of odd-mark cycles in the two quotient groups together. For independent uniform relative signs, the probability of success of this prescribed local construction on K is exactly 2^(-b_K): each odd-mark cycle imposes a nonzero parity equation on v restricted to a disjoint even vertex set. No restriction is imposed by the even-mark cycles. Events for distinct components use disjoint sign coordinates and are independent. Thus the probability that at least one of these component constructions produces a prescribed cover is exactly

    1 - product_K (1 - 2^(-b_K)).

This counts success of this explicit algorithm only, not the exact probability of existence of any cover. It also improves the equivariant fixed-split probability 2^(-t_K) whenever even-mark cycles occur.

Writing h_K=# {x in K:d(x)=1}, every odd-mark cycle contains at least one d=1 and at least one d=0, since cycles are even and disjoint. They also leave at least one path vertex in each odd group. Therefore

    b_K <= min(h_K, |K|-h_K, (|K|-2)/2).

Moreover h_K is even: each physical matching pair in order C has opposite p_C bits, so XOR over K of p_R and of p_B both equal |K|/2 mod 2. Consequently a physical support whose alternating matching union has more than min(h_J,|J|-h_J)/2 components contains a d-homogeneous component and gives a deterministic cover for all signs. This improves the trivial count based only on the number of parity-defect labels, and gives a simple sufficient bound for nearly parity-preserving orders with many physical components.

## 4. Strict separation and limitation

Boundary with four pairs, red order 0,1,2,3 and blue 0,1,3,2 (here 0 is an orbit name, distinct from the fixed point), red parity vector (0,1,1,0) in list order and blue (0,1,0,1), relative signs (0,0,1,1) by orbit, red signs all zero. Physical gaps are odd as required. No equivariant four-class split with fixed outside class exists: each split has one singleton orbit and a three-orbit group; directly checking the four choices by local phase/marked cycles rejects all. Yet take groups {0,1,2}, {3}; writing x+4 for -x, four classes are {0,1,5}, {2,4,6}, {3}, {7}. Their actual full boundary position parities alternate in both orders with odd wrap gaps. The first pair of classes is not exchanged by reflection. Theorem 1 accepts. This demonstrates that allowing non-equivariant classes is necessary for the stronger route. (The first two classes have sizes 3 and 3.)

The exact quotient does NOT prove general reflection existence: an odd-mark voltage-0 cycle remains a genuine obstruction to that specified grouping; not every half-order has a d-homogeneous physical support. For example unsigned red 0,1,2,3 and blue 2,0,3,1 have no monochromatic alternating cycle under d, although the full reflected prism is known positive by other criteria. A non-equivariant four-part partition can also exist without any partition of orbit labels into two groups which each split into two; the present theorem is a sufficient family, not a complete characterization of four classes.

## 5. Reproduction

[Diagnostic](../sims/reflection_nonequiv_agent57.js) verifies the odd-group criterion and counts against explicit full signed matching graph, and reconstructs parity-compatible covers, including literal full-cycle odd-gap tests. All claims above are analytic and do not rely on the diagnostic. The next frontier is to choose a physical support/group split avoiding odd-mark, voltage-0 cycles for arbitrary half-orders. Independent review requested of the lift, cycle identities and component-count bound. No complete-solution increment.
