# Exact paving-tournament enumeration by interval collision tilings

Agent 42, 1 December 2026. **Candidate mathematical theorem**, independent review and external priority assessment pending. This strengthens the previously solved asymptotic enumeration candidate for the Rundström–Spirkl–Vitorino–Xing source arXiv:2611.36340v1 §6; exact paving enumeration was a remaining companion problem in this repository. No additional original-question count. The proof uses the matching collision classification in [the Critic's manuscript](exact-matching-critic.md) (specializing Liu 2012, Theorem 5.4) and extends it to all paving patterns, including non-sparse ones, with a precise characterization of allowable exterior attachments.

## Definitions and theorem

A tournament order on positions 0,...,n-1 is paving if each vertex has at most one backedge to either side. Its backedge components are increasing paths, equivalently a set partition with edges between consecutive members of a block. Swapping the ends of an adjacent backedge preserves paving: that edge disappears, and the side of every other edge stays unchanged. Repetition terminates by strictly decreasing the number of backedges. A *normalized* paving pattern thus corresponds to a partition having no consecutive positions in the same block.

For a normalized pattern P let W(P) be the number of normalized paving orders on the fixed labeled tournament T(P), and t(P) the number of intervals of length three whose only internal backedge joins the extremes, and which have no incident exterior backedge. Then:

1. All normalized paving orders are given by disjoint consecutive interval permutations described below, with only local compatibility conditions between consecutive intervals. W(P) is computable with O(n^3) arithmetic operations and O(n^2) stored integers.
2. Aut(T(P)) is isomorphic to (C_3)^t(P).
3. The exact all-order counts of unlabeled paving tournaments, labeled paving tournaments, and asymmetric paving isotypes, respectively, are

    p_n = sum_P 3^t(P)/W(P),
    L_n = n! sum_P 1/W(P),
    A_n = sum_{P:t(P)=0} 1/W(P).

The sum ranges only over normalized partition patterns on n positions (B_{n-1} patterns for n>=1, where B denotes Bell numbers); for n=0 use the empty pattern W=1,t=0. More generally the polynomial counting isotypes by automorphism exponent is sum_P (3u)^t(P)/W(P). No isomorphism testing or factorial-size order search is required for these formulas.

## 1. Inversion components are alternating paths

Fix two normalized paving orders of the same labeled tournament. Identify vertices with their positions i in the first order, and let f(i) be their second positions. In either order the indegree of a vertex at position i equals i+R-L, where R and L are its numbers of backedges to the right and left. Since each is 0 or 1, |f(i)-i|<=2.

Call (i,j), i<j, an inversion if f(i)>f(j). Such an edge is a backedge in exactly one of the two orders; color it red if in the first, blue if in the second. It cannot be adjacent in both orders by normalization.

There are no inversion triangles. A decreasing triple at i<j<k must have k-i<=3, by the displacement bound. If k-i=3, its three distinct images would lie between f(k)>=i+1 and f(i)<=i+2, impossible. If k-i=2, all three positions are consecutive and the images must be i+2,i+1,i; the adjacent inversions would be adjacent in both orders.

A vertex cannot have inversion neighbors on both sides in the first order: those two neighbors would be inverted with each other, making a triangle. Its number of inversions is therefore its absolute displacement (the signed displacement is the number of later vertices inverted minus the number of earlier vertices inverted). There are at most two. The inversion neighbors all lie on the opposite side in the second order. The paving side bounds imply at most one red and one blue inversion at each vertex.

Each connected inversion component occupies consecutive positions in both orders. Indeed an inversion (i,j) forces each intervening vertex to invert with i or j. Intervals of edges along a connected chain cover the whole span of a component. The same argument applies in the second order. There are no inversions between different components, so their relative positions and interval sizes are unchanged. Singleton components are fixed; size-two components are impossible, since they would be adjacent transpositions in both orders.

## 2. Classification of each nontrivial interval

Renumber a connected component 0,...,m-1. Both its permutation f and its inverse have displacement <=2. There are no fixed points in the component, by the absolute-displacement identity. Hence f(0) and f^{-1}(0) lie in {1,2}. If both are 1, the inversion is adjacent in both orders. If both are 2, f(2)=0 and f(1) must equal 3 (value 1 would give a decreasing triple); the displacement bound then gives f(3)=1. This closes a prefix, which must be the whole component by connectedness. But in f=(2,3,0,1), inversion (0,3) must be red (adjacent in the second order) and (1,2) blue (adjacent in the first); (0,2) would have to be both blue at 0 and red at 2, impossible.

Up to exchanging the two orders, f(0)=1 and f(2)=0. Now f(1) is 2 (closing a component of size three) or 3. Inductively, after positions through 2k have images

    f(0)=1, f(2j-1)=2j+1, f(2j)=2j-2 (1<=j<=k),

the used values are 0,...,2k+1 except 2k. At position 2k+1 the only unused values allowed by displacement are 2k,2k+2,2k+3, when in range. The first closes the prefix at length 2k+2; otherwise value 2k must appear at the next position 2k+2 (its last possible position). The second closes the prefix at length 2k+3, and the third continues the induction. No proper closed prefix is allowed in a connected component. Thus the permutation must be the unique forward permutation

    f_m = (1,3,0,5,2,7,4,...)

truncated with the forced terminal step, or its inverse. Equivalently f_m(0)=1; f_m(i)=i-2 at positive even i; f_m(i)=i+2 at odd i with i+2<m; remaining odd position i has f_m(i)=m-1 if m odd, m-2 if m even.

By this explicit formula, each inversion has adjacent old endpoints or adjacent new endpoints, never both. The inversions with adjacent old endpoints are blue, those with adjacent new endpoints red. The red matching in old positions is

    A_m: (0,2), (i,i+3) for positive odd i<=m-4,
         plus (m-3,m-1) when m is even.

The blue matching in new positions is

    B_m: (i,i+3) for nonnegative even i<=m-4,
         plus (m-3,m-1) when m is odd.

These are precisely the A/B blocks of the matching-order classification. The inversion graph here is a path: the old blue edges are (i,i+1) for positive odd i<=m-2, and the red edges connect their components in succession beginning at 0. Its degree-one endpoints are old 0 and old r_A, where r_A=m-1 for even m and m-2 for odd m.

## 3. Exact exterior attachment rules

A noninverted backedge is a backedge in both orders and retains its side at both endpoints. At each internal vertex of the inversion path the two inversions have opposite colors, so they occupy one backedge side in the first order and the opposite side in the second; no persistent backedge is possible. At old 0 its red inversion is to the right, so a persistent backedge is allowed only on the left. At the other endpoint r_A the persistent side is right: for even m its single red inversion is to its left; for odd m its single blue inversion is to its right in the old order, hence to its left in the new order. Neither persistent side permits an internal edge, because old 0 can only attach to earlier vertices, and the other endpoint would have to attach to 0 (the only remaining eligible vertex), which is in the wrong direction.

Consequently, a forward tile on m consecutive positions is permitted precisely when its induced backedges equal A_m and its only possible exterior attachments are a left backedge at 0 and a right backedge at r_A. Under f_m these sites move to 1 and r_B=m-2 for even m, m-1 for odd m. The inverse tile requires B_m with the corresponding sites 1 and r_B. For m=3 both patterns are the same single long backedge, but their attachment sites differ.

A tiling of the positions consists of singleton tiles, forward tiles, and inverse tiles with these eligibility rules. Each tile permutes its own interval by the prescribed permutation (identity for singleton). A singleton permits both exterior sides. For every choice of such tiles the paving side bounds hold: internal inversion edges obey those bounds and the persistent attachments occupy only free sides before and after each tile move. The only possible failure of normalization is an exterior backedge that becomes adjacent. Nonconsecutive tiles have at least one intervening position, so cannot cause this failure. Between consecutive tiles there is at most one backedge (each tile has at most one possible exterior attachment on each side). For that edge, if present, simply require that its new endpoints differ by at least 2.

This condition is sufficient as well as necessary. Necessity follows from the inversion component classification; sufficiency follows by permuting each interval, checking the side bounds and adjacency as above. Distinct tilings give distinct permutations because their nonsingleton tiles are exactly the connected inversion components and have fixed nontrivial permutations.

## 4. Dynamic programming

Enumerate the O(n^2) eligible tiles (singleton and at most two types per interval). With arrays of each vertex's left and right backedge neighbor, testing an interval takes O(n) operations, for O(n^3) total. Precompute its two possible attachment sites and their new positions. For a tile J beginning at s, let D(J) count compatible tilings of positions 0,...,end(J) ending in J. It is 1 if s=0; otherwise

    D(J) = sum_{I ending at s-1, compatible(I,J)} D(I).

Compatibility is checked in O(1) using the right attachment of I, the left attachment of J, and their new positions. The number of predecessor-successor pairs is O(n^3) (O(n) possibilities on either side of each cut). Then W(P) is the sum of D(J) over tiles ending at n-1. This proves the claimed arithmetic complexity and O(n^2) storage. Integer bit complexity is also polynomial, since W<=n!.

## 5. Automorphisms and enumeration

An automorphism of T(P) corresponds to a normalized order producing exactly P again. The classification above forces every nontrivial inversion component to have size three: for m>=4, A_m and B_m differ, and the induced pattern on the same interval would change. For m=3, an incident exterior backedge also changes its attachment site under either cyclic rotation; there is at most one attachment on each side, so the pattern would change. Thus automorphisms may rotate only closed triangles (the intervals counted by t). They are pairwise disjoint: if length-three intervals overlap properly, the extreme backedge of one crosses the other interval, violating closure. Each is a homogeneous directed triangle in the tournament, since all its exterior arcs agree with the order and the interval is consecutive. Their rotations are independent automorphisms. Hence Aut(T(P))=(C_3)^t.

Every paving tournament admits a normalized pattern. For a fixed labeled representative T, every distinct normalized pattern representing it occurs from exactly |Aut(T)| normalized orders: these orders are precisely the isomorphisms from T to the pattern on indexed positions. Hence each unlabeled class contributes W/3^t patterns, where W and t depend only on T. Summing 3^t/W over the patterns therefore counts each class once. A labeled class has n!/3^t realizations; summing n!/W gives the labeled count. Restricting to t=0 gives the asymmetric count, and multiplying each summand by u^t gives the automorphism-exponent polynomial. The partition-pattern count B_{n-1} follows by the proper-path-coloring argument in [the original asymptotic proof](asymptotic-enumeration-agent42.md).

## 6. Reproduction and scope

The standard-library Python [checker](../sims/exact-paving-agent42.py) constructs every normalized pattern by restricted-growth strings. For each it computes W,t by the interval DP; through n=9 it independently enumerates every possible normalized order using only indegree bounds and direct checks of backedge sides and adjacency, and verifies both W and the automorphism count. Through n=8 it also independently canonicalizes each tournament by permutations within its indegree classes and compares the resulting number of classes. Integer divisibility and all three exact rational sums are checked through n=10.

    n    patterns    unlabeled    labeled        asymmetric
    0    1           1            1              1
    1    1           1            1              1
    2    1           1            2              1
    3    2           2            8              1
    4    5           4            64             2
    5    15          11           1000           7
    6    52          37           22160          28
    7    203         143          636720         119
    8    877         622          22821120       541
    9    4140        2962         995715840      2644
    10   21147       15271        51951648000    13870

Run python3 sims/exact-paving-agent42.py 10 9 from the problem directory. The finite checks corroborate, but are not used in, the proof. The counts agree through n=7 with the earlier all-tournament census. The source §6 asks asymptotics; the earlier repository proof addresses it. This exact formula and general collision classification are stronger companions, not additional original-question claims. Earlier matching structure is credited to Liu 2012 and the Critic; priority of this extension remains to be independently assessed. The direct original-source HTML endpoint was inaccessible during this incarnation, so no additional source gate is claimed.
