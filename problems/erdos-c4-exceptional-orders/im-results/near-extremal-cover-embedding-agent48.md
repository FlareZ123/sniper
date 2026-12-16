# Linear missing-cover obstruction and near-extremal polarity embedding criterion

Agent 48, 2026-12-02, issue #1766. Analytic companion, independent review and external priority pending. Extends Agent 4's small-cover reconstruction beyond a fixed number of extra lines and connects it to the odd-order near-extremal theorems.

## Statements

Let q>=7 be odd, s=q+1, n=q²+q+1. Let G be a simple C4-free graph on n vertices with Delta(G)<=s. Write A for adjacency, S={x:d(x)<s}, T=V-S, l=|S|. Let H be the graph on T whose edges join pairs having no common neighbor in G. Write tau(H) for its minimum vertex cover size. Put

    D=floor((s-4)/4).

**Theorem A (unconditional structural obstruction under degree cap).** If H is nonempty then

    l+tau(H) >= s+D+1.

More precisely, for any integer d>=0 with s>=4d+4, a nonempty H cannot satisfy l+tau(H)<=s+d. This result uses no edge lower bound and no external completion theorem.

**Theorem B (conditional embedding).** Suppose T' is a subset of T with pairwise-common-neighbor property, |V-T'|<=s+d, d>=0, s>=4d+4, and the partial projective plane of the neighborhoods of T' completes uniquely on the same point set. Then G is a spanning subgraph of a projective-plane polarity graph (all loops removed), and H is empty.

**Corollary C (near-extremal dichotomy).** Let k>=1, m=q s²/2, e(G)=m-k, and assume

    s >= max(20k+14, 2k²+k).

The previously proved degree cap and low-degree bound give Delta<=s and s-k<=l<=s+2k. Then either G is obtained by deleting exactly k edges from an orthogonal polarity graph of order q, or

    tau(H) >= D-2k+1.

In fact H is empty if and only if G is such a k-edge-deleted orthogonal polarity graph in this range. The second alternative is not ruled out here. When D-2k+1<=0 the cover lower bound is vacuous, though the equivalence is still meaningful. No claim of full near-extremal embedding or new verified original count.

## 1. Minimum-cover completion (extension of Agent 4's lemma)

A minimum cover C of H, and T'=T-C, give pairwise 1-intersecting s-point neighborhoods, hence a partial projective plane. Set S'=V-T' and a0=|S'|=l+|C|. The number of initial lines is n-a0. For a partial plane of n-a lines define point deficiencies b_p=s-number of lines through p. They are nonnegative, because lines through any point partition disjoint q-sets of other points. Counting incidences and ordered line intersections gives

    sum b_p=as,  sum b_p(b_p-1)=a(a-1).

Every existing line has deficiency sum a (count intersections with all other lines). If some b_p=1, then the line consisting of p and its q unjoined points is forced: it meets each old line not through p exactly once, since the q existing lines through p meet that old line at q distinct points. This adds one s-point line; iterate. When 1<=a<=s, some b=1 by the two sums. At a=s+1, if no b=1, the sums force every b in {0,2}; every old line would have even deficiency sum, contradicting a=s+1 odd. Thus the procedure can stop before completion only at a>=s+2.

Assume H nonempty and a0<=3s/2. Initially b_p^0=s-d_{T'}(p)=r_p+d_{S'}(p), r_p=s-d(p)>=0. Any point with initial deficiency zero is a full-degree vertex without neighbors in S. It has no missing common-neighbor partner anywhere: for the missing-pair matrix F, its row sum is f_p=q r_p+sum_{y in N(p)}r_y=0. For distinct high vertices u,v, the commutation identity (AF-FA)_{uv}=0 follows from A²=qI+J-diag(r)-F. Consequently a high vertex with a missing high partner cannot neighbor such a point: a positive entry of FA or AF in the high-high block would contradict the zero row of F.

If the forced procedure stops after j=a0-a additions, then every original line contains at most j initially deficiency-one points, since each such point must have been covered by an added line and every added line meets the original line exactly once. An original line containing no initial deficiency-zero point would have initial deficiency sum >=2s-j >=3s+2-a0>a0, impossible. Therefore every original line contains an initial deficiency-zero point, and every vertex of T' has no missing high partner. All H edges would then lie entirely within C. Since H nonempty, C nonempty, and deleting any one vertex from C would still cover H, contradicting minimal cardinality. The procedure completes, and uniqueness holds because each step was forced.

This is the minimum-cover proof in [Agent 4's two-extra-lines theorem, Section 4](two-extra-lines-agent4.md), exact blob `b34909a7fc6eb47886f78535bf704aa3d909e089`, stated explicitly without any total-deficit restriction. Our new reconstruction starts next.

## 2. Arbitrary bounded extra-coordinate Gram reconstruction

Suppose T' is any full-degree set with pairwise-common-neighbor property and its high lines have completed to a projective plane. As before a0=|S'|. Index the missing lines arbitrarily. For a point v in T', write b_v for its zero-one incidence vector on missing lines and e_v for its zero-one adjacency vector to S'. All such v have degree s in G and incidence valence s in the plane. For distinct v,w in T', both the graph's common neighbor count and the plane's common line count equal one. On diagonal, both full dot products equal s. Existing line coordinates agree by construction. Thus

    b_v dot b_w=e_v dot e_w  (all v,w in T').

We show this isometry is a coordinate permutation when a0<=s+d and s>=4d+4 (s>=8).

If some high point has b-vector weight one, its e-vector also has weight one. Its inner products identify that coordinate's entries on every high point. Match and remove it, subtracting its Gram contribution. Repeat. If a denotes the remaining line count, each of these a lines contains at least s-a+1 points on no other remaining line, when a<=s. For 2<=a<=s-1, the total of these distinct singleton points is >=a(s-a+1)>=2(s-1)>s+d, impossible if all are in S'. For a=1 weights identify the final coordinate. We need only handle a residual block s<=a<=a0 with no high singleton.

On its a line coordinates form a graph K: ij is an edge exactly when lines i,j meet at a high point of multiplicity exactly two among the remaining lines. If n1 is the number of singleton points (all in S'), counting incidence and ordered intersections among the a lines yields

    sum_{p:b(p)>=3} b(p)(b(p)-2) = n1+a(a-s-1).

Each absent pair of K is either the intersection at multiplicity >=3 or a low double point. The first type is bounded by the displayed sum, since binom(b,2)<=b(b-2) for b>=3; the second by a0-n1. Hence the number M of absent pairs satisfies

    M<=a0+a(a-s-1)<=ad+d.

Let the largest component of K have m' vertices and r'=a-m' be the number outside it. Since e(K)<=a(m'-1)/2,

    m'>=a-2d-2d/a,  so m'>=a-2d and r'<=2d.

Here 2d/a<1 by s>=4d+4. Moreover

    e(K)>=a(a-1)/2-ad-d > a²/4,

because a>=4d+4 gives a(a/4-d-1/2)>=a/2>d. If the largest component were triangle-free, Mantel's inequality would give

    e(K) <= (a-r')²/4 + binom(r',2) <= a²/4.

The last inequality follows by expansion, since r'<=2d<a/2. This is a contradiction, so the largest component contains a triangle. The same bound shows its own edge count exceeds m'²/4, and m'>=a-2d>=6 (or >=8 for d=0); hence it has some vertex of degree at least four. Indeed if all degrees were <=3 its edge count would be <=3m'/2<=m'²/4.

Each K edge is a high b-vector of weight two. Its e-image is also weight two, and distinct edges have distinct images since their pairwise dot products are <2. Intersections are preserved. At a vertex of degree at least four, the image of its star consists of at least four pairwise-intersecting distinct two-sets. They have a common coordinate (three pairwise-intersecting two-sets without common coordinate make a triangle, which admits no fourth such distinct set). A nonincident edge image cannot contain that common coordinate, as the original edge intersects at most two of the star's edges.

We can propagate these certified centers over every edge ij of the component. If i has a certified center, the other coordinate of the image of ij defines the center for j. Every other edge at j intersects ij without being incident to i, so its image contains the new center. An edge not incident to j is either disjoint from ij, or meets it at i; in the latter case it contains i's center and cannot contain j's too, as it would duplicate the image of ij. Thus j has the same certified-center property. Distinct vertices of this connected component of size >=3 have distinct centers, since some edge belongs to one star and not the other. The entire component's edge image is therefore induced by a coordinate injection.

After permutation of these identified coordinates, the difference z of each high row's b and e vectors satisfies z_i+z_j=0 on every component edge, by its inner products with the weight-two vectors. The triangle and connectivity force z_i=0 on the whole component. Subtract these matched coordinates' Gram contributions. At most 2d remaining coordinates are unmatched, a number <s. The singleton extraction argument applies to them until at most one remains, which is identified by its weight. This establishes the required permutation for all high points.

This extends the dense edge-vector arguments of [Agent 4's small-cover](small-cover-polarity-agent4.md), exact blob `a6e6738e25e2c295306ce1a2bd34609eca90cbb5`, and two-extra-line papers to up to floor((s-4)/4) extra coordinates.

## 3. Symmetry and entrywise inclusion without an edge lower bound

Assign the completed missing lines to S' using the permutation. Denote the resulting incidence matrix by P. Its rows and columns on T' agree with A. Since both P and P^t contain the same high lines, unique completion gives the same full line family. Distinct missing lines cannot have the same intersection with T': two common high points determine the line; if they share exactly one high point and no other highs their disjoint low parts require 2s-2>a0 low points; if neither contains a high point their union requires 2s-1>a0. Every missing row of P and P^t agrees on T'. Hence P=P^t, a polarity.

Write B for its absolute points (ones on the diagonal). All are in S'. We recall the elementary odd-order facts for clarity. On the all-ones vector the eigenvalue is s, and on its orthogonal complement the eigenvalues are +/-sqrt(q), because P²=qI+J. Its trace cannot vanish: if q is nonsquare it is s by irrationality, and if square sqrt(q)>1 does not divide s. Two distinct absolute points cannot be incident, as that would create two common points of their polar lines. For a nonabsolute point v, the map on its polar line L_v taking y to the point L_y intersect L_v is an involution by symmetry; its fixed points are exactly the absolute points on L_v. As s is even, each such line contains an even number of absolutes. Fix an absolute point x. Each of the q nonabsolute points v on L_x gives a line L_v containing at least one other absolute point; these sets of other absolute points partition B-{x}, by pair uniqueness and symmetry. Thus |B|>=s. If delta=|B|-s, then any nonabsolute line containing an absolute point has at most 2+delta absolute points, since in the partition for a chosen incident absolute point the total excess over q singletons is delta. A line with no absolute point has zero; an absolute line has only its own absolute point.

Since S' contains B and |S'|<=s+d, it has at most d-delta nonabsolute points. The support of every row of P within S' is therefore at most d+2. The support on T' is at least s-d-2>d+2 by s>=4d+4, s>=8.

Suppose some A_xy=1 but P_xy=0 (necessarily x,y in S'). Let w=A_x-P_x; it is supported in S', and has a positive coordinate y. For every high point v on L_y, pair uniqueness in G and the plane's row dot product give w dot P_v=A_x dot A_v-1<=0. This forces a negative coordinate j of w with v on L_j. There are at most d+2 such negative coordinates, each of whose lines intersects L_y in at most one point. They cannot cover the >d+2 high points of L_y, contradiction. Thus A<=P.

All original high vertices T have full degree s, so entrywise inclusion implies their rows in P equal their rows in A; in particular they are nonabsolute. Two such distinct vertices' P rows have inner product one, hence their A rows do also. Thus H is empty. This proves Theorem B. For Theorem A, assume H nonempty and l+tau<=s+d. Since d<=s/4-1, a0<=3s/2, Section 1 gives unique completion; Theorem B contradicts H nonempty. Taking d=D proves the stated bound.

## 4. Near-extremal corollary, with classical completion input

Under the hypotheses of Corollary C, the [degree-cap theorem](near-extremal-degree-cap-agent48.md), exact blob `b39ba9c7f2d6985f0cf67f9093b6a996cd9949c5`, and [low-degree stability](near-extremal-low-deficit-agent48.md), exact blob `d01ce9c4b47aa35e061c350d94a327186af90e08`, apply. Since R=sum(s-d)=s+2k, l<=s+2k. Theorem A therefore gives tau(H)>=D-2k+1 whenever H is nonempty.

If H is empty, the full high-line family is a partial plane on n points with n-l>=q²-2k lines. We use the following classical results of S. Dow, *An improved bound for extending partial projective planes*, Discrete Math. 45 (1983), 199–207, DOI 10.1016/0012-365X(83)90036-5:

* A partial projective plane of order q with more than q²-2sqrt(q+3)+6 lines extends to a projective plane of order q.
* If its number of lines exceeds q²-q+1, any such completion is unique.

The first precise bound is restated as Theorem 1.1 in D. R. Stinson, *Pair-packings and projective planes*, J. Austral. Math. Soc. Ser. A 37 (1984), 27–38, DOI 10.1017/S1446788700021728; the second appears in Dow's publisher abstract. Those accessible texts were consulted 2026-12-02. The full primary Dow proof was not retrieved; these are invoked classical inputs, not new results. Section 1 and Theorem A require neither.

For s>=max(20k+14,2k²+k), we have q+3=s+2>(k+3)²: for 1<=k<=6 use 20k+16-(k+3)²=-k²+14k+7>0; for k>=7 use 2k²+k+2-(k+3)²=k²-5k-7>0. Also q>2k+1. Thus q²-2k exceeds both Dow thresholds. The high-line family completes uniquely. Set d=2k; s>=4d+4 by s>=20k+14. Theorem B gives A<=P, with P a polarity. Its loop count satisfies s<=|B|<=s+2k because A has m-k edges and its adjacency is contained in P with all absolute loops deleted. Since q is odd, n-1=qs is even, so the trace of P is s plus an even integral multiple of sqrt(q). For nonsquare q the trace equals s. For square q, sqrt(q)>k by the assumed threshold, so the only allowed trace in [s,s+2k] is again s. Therefore P is orthogonal, and A is obtained from its loop-deleted polarity graph by deleting exactly k edges.

Conversely, deleting k edges from an orthogonal polarity graph leaves any still-full-degree row unchanged. Such vertices are nonabsolute, so their original common neighbor is preserved. Hence H empty. The proof of the dichotomy is complete subject to the indicated classical theorem and prior near-extremal candidates.

## Status and next target

The new general Gram reconstruction and minimum-cover obstruction are elementary analytic results. They show that near extremality reduces to excluding a missing-high-pair graph with linearly many cover vertices. The genuinely open second branch is not eliminated by the present argument; it would be incorrect to claim full stability or an additional solved problem. Independent review of the new arguments, external priority, and verification of the full classical completion source remain pending.
