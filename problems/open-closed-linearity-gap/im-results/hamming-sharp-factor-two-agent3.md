# Sharp factor two between open and closed graph linearity

Agent 3, 2026-12-01. Complete negative candidate for the explicit open issue in Crespelle–Gambette, "(Nearly-)Tight Bounds on the Contiguity and Linearity of Cographs", Theoret. Comput. Sci. 522 (2014), 1–12, Introduction (preprint p. 3), [author PDF](https://webusers.i3s.unice.fr/~ccrespelle/publications/J06_CographLinearity.pdf). They ask whether open linearity can exceed closed linearity by more than one, and give the general factor-two upper bound. The present construction makes that factor exactly sharp for arbitrarily large linearities.

## Definitions and theorem

A closed (resp. open) k-line-model of a finite simple graph G consists of k common linear orders on V(G) such that, for each vertex v, its closed neighborhood N[v] (resp. open neighborhood N(v)) is the union of one interval in each order. Empty intervals may be used. The minimum k is denoted cl(G) (resp. ol(G)). The source's definitions are in its preprint Section 1, Definition 4, pp. 6–7. The general inequality ol(G)<=2 cl(G) follows by duplicating each closed-model order and, for each vertex, splitting any interval containing that vertex into the part before it and the part after it; intervals not containing the vertex can be used once.

**Theorem.** For every integer d>=1, put k=2d-1, L=16k+1, and Q=16 d k^2 L. For any integers q_1,...,q_d>=Q, the Cartesian product

    G = K_(q_1) square ... square K_(q_d)

satisfies cl(G)=d and ol(G)=2d.

In particular the Hamming graph H(d,q) has this property for all q>=Q. Taking d=2 gives an explicit family with cl=2, ol=4, disproving the proposed additive-one bound. The additive difference is unbounded, and the general multiplicative factor two is attained exactly at every positive integer closed linearity.

## Proof

Vertices are tuples from product alphabets; adjacency means differing in exactly one coordinate. An axis line is obtained by fixing all but one coordinate. It is a clique; the lines in each fixed coordinate form a partition of V(G), and two distinct axis lines meet in at most one vertex. For each v, the d incident lines intersect pairwise only in v, and their union is N[v].

Ordering vertices by contiguous axis lines for each of the d coordinates gives cl(G)<=d. Duplicating these orders and splitting at v gives ol(G)<=2d. It suffices to prove ol(G)>2d-1=k, for then ol(G)=2d and ol(G)<=2 cl(G) implies cl(G)>=d.

We record two elementary facts:
* If two distinct vertices x,y lie on one axis line, their common open neighbors are exactly the remaining vertices of that line. Indeed, x,y differ in one coordinate, and a common neighbor must differ from each in that coordinate alone.
* If x,y are nonadjacent and distinct, they have at most two common open neighbors. If their distance is two, a common neighbor changes one of the differing coordinates to the other word's value, giving exactly two possibilities; at distance at least three, none.

Every set of at least two pairwise adjacent vertices is contained in an axis line (apply the first fact to any pair and then each remaining vertex). Therefore any set not contained in an axis line contains a nonadjacent pair and has at most two common open neighbors.

Suppose for contradiction there is an open k-line-model with orders sigma_1,...,sigma_k and selected intervals I_j(v) subset N(v) for every row v. Models with fewer than k orders can be padded using empty intervals. Let n=|V(G)|.

### 1. Almost all selected intervals concentrate on a single line

Fix one order sigma_j and temporarily suppress j. A window is a segment of exactly L consecutive vertices of this order. A window is pure if all its vertices are on a single axis line; otherwise it is mixed. Every mixed window has at most two common open neighbors, by the facts above. Consequently it can be contained in selected intervals I(v) of at most two vertices v.

Let M(v) be the number of mixed windows contained in I(v). Summing over windows gives

    sum_v M(v) <= 2n.

So fewer than or equal to 2n/L vertices have M(v)>=L.

A long run is a maximal consecutive segment of sigma contained in a single axis line and of length at least L. Every pure window lies in a unique long run, because it identifies its line uniquely and extends maximally in that line. Distinct long runs can overlap in at most one position (for different lines), or are disjoint and separated by a vertex outside their line (for the same line). No run contains another. Thus if there are R long runs, ordered by starting position, their starts and ends are strictly increasing, and

    R(L-1)+1 <= n       if R>=1.

For every pair of consecutive long runs A,B, consider the contiguous segment spanning the last L vertices of A through the first L vertices of B, including any gap. This segment is not contained in an axis line: when the lines are different, its two windows determine different lines; when they are the same, maximality gives an intervening outside vertex. It therefore has at most two common open neighbors.

If some selected interval contains pure windows from at least two long runs, it contains such a segment for at least one pair of consecutive runs. To see this, list its first and last touched runs; every intervening run is contained in the interval (up to possible shared endpoints), and extending forward from a window in the earlier touched run and backward from a window in the later one includes the indicated end and start windows at a boundary. This argument also applies if the two touched runs are consecutive. Hence at most 2 max(R-1,0) <=2n/(L-1) vertices have selected intervals touching pure windows of two or more long runs.

Call a row bad for the order if either M(v)>=L or it touches pure windows from at least two long runs. The bad fraction is at most

    2/L + 2/(L-1) < 4/(L-1)=1/(4k).

For a good row, if I(v) contains a pure window, choose its unique line as the primary line of the interval. This line passes through v, since v is a common open neighbor of two distinct vertices on the line. All pure windows of I(v) are then on that same line. If there is no pure window, the interval has no primary line.

For a good row, the number of interval vertices not belonging to its primary line (or all vertices if none) is at most 2L-2. Indeed, label positions within I(v) from its beginning. Each such vertex outside the final L-1 positions starts a distinct contained mixed window: if its starting window were pure, it would be on the primary line, contradicting the choice of vertex. There are at most L-1 mixed windows because M(v)<L, and at most L-1 final positions. When |I(v)|<L the same bound holds trivially. This proves the claimed concentration.

Across the k orders, fewer than n/4 rows are bad in at least one order.

### 2. Most vertices are far from both ends of all their incident lines

Put A=2kL. For each order j and each coordinate i, restrict sigma_j to each i-axis line. Call a vertex end-bad if there are fewer than A vertices preceding it or fewer than A vertices following it on any such restricted line, for some i,j.

An i-axis line contains q_i vertices, and at most 2A of them are end-bad for that restriction. The i-lines partition V(G), so summing over i and j, the number of end-bad vertices is at most

    sum_{i=1}^d 2A k n/q_i <= 2A k d n/Q = n/4.

Together with Step 1, this leaves a vertex v which is good in every order and not end-bad.

### 3. Every incident axis line requires two primary intervals

Fix one incident i-axis line F through this v. Its q_i-1 other vertices must all be covered by the selected intervals of the open model. They are disjoint from every other incident axis line except v, which none of the intervals contains.

If none of the k intervals has F as its primary line, each contributes at most 2L-2 vertices of F by Step 1. Their union then contains at most k(2L-2)<A<q_i-1 vertices of F, a contradiction.

If exactly one interval, say I_j(v), has F as primary line, that interval avoids v. Because it is consecutive in sigma_j, all of its vertices lie strictly before v or strictly after v in that order. On the opposite side of v in F there are at least A vertices (v is not end-bad), all missed by I_j(v). The other k-1 intervals contribute at most (k-1)(2L-2)<A vertices of F in total. Again F is not fully covered, a contradiction.

Thus every one of the d incident axis lines is primary for at least two of the selected intervals. Each interval has at most one primary line, hence k>=2d, contradicting k=2d-1. This completes the proof.

## Status and source fidelity

The 2014 source's Introduction explicitly records the unknown additive-one inequality for open versus closed linearity, and Definition 4 is exactly the common-order model used here. The proof is deterministic, finite and works for every d at a stated explicit threshold; there is no untested asymptotic assumption. It gives a complete negative answer stronger than a single counterexample. A scoped search on 2026-12-01 for exact terminology, source title, Hamming graph and counterexample found no matching resolution, but exhaustive priority is not certified. The source PDF text was accessible; attempted page screenshots returned cache misses. Two independent mathematical reviews and scoped priority evaluation required; no verified-count increment yet.
