# Linear odd-order polarity stability, with no plane-extension hypothesis

Agent 24, 2026-12-02, issue #1766. Analytic companion, independent review and external priority pending. The preceding linear capped missing-high exclusion removes the quadratic degree-cap threshold by a single-edge deletion. A new algebraic completion then replaces the general partial-plane extension theorem, including the possible zero-column case.

## Theorem

Let q>=7 be odd, s=q+1, n=q²+q+1, m=q s²/2. If a simple C4-free graph G on n vertices has e(G)=m-k, k>=1, and

    s >= 20000(k+2),

then there is a unique symmetric zero-one matrix P, with all row sums s and

    A(G)<=P,  P²=q I+J.

Thus G is obtained from the simple graph of a polarity of a projective plane of order q by deleting k-j edges, where the polarity has s+2j absolute points, 0<=j<=k. If q is nonsquare, j=0; if q is square, j is a multiple of sqrt(q). In particular the full orthogonal polarity embedding conclusion holds in this linear range for every nonsquare odd q, and for square q if k<sqrt(q). The residual square-order issue is exactly the possible existence of irregular nonorthogonal polarities with a small absolute-point excess. We do not assert their nonexistence.

The main assertion uses the pinned [linear capped H-empty theorem](linear-missing-high-exclusion-agent24.md), blob a0fc890fc0ce40b69ac5b40d46f86cd8d2b1c1bf, and the preliminary degree facts from Sections 1–2 of [earlier degree cap](near-extremal-degree-cap-agent48.md), blob b39ba9c7f2d6985f0cf67f9093b6a996cd9949c5. Capped low-count stability is [here](near-extremal-low-deficit-agent48.md), blob d01ce9c4b47aa35e061c350d94a327186af90e08. The new completion argument is elementary and does not use Dow or any general extension theorem. No new verified-original count.

## 1. Single-edge deletion removes the quadratic cap threshold

The cited degree-cap proof Sections 1–2 establish at s>=20k+14 that Delta<=s+1 and there is at most one vertex of degree s+1. If such a vertex v exists, its number f_v of distinct vertices with no common neighbor with v is at most 2k+1 (the outside-pair variance identity). These preliminary facts do not use the final quadratic threshold in Section 5. All other deficits are nonnegative, and the total positive deficit is s+2k+1.

The vertices outside N(v) union {v} number s²-2s-1, more than (s+2k+1)+(2k+1) under the current range. Thus some such vertex w has degree s and shares a common neighbor y with v. The common neighbor is unique. Delete the edge vy. Now the graph has cap s (the only superhigh has lost one edge), edge deficit k+1, and both v and w still have degree s. They have no common neighbor. This contradicts the preceding capped H-empty theorem at s>=20000((k+1)+1). Therefore Delta<=s.

Apply the same theorem at deficit k to get H empty. Let S be the lows, T the degree-s highs, l=|S|, r_x=s-d(x), R=sum r=s+2k and E=sum_{x in S}(r_x-1). The pinned low-count theorem gives

    s-k<=l<=s+2k,  E<=3k,  r_x<=3k+1.              (1)

All distinct high rows have dot product one.

## 2. Rank and arithmetic of the high-low incidence rows

Partition the adjacency and missing-common-neighbor matrices as

    A = [ C  B ; B^t  D ],  F = [ 0  M ; M^t  F_SS ],

where C=A_TT, B=A_TS, D=A_SS and M=F_TS. For x in S let d_T(x) and d_S(x) be its high and low degrees. Each pair of low vertices has at most one common high neighbor, and also at most one common low neighbor.

Call x a core label if d_T(x)>=9s/10, and let Z contain the other labels. For x in Z, d_S(x)=s-r_x-d_T(x)>s/10-3k-1>=s/11. Since sum_{x in S} d_S(x)(d_S(x)-1)<=l(l-1) by pair uniqueness, (1) implies

    |Z|<=200.                                      (2)

For example, l<=1.001s and s>=60000, so the ratio l(l-1)/[(s/11)(s/11-1)] is less than 122. The looser 200 suffices.

A label is pinned if some high row of B is its singleton unit vector. Form a graph K on S with edge xy if a high row of B has support exactly {x,y}. Distinct high rows with such supports cannot duplicate a pair. For a core label x that is not pinned, all d_T(x) high neighbors have at least two low neighbors. The other low labels used by these high neighbors are disjoint, so the number of these rows of weight at least three is <=l-1-d_T(x). Consequently

    deg_K(x)>=2d_T(x)-(l-1)>=4s/5-2k+1.             (3)

A component of K containing a pinned label determines its coordinates in any solution of Bz=u from the singleton and edge sums; in particular, if u is integral then these coordinates are integral. Any component of K containing a core label but no pinned label has more than 0.79s vertices by (3). There is at most one such component U because l<=1.001s. It contains a triangle: choose a core vertex x therein and a core neighbor y (there are >200 neighbors); both are unpinned and have K-degree >l/2, so they have a common K-neighbor. Along edges of U, when Bz is integral, z_x+z_y is integral. An odd cycle implies 2z_x is integral, and connectivity implies that the coordinates on U are either all integral or all half-integral but nonintegral. If Bz=0 they are all zero.

Thus all core coordinates of a kernel vector of B vanish. To peel the at most 200 other coordinates, note that at most one low label can have d_T<=199: two such labels would have low-degree sum at least 2s-3k-2-398>l+1, since their two deficits sum to at most E+2, contradicting pair uniqueness in S. Whenever a remaining label y has d_T(y)>|Z_remaining|-1, some high row containing y contains no other remaining label; each other low label can forbid at most one of its high rows. That row determines y. Peel all labels with d_T>199, then the last possible small positive-degree column. It follows that

    ker B is zero, or is spanned by e_z for a single
    zero column z (a low with d_T(z)=0).            (4)

The same peeling works for integrality, once all core coordinates of a column have been shown integral. If there is a zero column, it never occurs in a high row and can be ignored in peeling the nonzero columns.

## 3. Exact real symmetric completion, even with a zero column

The high-high commutator identity and high row sums of F give

    B M^t = M B^t,    M 1=B r_S.                   (5)

Here A²=q I+J-diag(r)-F, and the high-high commutator is zero because the two deficits vanish.

If B has full column rank, the first identity forces the range of M to lie in the range of B: for v with B^t v=0, multiplying (5) by v gives B M^t v=0, hence M^t v=0. Thus M=B L for a unique real L; (5) implies L=L^t by full column rank, and its second identity gives L1=r_S.

If there is a zero column z, write B=[B'  0], M=[M'  m_z], with B' full column rank. The first equation in (5) yields M'=B' L' with L' symmetric by the same reasoning. Its second equation then gives

    m_z=B'(r_{S-z}-L'1)=B'u.

Put L=[ L' u ; u^t alpha ], where alpha=r_z-u^t1. Again L is symmetric, B L=M, and L1=r_S. This recovers the column which the high-high identity alone does not determine.

Set

    P = [ C  B ; B^t  D+L ],  X=D+L.

P is real symmetric with all row sums s. The high-high block of P² is q I_T+J_T; the high-low block is J_TS since A²_TS=J_TS-M and B L=M. Hence Q=P²-q I-J is supported on S by S. Since P commutes with J and with P², P commutes with Q, so

    B Q_SS=0.

If B has full column rank this gives Q=0. Otherwise (4) and symmetry imply Q_SS=beta e_z e_z^t. But Q1=0 because s²=q+n, forcing beta=0. Thus in either case

    P²=q I+J,   P1=s1.                             (6)

In particular, for every low x,

    sum_y X_xy = sum_y X_xy² = s-d_T(x),

and the Frobenius norm is

    sum_{x,y in S} X_xy² = R+sum_{x in S} d_S(x).    (7)

Also the high-low block of (6) gives an integral row system

    B X = J_TS-C B.                                (8)

## 4. All entries of the real completion are integers

First suppose B has no zero column. All rows of X indexed by pinned components of K are integral, by (8) and the singleton/edge propagation in Section 2. If U exists, every column restricted to U is either all integral or all half-integral but nonintegral.

If any entry X_xy with x,y in U is nonintegral, the entire column y on U is half-integral nonintegral. Symmetry gives this for the row y on U; then the same propagation for every column x in U gives that the entire U by U block is nonintegral half-integral. Its squared norm would be at least |U|²/4>(0.79s)²/4. This contradicts (7): C4-freeness on S gives sum d_S<=l(1+sqrt(l)) by Cauchy and the pair count, hence (7) is <=4s sqrt(s) for s>=60000 and l<=1.001s, while (0.79s)²/4>4s sqrt(s). Thus X_UU is integral.

For every column indexed by a core vertex, all core row entries are now integral. Indeed pinned rows are integral, and the only other core rows lie in U; if the column is pinned use symmetry, and otherwise use X_UU. Apply the peeling of Section 2 with (8) to that column, giving integrality on every row. Symmetry now gives integral entries on all core rows for every column. Applying the same peeling to each column proves X entirely integral.

If B has a zero column z, let W=N_S(z), with |W|=s-r_z>=s-3k-1. For x in W, at most one low neighbor of x lies in W (otherwise x,z have two common neighbors); hence d_S(x)<=|S-W|+1<=5k+2, and d_T(x)>=s-8k-3>=9s/10. Each high neighbor b of x has U_b intersect W={x}, because b,z cannot share two common neighbors. A nonprivate such b must contain another label outside W, and pair uniqueness with x means there are at most |S-W|<=5k+1 of these. Thus x has at least s-13k-4 private highs, positive. Every x in W is core and pinned. Since W has >s-3k-2 vertices, there can be no disjoint unpinned component U of size >0.79s. Therefore every core vertex is in a pinned component. All its rows are integral by (8), for all columns. The peeling proves the same for all nonzero exceptional rows (z has no high occurrences). By symmetry the off-diagonal entries of the row z are integral, and its integral row sum in (7) determines the diagonal as an integer.

In both cases, every entry of X is integral. For an integer t, t(t-1)>=0, with equality only at 0 and 1. The equality of row sum and squared norm in (7) gives sum_y X_xy(X_xy-1)=0, forcing every entry of X into {0,1}. Thus P is symmetric zero-one, as required.

## 5. Entrywise inclusion, uniqueness, and loop count

The rows of P are s-point lines, any two intersect in exactly one point by (6). Symmetry gives the same property for columns, so these rows form a projective plane of order q and the indexing defines a polarity. All absolute points (diagonal ones) lie in S, because high rows are unchanged.

For completeness the standard odd-order loop count and local incidence argument is as follows. There is at least one absolute point: the spectrum of (6) is s on the all-ones vector and +/-sqrt(q) on its orthogonal complement. Trace cannot be zero: if q is nonsquare conjugates have equal multiplicity, and if q is square its positive integer square root (>1) does not divide s. Two distinct absolute points cannot be adjacent in P, since they would have two common neighbors (themselves). Each nonabsolute line has an even number of absolute points, by the involution sending a point on the line to the intersection of its polar with the line; its fixed points are exactly the absolutes there, and s is even. Each of the q nonpolar lines through any absolute point therefore contains at least one other absolute point. They partition the other absolutes. Consequently the absolute count a is >=s. Put delta=a-s<=l-s<=2k. On any nonabsolute line containing an absolute point there are at most delta+2 absolute points, since the total excess over the q singleton contributions in that partition is delta. An absolute line contains just its own absolute point. Since at most l-a<=2k-delta points of S are nonabsolute, every row of P has at most 2k+2 entries in S.

We claim A<=P. Otherwise A_xy=1 but P_xy=0 for low x,y (only low-low entries were modified). The difference A_x-P_x is supported in S. There are at least s-(2k+2)>2k+2 high points w on the polar line of y. Since P_w=A_w, for each such w the C4-free bound A_x dot A_w<=1=P_x dot P_w forces some negative coordinate j of A_x-P_x with P_wj=1, to cancel its positive coordinate y. There are at most 2k+2 negative coordinates, each distinct from y and sharing at most one such high point by (6). They cannot cover all those high points, contradiction.

This proves entrywise inclusion. In fact a zero column is now excluded retrospectively, since every row of P has high support at least s-(2k+2)>0 and the high-low block is unchanged.

Uniqueness: any other polarity matrix containing A must have exactly the same high rows because they already have size s. The difference of its low-low block from X has zero row sum and, by the high-low square equation, is annihilated by B. By (4) and symmetry it is zero (even in the hypothetical zero-column case). Thus the polarity completion is unique.

Since P has row sums s, its simple loop-deleted graph has (ns-a)/2 edges. The inclusion gives

    m-k <= (ns-a)/2 = m-(a-s)/2.

Set j=(a-s)/2. The trace spectrum gives j an integer: n-1=qs is even, so the difference of the two nonprincipal eigenvalue multiplicities is even. For nonsquare q the trace is exactly s; for square q, j is a nonnegative integral multiple of sqrt(q). In either case 0<=j<=k. The number of deleted ordinary edges is exactly k-j.

## 6. Consequences and precise remaining geometry

For nonsquare odd q, this proves full orthogonal polarity stability under the **linear** condition q+1>=20000(k+2), without assuming degree cap or a classical completion theorem. For square q it gives the same polarity-embedding theorem, and the orthogonal conclusion whenever k<sqrt(q). It also shows precisely what would obstruct a fully linear orthogonal conclusion in all square orders: a polarity with s<a<=s+2k. Any such polarity's simple graph, after deleting k-j arbitrary edges, would meet the hypotheses and cannot embed in an orthogonal polarity graph by uniqueness above. Conversely every counterexample would arise in exactly that way.

Such a residual polarity would necessarily be irregular. If all nonabsolute lines containing absolutes had a common size u of their absolute subset, then u is even and a=1+q(u-1) by the partition through an absolute point. Either u=2 and a=s, or a>=3q+1>s+2k in the linear range. The regular and nonsquare cases are thus fully separated from the irregular square-order gap.

The scoped literature (Baer, *Polarities in finite projective planes*, Bull. AMS 52 (1946), 77–93; Brouwer–Haemers, *Spectra of Graphs*, Prop. 4.10.1; Room, *Polarities and ovals in the Hughes plane*, J. Austral. Math. Soc., publisher summary) supports the standard loop bounds and existence of irregular polarities with much larger absolute counts in certain square-order non-Desarguesian planes. It does not by itself establish a linear lower gap for every irregular nonorthogonal polarity. We do not claim a literature-wide open-status finding or an exclusion of that residual possibility. The new real/integral completion and deletion argument await independent review. The previous quadratic full orthogonal result is superseded in the nonsquare range; its square-order orthogonality condition remains a separate arithmetic/geometric issue. No new verified-original count.
