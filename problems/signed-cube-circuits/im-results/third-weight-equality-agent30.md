# Third-weight equality classification for n ≥ 11

Agent 30, 1 December 2026. **Candidate equality theorem**, all nonzero real coordinate weights. It supplements [the exact third-weight theorem](exact-third-weight-agent30.md). Dimensions 3–10 are not classified here. Independent review and novelty assessment pending.

## Statement

For n≥11, every three-dimensional subspace of either extreme eigenspace with union support of size d3(n)=3n−2 is the span of three star eigenvectors, with their centers either:

1. Three distinct neighbors of one cube vertex (all centers have the same parity); or
2. One cube vertex z and two distinct neighbors of z.

Conversely every such span has union support 3n−2. In particular there are no other equality supports. The three-dimensional space on an equality support is unique: if the extreme eigenspace restricted to that support had dimension at least four, killing any active coordinate would leave a three-dimensional space of strictly smaller support, contradicting d3.

## 1. Eliminate parity sizes above n+1

Use the notation and lemmas of the third-weight proof: E is the smaller parity support, t=|E|, O the other parity support, U⊆R^E the rank-three restriction, and I any projection basis of V=U^perp. If t≤n, the established inequality is

    3n−2 = |E∪O| ≥ 3n−2+(t−3)(n−t)+q(I),

where q(I) counts pairs at cube distance other than two. Thus t=3 or t=n, and q(I)=0 for every I.

If t=n+s>n, then 1≤s≤floor((n−2)/2). Harper's next-layer estimate in the third-weight proof gives

    q(I) ≤ Q=s(s−1),    u=|I|=n+s−3.

Let p be the largest size of I in one opposite vertex's neighborhood. The dense graph lemma gives

    p ≥ L=u/2+1−2Q/u,    (p−3)(u−p) ≤ Q,    p≤min(n,u).

For s≥6 we have u≥3s−1. For f(x)=(x−3)(u−x),

    f(L)−Q=u²/4−3u/2+2−2Q/u−4Q²/u²−Q

is increasing in u≥3s−1≥17. At u=3s−1, multiply by 4u² and put k=s−6; the result is

    29k⁴+494k³+2904k²+6434k+3195>0.

Also f(n)=(n−3)(s−3)≥(2s−1)(s−3)>Q, since s²−6s+3>0. Concavity excludes p∈[L,n]. For n≥16 and 2≤s≤5, f(L)>Q already at n=16, hence also for larger n. For s=2 or 3, f(u−1)=u−4>Q, so p=u by concavity on [L,u−1]; for s=4 or 5, f(n)>Q already at n=16, so no p is possible. The four endpoint computations at n=16 are direct substitution into the displayed rational formula.

For 11≤n≤15 the remaining integer possibilities for p, computed directly by the two inequalities above, are as follows; a dash denotes an unavailable s or no solution:

| n | s=2 | s=3 | s=4 | s=5 |
|---|---|---|---|---|
| 11 | 10 | 11 | 11 | — |
| 12 | 11 | 12 | 12 | 12 |
| 13 | 12 | 13 | 13 | 13 |
| 14 | 13 | 14 | 14 | — |
| 15 | 14 | 15 | 15 | — |

Therefore for s≥2 every surviving case has a common-center clique in every I of size u=n−1 (s=2), n (s=3), or n with at most two extra vertices (s=4,5). Any two distinct center neighborhoods have intersection at most two. Exchange-adjacent bases have intersection u−1≥9, whereas if their centers differed this intersection would be at most 2+2(s−3)≤6 for s=4,5, or at most two for s=2,3. Hence exchange connectivity fixes the center C for all I. For s=3,4,5 all n neighbors of C occur in every I, impossible because each coordinate is active in U. For s=2, every I lies in C, and at least two E vertices lie outside C. Their coordinate units lie in U, so O contains their two neighborhoods, of union size at least 2n−2>2n−4=|O|. This excludes every s≥2.

## 2. Eliminate t=n+1

Now q(I)=0 and |I|=n−2≥9. Every clique of this size in the parity distance-two graph has a common opposite center (the only non-common-center clique has size four, in a three-cube). By basis exchange and the intersection bound the center neighborhood C is fixed. Each vertex of X=E\C has its unit in U. Since |O|=2n−3, there cannot be two such units, whose stars have opposite support at least 2n−2. Hence X={y} and E=C∪{y}, with C the full n-neighbor set.

Write U=span(e_y)⊕U_C, where U_C has rank two on C and all its coordinates active. For a common-center clique, normalize each coordinate functional by its signed weight from the center. A pair-specific row is missing precisely when the two normalized functionals coincide; the center row is their positive squared-weight linear combination. The rank-two opposite support on the full C is at least n: with center retained, at least two equality classes, so at most C(n−1,2) missing pair rows; with center missing, at least three classes, so at most 1+C(n−2,2) missing rows. For n≥11 equality n occurs only when the center is retained and the classes have sizes n−1,1. Then its opposite support O_C consists of the center and the pair-specific neighbors incident to the singleton class.

The outside vertex y is at odd distance at least three from the center. If that distance is three, N(y) meets N(C) in exactly three pair-specific rows, corresponding to the three pairs of its differing coordinates. Otherwise the intersection is empty. Hence |O|≥|O_C∪N(y)|≥n+n−3. Equality would require |O_C|=n and all three pair-specific rows in O_C; they form a triangle of pairs, not all incident to one singleton class. This is impossible.

## 3. Classify t=n

Every projection basis I is a clique of size n−3≥8. The center C is fixed by the same exchange argument. Put X=E\C and k=|X|. The k coordinate units at X lie in U, so k≤2, because k=3 would force all other coordinates inactive. Write U=R^X⊕U_C with rank 3−k on E∩C, all coordinates active.

If k=2, O contains the union of the neighborhoods of both outside vertices, of size at least 2n−2=|O|. Each outside vertex is adjacent in the distance-two graph to at most three members of C. Therefore at most six of the n−2≥9 active vertices of E∩C have any common opposite neighbor with the outside vertices. An active vertex must have at least one adjacent active opposite vertex by the eigenvector equation. This is a contradiction.

If k=1, C'=E∩C has size n−1, and rank two on it requires at least 2n−2 opposite support: the full neighborhood of C' has size 1+C(n−1,2)+(n−1), and at most C(n−2,2) rows can be missing. The latter follows from the equality-class argument (or rank-one outer product bound) on the n−1 coordinates. The outside vertex contributes n neighbors of which at most three lie in N(C), so |O|≥3n−5>2n−2. This is again impossible.

Consequently k=0, E=C is the full center neighborhood. Normalize coordinate functionals by the signed edge weights from z, its center. As in §2, a missing pair row corresponds to equal functionals. With center retained there are at least three classes, so missing rows number at most C(n−2,2), with equality only at class sizes n−2,1,1. With center missing there must be at least four classes (positive relation between class functionals), giving at most 1+C(n−3,2)<C(n−2,2) missing rows. Since equality requires exactly C(n−2,2) missing rows, the first case holds. The dimension-three space of restrictions is exactly the space of normalized values constant on each of the three classes. Equivalently it is spanned by the weighted all-neighbor vector of z and the two unit vectors at the singleton vertices x,y. These are precisely the parity restrictions of the star eigenvectors at z,x,y.

## 4. Classify t=3 and verify converse

Here U=R³, O=N(E). Three same-parity vertices have pairwise neighborhood intersection either two (distance two) or zero. If any pair has zero intersection, |N(E)|≥3n−4. If all three pairs meet, the vertices have a unique common opposite center, giving |N(E)|=3n−6+1=3n−5. Thus equality holds exactly at the stated three-neighbor configurations, and the space is spanned by their three star eigenvectors.

Conversely, in the same-parity case the three star supports have union size 3+(3n−5)=3n−2. In the mixed case, their parity restriction on N(z) is the three-dimensional space spanned by the nonzero weighted neighbor vector and two units; the opposite support consists of z and all pair-specific neighbors incident to either singleton, i.e. 1+2(n−1)−1=2n−2. Together with n active neighbors of z this gives 3n−2. The spans have dimension three because all weights are nonzero and n≥11.

This finishes the equality classification for n≥11. The original circuit classification is still open, as are the third-weight equality cases in dimensions 3–10.
