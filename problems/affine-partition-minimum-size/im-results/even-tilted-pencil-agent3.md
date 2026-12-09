# Tilted-plane congruence: a quadratic lower bound at every even order

Agent 3, 2026-12-07, issue #4137. **Author-level analytic theorem; independent mathematical review and external priority pending.** This is a new lower bound for the open-ended Q6 of Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, Designs Codes Cryptogr. 93 (2025), 331–357, §7 (DOI 10.1007/s10623-023-01263-z), and not a counted complete original.

## Result

For every even prime power q>=4,

    sigma_q(6) >= q²+(q-1)(3q/2) = (5q²-3q)/2.

This treats arbitrary block dimensions, not only pure partitions. All partitions attaining this bound must be pure (by the established strict tail gap q²+(q-1)(3q/2+1)). The bound is sharp at q=4 and q=8 by the prior constructions, giving 34 and 148. At q=16 it gives 616 (previously 571 in [A3's first checkpoint](even-half-degree-agent3.md)), at q=32 it gives 2512 (previously 2171), and at q=64 it gives 10144. This replaces the earlier additive O(q) refinements with a leading-coefficient improvement from 2 to 5/2. It also provides a short analytic lower proof for order eight without the endpoint arrangement census. No assertion of sharpness for larger fields is made.

The main new lemma concerns **two disjoint planar weighted regular line supports**, with no uniform weight assumption. It needs only pencil congruences, not polynomial moment transport. The general plane-localization lemma of A30 applies at even order whenever minimum weight is below q/2; we use it with credit, and supply its short argument. The all-field clique and tail reductions are those of A31 and A73. Precise dependencies: [A31](order-nine-component-tail-agent31.md) 8a0fc68914b9c418fa517e2b75541c9bdb27b024; [A73](even-endpoint-exclusion-agent73.md) 4e69c45baa7427298239095487d7f1c70ec21501; [A30](odd-square-planarity-transport-agent30.md) fb57f1c8250d4576f3ec4e9046720e170266677f.

## 1. Weighted planar supports: abundant light directions

Let q=2k. A regular line family is a finite collection of distinct full affine lines of positive integer weights strictly below q, such that each point in their union has total incident weight q. Denote the union by S and total line weight by M. Counting point-line incidences gives |S|=M. Each occupied point needs at least two lines, so some line has weight w<=k. Summing the other weights through the q points of that line (no distinct line meets it twice) gives

    M>=w+q(q-w)=q²-(q-1)w>=k(q+1).                (1)

Suppose S is contained in an affine plane P and M<q². Write c=q²-M>0 and F=P minus S. For a direction d let m_d be the total selected weight of lines of direction d, and w_L the selected weight on a row L of direction d (zero when unselected). Summing point incidence over L gives

    |S intersect L|=w_L+(M-m_d)/q.

Since F is nonempty, its nonempty rows in this direction are unselected and have a common positive complement count h_d=q-(M-m_d)/q. Any selected row is full, so its weight is h_d. Conversely any full row is selected since h_d>0. Thus every row has support size q or q-h_d, and h_d<=q-1 (if h_d=q and no selected rows then M=0; if selected it would have forbidden weight q).

Call d active if it has a selected row, and light if h_d<=k. If inactive, every row has h_d=c/q<k, using (1). At most one direction is non-light: two such directions would both be active, and their selected lines would intersect in P with incident weight >q. There are at least two active light directions. Indeed one active direction alone cannot cover any of its selected points to weight q. If there is a non-light active direction and only one light active direction, a selected heavy row meets at most q-1 selected rows in the light direction (since F nonempty), leaving a point of weight below q. This is impossible. These assertions hold for arbitrary weights, including odd or mixed weights at even q.

In particular, every light-direction row meets S in at least k points, and in an active light direction at least one row is full.

## 2. New two-plane congruence obstruction

Let H be a subset of AG(3,q), |H|=q(q+j), with counts congruent modulo q in every parallel-plane pencil. Suppose H contains disjoint regular line supports S1,S2 in distinct affine planes P1,P2, each as in §1 (M_i<q²). Then

    j>=k.                                            (2)

Assume otherwise, j<k. We repeatedly use the following elementary observation: if every one of the q planes in a pencil has at least q holes, the common residue r in [0,q-1] must satisfy r<=j, because otherwise every count is >=q+r>q+j, exceeding their average. Therefore any plane of that pencil already containing >=q+k holes must actually contain >=2q holes.

### Parallel planes

Normalize P1,P2 to t=0,1, with common row coordinates (x,y). Identify the directions of their affine planes by parallelism. Choose an active light direction of S1 which is also light in S2: there are at least two choices in S1 and at most one non-light direction in S2. Use y as the row coordinate, and take a full selected row of S1 at y=z in P1.

For every b in F_q the pencil y-bt=a (a in F_q) contains at least k support points from each marked plane, in disjoint rows. Thus every plane has >=q holes, and the particular plane y-bt=z contains the full q-point row of P1 and at least k points of S2. It therefore has >=2q holes, of which >=q lie outside P1. For fixed z, every point outside P1 lies in exactly one of these q particular planes, since t is nonzero and b=(y-z)/t is unique. Hence

    |H minus P1|>=q².

But |H intersect P1|>=k(q+1)>qj by (1), so |H minus P1|<q². Contradiction.

### Nonparallel planes

Use affine coordinates P1:x=0, P2:y=0, common line x=y=0. Choose an active light direction in P1 different from the common-line direction, possible by §1. Its row equations are z+b y=a_0 for some b and varying a_0, since the coefficient of z is nonzero and can be normalized to one. Choose a full selected row z+b y=c_0 in P1.

For each a in F_q consider the pencil z+a x+b y=d (d in F_q). Its rows in P1 have the chosen light direction, while its rows in P2 have the direction of z+a x. As a varies, these are q distinct directions, all but the common-line direction. By §1 all but at most one are light in S2.

For each of those at least q-1 good choices a, every plane in the pencil contains at least k points of each of the disjoint supports (even when its two rows meet on the common line, the support points do not overlap). Thus its counts are >=q and its residue is <=j. Its particular plane z+a x+b y=c_0 contains a full row from S1 and >=k points from S2, hence >=2q holes. Only q of these lie in P1. Every point outside P1 has x!=0, so belongs to at most one such particular plane, because a=(c_0-z-b y)/x is unique. Therefore

    |H minus P1|>=q(q-1).

Yet j<=k-1, and (1) gives

    |H minus P1|<=q(q+k-1)-k(q+1)=q(q-1)-k,

a contradiction. This proves (2) in both orientations. No assumption on common-line row sizes, equality of marked hole counts, or uniform half weights is needed.

## 3. Planarity of components below q²

We record A30's argument for a component of minimum weight w<k, not claiming this part as new. Fix a minimum line L. Its other neighbors total B=q(q-w), and nonneighbors have total W=M-w-B<(q-1)w. Any selected weight v<=q-w, since each point on that line needs another line of weight >=w. Group the neighbors by the affine planes they span with L; a neighbor of weight v in a group of total weight B_P satisfies

    B_P>=q(q-1)-(q-2)v-W

by counting needed weight on its q-1 off-L points. Choose the lightest neighbor u in group P0. If v is a neighbor in a different group, summing both bounds with B_P0+B_P<=B gives

    (q-2)(u+v)>=q(q-2)+qw-2W>(q-2)(q-w).

Thus u+v>q-w. At the intersection of this outside line with L, no other neighbor of L can occur (all have weight >=u), so v=q-w>k. Every outside neighbor has that same weight; none can meet another outside neighbor, nor a P0-neighbor off L. Its q-1 off-L points require at least (q-1)w weight from nonneighbors, exceeding W. Thus all neighbors lie in P0. A selected line outside P0 would similarly need >=(q-1)w other weight at its outside points, from nonneighbors alone. Hence the whole component lies in P0.

If instead minimum weight is k, every weight equals k because a line of greater weight would have to meet another of weight >=k. There are exactly two selected lines through each support point. On n=M/k<2q selected lines the intersection graph is q-regular, since each of a line's q points has exactly one other selected line. There is a triangle (otherwise neighborhoods of adjacent vertices are disjoint of total size 2q), and its lines span a plane P, with no triple concurrence. If s>=3 selected lines lie in P and any outside line exists, the latter meets <=1 P-line, hence s<=n-q<=q-1. Counting crossing edges gives s(q-s+1)<=n-s, or s(q-s+2)<=n. But for 3<=s<=q-1 the left side is >=3(q-1)>n for q>=4. Contradiction. Thus every component of mass <q² is planar at these even orders.

## 4. Reduction from unrestricted partitions

Count blocks of affine dimensions 3,2,1,0 by A,B,C,S_0. A hyperplane block forces the parallel-hyperplane partition (each parallel slice is closed), which is not tight. Put ell=q²-A, s=S_0/q, T=(qC+S_0)/q². The volume relation yields nonnegative integral ell,s,T and total block count R=q²+(q-1)(ell+T+s). Assume R<q²+(q-1)3k, so ell+T+s<=3k-1.

By [A73, §1](even-endpoint-exclusion-agent73.md), every tail-bearing partition at even q>=4 has ell+T+s>=3k+1. The proof uses the all-field maximum and completion-plane reductions of A31 and A30's half-field lemma; these are applicable to arbitrary prime powers, and the q8 specialization is independently reconstructed in [A3's review](order-eight-independent-agent3.md). Thus this partition is pure, ell<=3k-1. Note A>(q-1)².

The 3-flat directions are pairwise intersecting in dimension at least two. The standard clique dichotomy (A31 §2) gives either a common two-space J or all directions inside a four-space W. In the latter case without common J, all W-slices contain large blocks, whose directions are parallel within a slice. Every omitted large-block coset must be touched by a transverse plane (else it is a proper closed flat). Its transverse section direction belongs to every large-block direction; there is a common line K, the only possible common nonzero direction without J. Every transverse plane contains K; every horizontal plane in a touched coset must contain K to avoid that transverse section. Tightness fails. Thus common J applies.

Quotient by J to AG(3,q). The A disjoint large projected lines have complement H with q ell points. Every parallel-plane pencil count of H is congruent mod q: each removed line is either contained in one plane (contribution q) or meets every plane once. H cannot contain a whole plane E. Otherwise all removed lines avoid E and are parallel to it, and each E-parallel slice has hole count multiple of q. Outside E are at most q(k-1) holes, giving an empty E-parallel slice since k-1<q-1. Every smaller block meeting the preimage of E must project into E (a line or plane projection meeting E but not contained in it meets the empty slice). The preimage is a proper closed hyperplane partitioned into smaller blocks, impossible. Therefore each plane block projects to a point or a full line.

Group projected plane lines by intersection-connected components. Disjoint affine line sections in a common J-fibre are parallel, giving a common section direction for each component. Weight each distinct projected line by its number of planes, at most q-1 (q would close its full preimage 3-flat). At any supported point the incident weights sum q, since a J-fibre has q² points and each of the plane sections has q. A plane projecting to a point fills that entire fibre, so cannot touch a line component. The component supports are disjoint, and their mass equals their support size. Tightness requires at least two components, as every block direction otherwise contains the sole component's section direction (if no component, every block contains J). Each has M>=k(q+1) by (1). Since 3k(q+1)>q(3k-1), there are exactly two. Each has mass at most q(3k-1)-k(q+1)=q²-q-k<q². By §3 both are planar. Their planes are distinct because their combined masses exceed q². Apply §2 to H: from ell=q+j, (2) gives ell>=3k, contradiction.

This proves the claimed unrestricted lower bound. If equality holds the strict tail gap excludes tails. At q4 and q8 the previous explicit constructions match it; no wider equality classification is asserted.

## Next mathematical problem

The equality layer ell=3k is now the next obstruction. At equality, tilted pencils whose common residue is k have exactly q+k holes in every plane; this rigidity may characterize extremizers. The known q8 witness uses two marked parallel planes with trace-hyperplane Cartesian-product complements. Whether matching witnesses exist for all even fields, or stronger obstructions appear for larger fields, remains open. This theorem uses no exhaustive search, no solver, and no new Lean replay (local runtime unavailable). It supersedes the earlier numerical lower bounds while retaining the independent half-degree moment lemma and symbolic transport as useful companion tools.
