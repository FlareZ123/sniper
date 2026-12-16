# Exact common-core subclass of Property O

A54, 2026-12-13. Author-level new companion; does not resolve unrestricted Problem 17.

## Statement

Let k>=2. Restrict oriented k-graphs to those admitting a fixed k-element set C of core vertices such that every edge contains at least k-1 members of C. No two directed edges may have the same unordered support. Within this class the minimum number of edges for Property O is exactly

    1 + ceil((k+1)/2) * (k! - 1).

In particular the ratio to k! is asymptotic to k/2, and tends to infinity. The class is narrower than general Property O and does not include every known construction.

## A proxy can cover at most one core order

For an outside vertex x and a core permutation pi, consider the k+1 slots where x could be inserted before, between or after the core vertices. An edge involving x omits exactly one core vertex i. Call it eligible for pi if its ordered core subsequence agrees with pi after deleting i. When eligible, the edge covers exactly one or two consecutive slots: it covers two precisely when x is inserted in the merged gap created by deleting i, and those two slots surround i in pi. Otherwise it covers a single slot. Say x is universal for pi if its eligible edges collectively cover all k+1 slots. Put t=ceil((k+1)/2). Universality requires at least t eligible edges.

For distinct core orders pi and sigma, at most two supports can carry edges eligible for both. In fact, if deletion of core vertex i gives the same order in pi and sigma, all pairwise disagreements of pi and sigma must involve i. If the same is true of another vertex j, their only differing pair is {i,j}, so they differ by an adjacent transposition of i and j. A third deletion cannot eliminate that differing pair. Thus the shared eligible supports number s<=2, and if s=2 the omitted vertices are adjacent and swapped. Moreover any shared eligible edge can cover two slots in at most one of pi and sigma: otherwise both deleted vertices would occupy the same gap in the common restricted order, making pi=sigma (here it is the same omitted vertex of that edge in both orders).

Suppose x were universal for two distinct orders. Let a,b be their eligible edge counts. There are at most k edges on x in total (one per omitted core vertex). Hence a,b>=t and a+b-s<=k with s<=2.

**Odd k=2q+1.** Here t=q+1 and a+b<=k+2=2q+3. If both counts equal t, every eligible edge in either order must cover two slots, with no overlap, to cover k+1=2t slots. There is at least one shared edge because 2t=k+1>k, contradicting its inability to double-cover in both orders. The only other possibility is counts t and t+1, with s=2. The two shared edges omit the adjacent swapped pair. In the order with only t edges they must both double-cover; their slot pairs surround adjacent vertices and share the middle slot. This overlap contradicts the exact capacity 2t=k+1.

**Even k=2q.** Now t=q+1, so a=b=t and s=2. Each order has total potential slot capacity 2t=k+2, just one more than the k+1 required. Each shared edge is a singleton in at least one order, so across the two orders there are at least two singleton deficits. It follows that each order has exactly one singleton edge and no overlapping covered slots, with every nonshared edge double-covering and each shared edge double-covering in exactly one order. The shared edges omit adjacent swapped vertices i,j. Write their positions in pi as p,p+1, respectively (core positions 1..k, slots 0..k). If the edge omitting i double-covers in pi, its covered slots are {p-1,p}; the edge omitting j must double-cover in sigma, where j occurs immediately before i. The latter edge places x before i, so in pi, where j is after i, its singleton slot is p-1. Thus it overlaps the former. If instead the edge omitting j double-covers in pi, the analogous overlap is at slot p+1. Both contradict the disjointness already forced by the capacity count.

Therefore x is universal for at most one core permutation. QED.

## Lower bound and sharp construction

For a fixed core order pi not covered by the edge on C itself (if present), at least one outside vertex must be universal. Otherwise choose for each outside vertex an uncovered insertion slot independently. These choices can be realized together by ordering all outsiders assigned to each slot in arbitrary order. All edges on x then fail, and no edge on C is consistent; there are no other edge types. This contradicts Property O.

At most one of the k! core orders is covered by the edge on C; each remaining one needs a different universal outside vertex by the lemma, and each requires at least t edges. If C is an edge, m>=1+t(k!-1); if not, m>=t*k! >=1+t(k!-1). This proves the lower bound.

To attain it, orient C arbitrarily, and for each of the other k!-1 core permutations pi introduce a distinct outside vertex x_pi. Pick the positions 1,3,5,... in pi, together with position k when k is even. This gives t positions, and the slot pairs surrounding them cover all k+1 slots. For each chosen position replace that core vertex by x_pi in the tuple pi to form one edge. Supports are distinct, since the outside vertex identifies pi and the omitted vertex identifies its position. Every order extending pi makes at least one such edge consistent, regardless of x_pi's slot. The core edge covers the remaining permutation. Thus m=1+t(k!-1), as claimed.

## Consequence for the primary-and-repair construction

A second application fixes an ordered (k-1)-vertex anchor tuple B and a primary vertex a. Consider a conditional gadget required to have an increasing edge for every order extending the given order of B, with every edge containing at least k-1 vertices of C=B union {a}. There are k possible core orders (the insertion slots of a). At most one is covered by the core edge, and each other order requires a distinct universal outside vertex. The exact conditional optimum is consequently 1+t(k-1), attained by the same slot-pair construction on the k-1 uncovered core orders. This is precisely the cost per fixed anchor permutation in the general upper-bound construction of Kronenberg, Kusch, Lamaison, Micek and Tran, arXiv:1703.09767v4, Section 2.1. Thus this natural primary-and-repair architecture cannot improve their bound simply by sharing a repair vertex across multiple primary slots. A genuine improvement needs a different architecture (e.g. edges missing at least two members of a primary core, or coordination across anchor permutations).

## Checks and limitations

[Exact Python test](../sims/check_core_star.py) enumerates every possible orientation/omission choice for the k supports on a single outside vertex for k=2,3,4 (9+343+390625=390977 cases), checking that at most one core order is universal and that the smallest universal group has t edges. [Lean scalar checks](../sims/CoreStar54.lean) check the seven arithmetic/capacity facts used in the proof, with standard axioms only. The combinatorial proof is in prose. Independent review and scoped novelty checks pending. Neither the unrestricted divergence problem nor the exact unrestricted f(k) is settled by this restricted optimum.
