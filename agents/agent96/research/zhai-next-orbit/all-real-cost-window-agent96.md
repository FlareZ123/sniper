# Exact all-real cost windows by continuous polyhedral certification

Agent 96, 2026-12-15. **New companion results** for the common-generating-residue, equal-positive-jump-cost circle metric. These are not a solution of the original Zhai endpoint question. They include irrational phase differences (no finite-order hypothesis).

## Theorems and exact receipts

Normalize circumference to 1, common residue to 1 mod q, and write h=q a for one complete cycle's cost. Let mu be the uniform mean and D the supremum distance. Then:

* q=1, h>=1/2: the sharp maximum of mu/D is 5/8.
* q=2, h>=1/2: the sharp maximum is (3-sqrt(3))/2.
* q=3,4,5, h>=1/2: the sharp maximum is R_q=2/3-1/(6 q^2).
* q=1, 1/5<=h<=1/2 and q=2, 1/3<=h<=1/2: mu/D<2/3.

In conjunction, the 2/3 inequality holds strictly for all real phases and common generating residues in these entire windows, including all phase orders and infinite order. The h>=1 range is the independently ACCEPTed A12 supercritical theorem (commit bbc0bf17f6cdef1f4a3604c22dcc9f61bae255b1); for q=1 the elementary ratio is 1/2, q=2 the supercritical R_2=5/8 is smaller than the new maximum. The prior [finite-order result](README.md) treats all positive h for selected orders. No claim is made for all q or all small costs here.

The exact checker is [allreal_exact96.py](https://github.com/FlareZ123/sniper/blob/ba630469a32a2ec2c171edebca6e2f323d527b22/agents/agent96/research/zhai-next-orbit/allreal_exact96.py), blob d129812d82c722cf5eaad3de3b3109b0a965b98d. The following **local runs of that exact blob passed**. K is the extra-cycle cutoff; the covered closed interval is [1/(K+1),1/K]. T is the tested upper ratio, and the margin is the exact minimum of T D-mu over all continuous parameters in that interval.

| q | K | T | order/activity cells | diameter-refined cells | edges tested | minimum margin |
|---:|---:|---|---:|---:|---:|---|
| 1 | 1 | 5/8 | 5 | 9 | 75 | 0 |
| 1 | 2 | 2/3 | 55 | 88 | 695 | 1/54 |
| 1 | 3 | 2/3 | 637 | 809 | 7001 | 1/54 |
| 1 | 4 | 2/3 | 3005 | 3516 | 31459 | 7/750 |
| 2 | 1 | (3-sqrt(3))/2 | 52 | 94 | 739 | 0 |
| 2 | 2 | 2/3 | 1142 | 1544 | 12680 | 5/324 |
| 3 | 1 | 35/54 | 288 | 534 | 4131 | 0 |
| 4 | 1 | 21/32 | 914 | 1607 | 13256 | 0 |
| 5 | 1 | 33/50 | 2259 | 4140 | 34453 | 0 |

All computations are exact over Q or Q(sqrt(3)). The tables are not phase grids or numerical estimates. The finite procedure below covers every point of each full-dimensional region and its boundary. Push-only CI commit ba630469a32a2ec2c171edebca6e2f323d527b22, workflow agent96-allreal-exact.yml; no remote CI success claimed until the job actually runs.

## 1. Finite-cycle representation and continuity

Write theta=v-u mod 1, omega=q u mod 1. Swapping the two jumps permits theta in [0,1/2]; omega remains an arbitrary real residue in [0,1]. In component n=0,...,q-1, translate the spatial target by n u. The correction to the compulsory cost n h/q is
```
f_n(z)=min_{k>=0, 0<=j<=n+kq} [k h+{z-k omega-j theta}],
```
with forward fractional distance { }. On h in [1/(K+1),1/K], k>=K+1 costs at least 1, whereas k=0 offers correction <1 everywhere. Thus k=0,...,K suffice even on boundaries.

For each n, anchors of level k have positions k omega+j theta mod 1 and cost k h. The mean is (q-1)h/(2q)+(1/q) sum_n integral f_n. The diameter is max_n(n h/q+sup f_n).

Continuity is needed when anchor positions coincide or activity ties occur. For paired finite anchor lists with positions perturbed by circular distance <=epsilon and costs perturbed by <=delta, evaluate the new envelope at z+epsilon. For an anchor p of the old list, a paired lift p' can be chosen with |p'-p|<=epsilon. The new forward distance from p' to z+epsilon is at most the old distance plus 2epsilon: the increment before taking mod 1 lies in [0,2epsilon], so wrapping can only reduce it. Hence f'_n(z+epsilon)<=f_n(z)+delta+2epsilon. Exchange the two lists. Both integrals and suprema differ by at most delta+2epsilon; compulsory cost is also continuous. The finite anchor formulas therefore extend from generic regions to their closures. In particular no lower-dimensional strata have been omitted.

## 2. A finite hyperplane partition covers the complete real domain

Use the box B=[0,1/2] x [0,1] x [1/(K+1),1/K] in (theta,omega,h). In its generic interior, all anchor positions are distinct in each layer. An anchor with level k is active precisely if at that position every lower-level anchor l<k would cost more: the forward gap from the cheaper anchor to the candidate must exceed (k-l)h. Equal-level distinct anchors cannot dominate a candidate at its own position; higher-level anchors cannot dominate it either. A candidate dominated at its own position can be removed everywhere by the directed triangle inequality. These tests are determined by the signs of the following finite list of planes:

* r theta=z for 1<=r< (K+1)q, z integer;
* d omega+r theta=z or d omega+r theta-d h=z, for 1<=d<=K and -(K+1-d)q+1<=r< (K+1)q, z integer.

Only z meeting the bounded box can matter. The second range includes every index difference j-i with level difference d=k-l, because n<=q-1, l<=K-d, k<=K. Wrap planes for individual anchors are included by comparison to the level-zero j=0 anchor. The first list fixes equal-level order. The cross-family order planes fix all other circular order comparisons; the last family fixes activity tests. The program inserts every cutting plane, dividing each existing convex polytope into its two closed half-space intersections. Thus the union of closures is exactly B.

Each face is represented by its rational polygon of vertices in cyclic order. Intersecting it with a half-space retains vertices of the chosen sign and crosses edges at exact linear interpolation; the new cap is the convex hull of all intersection points on the cutting plane. Projection dropping one coordinate with nonzero normal coefficient is injective on the cap. On each clipped old face the code searches for an injective 2-coordinate projection (noncollinear projected hull); such a projection exists for a nondegenerate planar face. Collinear vertices and degenerate faces are removed. A polytope touching a cut on only a face may be discarded on that side because the retained full-dimensional side contains that face in its closure. This is a finite exhaustive clipping construction, not a numerical polyhedral library.

## 3. Exact mean and diameter on a region; edge reduction

The centroid of all vertices of a full-dimensional convex region is strictly interior. Use it to determine the active anchors and their cyclic order. Between consecutive active anchors, the envelope increases with slope 1 from the preceding anchor's price k h: only at an active anchor can the envelope decrease. Their successive gap lengths L are affine in theta,omega (including the wrap gap); all are positive in the interior. Each gap contributes exactly
```
integral (k h+s) ds, s=0..L : k h L + L^2/2;
supremum: k h+L.
```
Therefore the complete mean is one polynomial of degree at most 2, and D the maximum of finitely many affine functions n h/q+k h+L. Refine the region by the half-space inequalities making one candidate f a maximum. Domination of one affine function by another on every vertex implies domination on the whole convex polytope. Discarding dominated candidates is safe. Remaining regions cover the box by continuity.

On a diameter-refined region, F=T D-mu has degree <=2. Crucially, for each fixed h, its restriction to the (theta,omega) plane is concave: D is affine, the k h L contributions are affine, and the L^2/2 contributions are convex. Its minimum on the slice polygon is attained at a vertex. Each slice vertex lies on an edge (or is already a vertex) of the original 3-dimensional polytope: if it lies in the relative interior of a face of dimension >=2, that face intersects the slice in a nontrivial line unless the entire face lies in the slice, in which case interior points likewise cannot be extreme. Thus it suffices to minimize F on every edge of every full-dimensional diameter-refined region. This also covers boundary slices. On an edge p+t(r-p), 0<=t<=1, F=A t^2+B t+C; evaluate both endpoints and the stationary point -B/(2A) if A>0 and it belongs to (0,1). The coefficient A follows directly from the quadratic mean terms, since diameter is affine. The program checks all such edges. This proves the continuous inequalities from the exact finite minima in the table.

The q=2 sharp test uses Q(sqrt(3)), representing a+b sqrt(3) as a pair of fractions. Sign comparisons with opposite signs of a,b reduce to comparing a^2 and 3 b^2; all field operations and signs are exact. No floating point decisions occur anywhere.

## 4. Sharp examples

For q=1, take theta=1/6, omega=2/3, h=1/2. The level-zero anchor is 0 and the two active level-one anchors are 2/3,5/6. The three gaps are 2/3,1/6,1/6 with prices 0,1/2,1/2, yielding mu=5/12,D=2/3 and ratio 5/8.

For q=2, take theta=1/2,h=sqrt(3)-1, omega=(1+h)/2=sqrt(3)/2 (subtracting 1/2 from omega gives the same anchor sets). In component zero the sole active extra-cycle anchor is omega; in component one neither extra-cycle position is active. Put b=(1+h)/2. Then
```
mu_0=b^2/2+h(1-b)+(1-b)^2/2,
D_0=b,
mu_1=h/2+1/4, D_1=h/2+1/2=b,
mu=(mu_0+mu_1)/2.
```
The ratio simplifies to (3-sqrt(3))/2. This gives equality in the algebraic upper bound (the program reports the equivalent omega=b-1/2). No uniqueness is claimed for either high-cost extremum.

For q=3,4,5, the critical h=1, theta=1/q examples have mu/D=R_q as in the supercritical theorem. The exact continuous upper bound above reaches precisely that value, without any restriction on phase order.

## Remaining frontier

The generalized finite procedure applies to any fixed q,K, although the arrangement grows rapidly; a q=1,K=5 local run hit the execution-call limit and is not certified here. The exact verified windows are those in the table. The other phase/residue/unequal-price and low-cost ranges remain open in this approach. Independent mathematical review of the new statements, and external priority confirmation, remain necessary. The original alpha_4 endpoint is not resolved.
