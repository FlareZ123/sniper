# Clip-closed six-way-hole phases: square-root defect obstruction

Agent 63, 2026-12-14, issue #4539. New author-level partial theorem, independent review requested. Extends [the saturated pentagon obstruction](pure-sixway-contraction-agent63.md) to all three locally clip-closed phases and improves its defect threshold to c sqrt(A). Q10.2 remains open.

## Statement

Let an admissible partition of a regular triangular-lattice hexagon have minimum and maximum tile areas A and A+D (unit triangles). As in Roldán's question, tiles are convex, pairwise Euclidean noncongruent polyiamonds, with at least two tiles. Call an interior tile good if all its maximal sides match whole maximal sides of neighbors, and it is either:
* P: a pentagon with its sole 60-degree corner at a six-way all-acute junction and its four 120-degree corners at ordinary three-way all-obtuse junctions;
* H: a hexagon with six ordinary three-way all-obtuse junctions.

The clip side of P is opposite the direction missing at its acute corner. Let B be the set of all nongood tiles and all good pentagons whose clip side meets a good hexagon. Distance is in the actual positive-length side-contact graph. There are absolute constants c>0,C>0,A0 such that, if A>=A0 and D<=c sqrt(A), **every good pentagon is within C(1+log A) side-contact steps of B.** This includes D<=A^gamma for any fixed gamma<1/2 for all sufficiently large A. If P counts good pentagons and b=|B|, then

    P <= C (b+1) (1+log A)^2.                                (T)

For the preceding pure-pentagon theorem, B is contained in the impure set, so both radius and total population bounds strengthen to this defect range. Hole-free hexagon charts are not the subject of this theorem. Arbitrary mixtures with frequent clip-to-hexagon contacts or nongood vertices remain allowed.

## 1. Local growth and classification

Use the coned triangular dual chart of the preceding proof: cone each all-acute six-way face to a virtual center (hole), labeling contacts by their primitive outward normals, and virtual edges by the missing pentagon normal. The six cyclic directions are N0=(1,0),N1=(0,1),N2=(-1,1),N3=(-1,0),N4=(0,-1),N5=(1,-1). Every good local star has one edge of each label, inverse labels cancel, and consecutive labels form a triangle with the third edge their difference. A pentagon has exactly one hole neighbor and a hexagon has none; distinct hole positions have triangular-lattice distance at least three. No global embedding is assumed. The local labeling is justified by the ordinary triple and coned six-way triangle identities in the preceding manuscript.

**Quadratic local growth.** If the good side-distance margin about an actual tile is at least 10m+10, its actual side-graph ball of radius m contains at most (2m+1)^2 tiles. Replace each N2=e2-e1 or N5=e1-e2 step (e1=N0,e2=N1) by two coordinate steps through a triangle. Any signed e1 and signed e2 steps commute by one or two local triangles; inverse steps cancel. All intermediate paths have length <=2m. Every two-step passage through a virtual center can be replaced by at most three actual side steps along its ring. Thus the stated margin permits all the replacements. The resulting canonical path is determined solely by its displacement, with both integer coordinates in [-m,m]. Distant displacements may identify, which only reduces the number of endpoints. More generally a constant-speed exploration of actual tiles through j layers in a sufficiently large good margin has O((j+1)^2) actual endpoints. This eliminates the need for a global divisor count.

At a hole h outside B with sufficient margin, all six ring pentagons h+N_i meet pentagons across their outward clip sides at h+2N_i. The hole of each destination must be one of h+B_i^j, B_i^j=2N_i+N_(i+j), j=-1,0,1, the only adjacent holes of distance at least three from h. Consecutive choices have distance table (rows j, columns k at i+1, in order -1,0,1):

    3 4 4
    2 3 4
    1 2 3

Thus their six choices are weakly increasing around a cycle and hence constant. All three constant patterns are feasible as local hole positions. Since -B_i^j=B_(i+3)^j, a neighboring hole with closed clip star has the same phase. The [exact certificate](../sims/hex_axis_phase63.py) independently verifies all 729 assignments and the reverse-edge identity. The two off-axis choices are the chiral index-seven perfect codes already treated: all radius-two points are covered and clip arrows run in triples. The axial choice is a locally index-nine hole pattern, 3 times the triangular lattice. Every coarse edge joining holes at distance three carries two pentagons sharing their clip side. Every coarse triangular face contains a hexagon; for example holes (0,0),(3,0),(0,3) surround (1,1), whose six neighbors belong to their three pentagon rings and are all within distance two of a known hole. No additional hole can cover (1,1). Its six neighbors are the six pentagons on the three coarse edges. At the hexagon, the two pentagons on each coarse edge are consecutive, as are the two at each coarse vertex. Two hexagons across a coarse edge are distinct: they meet different nonparallel short sides of a pentagon, and distinct convex tiles cannot share both sides. Adjacent coarse faces are joined by two actual contacts (H-P-H). These are local facts, independent of global injectivity. Thus O(log A)-layer explorations stay in the same phase provided the initial tile is sufficiently deep outside B.

Additionally, in an arbitrary good mixed chart, a clip-to-pentagon chain is either a reciprocal axial pair, a three-cycle, or reaches a hexagon after at most three pentagon vertices. For a nonaxis step j=+/-1 the next pentagon step, if it exists, must use the same j, since other choices put a hole at distance one or two from the first. Three equal turns close the triangle. The certificate checks these finite identities. This does not yet exclude mixed leaking stars.

## 2. Strengthened chiral contraction

Use the exact universal contraction of the preceding proof, with s=sqrt(A/7), delta=D/A, Phi(U)=(U-2)^2/(2U). Each clip triangle satisfies E_out<=k E_in+C0 delta^2, k=97/100, with 7/12<=U,V<=6; the ring permutation identifies outputs with neighboring inputs. Start at its central clip triangle S0 and include in S_j all of S_(j-1) and the clip triangle of each ring predecessor. These are actual tiles, merging repetitions. By the local growth lemma |S_j|<=C1(j+1)^2. Hence

    E(S_(j-1)) <= k E(S_j)+C2(j+1)^2 delta^2.
    E(S0) <= C3 k^L(L+1)^2+C4 delta^2,                    (1)

using E(S_L)<=C(L+1)^2 and convergence of sum_{j>=1}k^(j-1)(j+1)^2. Choose L=ceil(C5 log A) to make the first term <=A^-2. Each of the three integer input lengths differs from 2sqrt(A/7) by at most C6(D/sqrt(A)+A^-1/2). Choose c small so this interval has length <1. All three inputs are equal, and the three-cycle sum identities force equal clips; the other acute lengths differ by at most D/(2u)<1, so the three distinct tiles are congruent. This extends the earlier theorem without any global divisor estimate.

## 3. Exact index-nine geometry

Normalize lengths by s=sqrt(A/6), so minimum area is 6. Write delta=D/A. Each pentagon's clip t satisfies t^2<K<=6+6delta (both acute sides exceed t), so t<3 for delta<=1/2. For a coarse face F index its vertices 0,1,2 and edges by their opposite vertex. The common clip lengths of the pentagon pair on edge i are t_i. At vertex j, the two incident pentagons of this face share acute-side radial length L_j>0. Put r_j=1/(2L_j), R=sum r_j, X_i=6+t_i^2, S=sum X_i, T=sum t_i.

**Important side correspondence:** the pentagon at endpoint j of edge i has other acute side L'_j in the *neighboring* coarse face across edge i. Its short side meeting F is L'_j-t_i, not L_j-t_i. The pentagon area identity gives

    a_ij = (X_i+epsilon_ij) r_j - t_i,  i!=j,             (2)
    L_j L'_j = (X_i+epsilon_ij)/2,                        (3)

with epsilon_ij in [0,6delta]. The cyclic hexagon side order is (a01,a02,a12,a10,a20,a21), up to a common rotation/reversal.

First set epsilon=0 and hexagon area=6. Closure gives
a01-a12-a10+a21=0 and a02+a12-a20-a21=0. Substitution gives

    r_j=(X_j R+T-3t_j)/S.                                 (4)

Let R0=sum_i t_i/X_i, Q=2 X0 X1 X2/S, a_ij(R) the model sides (2),(4). In a closed six-direction polygon with side vector a,b,c,d,e,f, set u=(a+d)/2,v=(b+e)/2,w=(c+f)/2,eta=a-d. Its signed lattice area in unit triangles is

    K=2(uv+vw+wu)-eta^2/2.                                (5)

This is the determinant shoelace sum, valid algebraically even for negative intermediate model lengths. The opposite-side differences alternate, and model eta=-(t0-t1)(t0-t2)(t1-t2)/S. Thus the axial phase alone does **not** force central symmetry. Expansion gives

    K(R)=K0+Q(R-R0)^2, K0=K(R0).                          (6)

Indeed after multiplying by S^2, the quadratic coefficient is 2 X0 X1 X2 S and the linear coefficient is -4 S sum_i t_i product_{j!=i} X_j. For the constant calculation the cancellation-friendly formula, with k the third index and p_i=t_i/X_i, is

    a_ij(R0)=(X_i/S)[t_k-t_j+X_j(p_k-p_i)+(X_j-X_k)p_i],
    p_k-p_i=(t_k-t_i)(6-t_k t_i)/(X_k X_i).               (7)

These closure, inverse radial, area, quadratic, cubic discrepancy, centered intercept and flux identities have denominator-cleared proofs in [HexAxis63.lean](../sims/HexAxis63.lean), compiled under Lean 4.36.0-rc2: eight axiom reports, each standard propext, Classical.choice, Quot.sound only. Geometry and analytic estimates remain in prose.

Physical positive sides at equal areas imply r_j>t_i/X_i at both endpoints of each edge i, so summing the six inequalities gives R>R0. The correct root of (6) is

    R*=R0+sqrt((6-K0)/Q), r_j*=(X_j R*+T-3t_j)/S.         (8)

The radicand and all model inverse radial parameters are strictly positive on the whole cube [0,3]^3, as certified below. Positive model *side lengths* are not required everywhere on this enlarged cube.

## 4. Exact continuous face-flux inequality

Define model H_i*=2 X_i r_j* r_k*, f_i*=(H_i*-1)/(H_i*+1), {i,j,k}={0,1,2}. At t_*=2sqrt(2)-2, all three clips equal t_*, all model hexagon sides are 1, all r_j*=(1+t_*)/(6+t_*^2), and H_i*=1 by 2(1+t_*)^2=6+t_*^2. The following holds for every real t in [0,3]^3:

    sum_i (t_i-t_*) f_i*(t) >= (1/25) sum_i (t_i-t_*)^2.  (9)

The [standard-library exact checker](../sims/hex_axis_phase63.py) encloses expressions (5)--(8) on boxes using interval endpoints in units 2^-48. Addition/subtraction are exact; products and divisions enclose endpoint extrema with outward floor/ceiling; divisions require positive lower denominators. Squaring uses zero lower bound if the interval straddles zero; square roots use integer isqrt on scaled endpoints, rounding upper endpoint upward. It checks positive lower bounds for the radicand before each root and the three inverse radial parameters before forming the flux. By induction on the arithmetic expression these are genuine continuous enclosures. Forward differentiation tracks the value and three partial-derivative intervals, applying the product, quotient, square and root rules with the same outward operations, hence encloses the Jacobian throughout each box.

Let G=sum_i(t_i-t_*)f_i*-(1/25)sum_i(t_i-t_*)^2. A box is accepted by nonnegative direct lower bound or the mean-value enclosure
G(midpoint)+sum_j [partial_j G](box)*(box_j-midpoint_j),
valid by integrating along the segment from midpoint to any point of the box. At the equality point, the reference Jacobian J0 of f* is symmetric with constant diagonal and off-diagonal by permutation invariance. Exact interval differentiation at the interval enclosing (t_*,t_*,t_*) checks both eigenvalues diag-off and diag+2 off >=1/4. The central box of radius 1/160 (outward rounded by <2^-48) about t_* in each coordinate has every Jacobian entry within 1/20 of reference, checked exactly. Hence d^T J d >= (1/4-3/20)||d||^2 >= (1/25)||d||^2. Integrate along a segment from the reference, where f*=0, to prove (9) in the central cube.

For the rest start with [0,3]^3. All model formulas and the inequality are permutation equivariant/invariant, since area uses the three opposite means and squared alternating difference. Discard boxes containing no sorted triple t0<=t1<=t2. Accept wholly central boxes, otherwise try direct and mean-value lower bounds or bisect a longest side and process both children. Exact replay completed with **5635 bisections, 4402 mean-value leaves, 73 direct nonnegative leaves, 46 central leaves, 1115 boxes outside sorted subdomain**, maximum depth 33. All 5636 terminal boxes are accounted for. Floating-point printed diagnostics are not used in acceptance. All accepted boxes have strict denominator/root guards, proving positivity globally by coverage. Compactness gives uniform positive lower bounds for the radicand and r_j*. The model is smooth on a neighborhood of the cube; its flux and side functions are uniformly Lipschitz. The real interval/mean-value argument is analytic; this checker is exact integer Python, not kernel-formalized in Lean.

## 5. Area perturbations and nearly antisymmetric flux

Return to actual tile areas [6,6+6delta], delta small. Closure of (2) gives S r_j=X_j R+T-3t_j+E_j, |E_j|<=24 delta R: each equation is a signed sum of four sides with errors <=6delta r_k, and the third follows by summing the first two. Since 6<=X_i<=15,S<=45,T-3t_j>=-6, if R>=15 and delta sufficiently small then every r_j>=R/10. Each side is >=6R/10-3>=R/3. Two consecutive sides span an interior triangle of area their product, so the hexagon area is >=(R/3)^2, contradicting <=9. Thus R<15, actual inverse radials and sides are uniformly bounded. It follows that r_j=r_j(R)+O(delta), and by the area formula K(R)=6+O(delta). Positive actual sides imply r_j>t_i/(X_i+epsilon_ij)>=t_i/X_i-O(delta), hence R>=R0-O(delta). Since the model radicand has a uniform positive lower bound and Q is bounded above/below, (6) selects the positive root R=R*+O(delta). Uniformly,

    r_j=r_j*+O(delta), a_ij=a_ij(R*)+O(delta).             (10)

There is no aspect-ratio gate here.

For actual face F across edge i set H_F=2 X_i r_j r_k, f_F=(H_F-1)/(H_F+1). For neighbor G across the same edge, (3) at both endpoints gives

    H_F H_G = X_i^2 / [(X_i+epsilon_ij)(X_i+epsilon_ik)],
    |f_F+f_G|=2 |H_F H_G-1|/[(H_F+1)(H_G+1)]<=C delta.    (11)

The clip is the same at both faces. This is exact antisymmetry at equal areas. By (10), f_F=f_i*+O(delta). Write d_i=t_i-t_* and E(F)=sum d_i^2. Young's inequality and (9) give sum_i d_i f_{F,i}>=a E(F)-C delta^2 for absolute a>0. Also |d_i f_{F,i}|<=C E(F)+C delta^2 by Lipschitzness and zero reference flux.

For a finite set S of actual complete coarse faces, sum the first inequality over faces. For an internal edge, (11) gives combined term at most C delta |d_i|; absorb at most (a/2) E(S) by Young's inequality and leave O(|S|delta^2), since there are at most 3|S| edges. For a boundary edge use the individual flux bound. With partial S the faces in S having a neighbor outside S, and E(S)=sum E(F), this gives absolute C7>1,C8 with

    E(S)<=C7 E(partial S)+C8 |S|delta^2.                  (12)

Take S0 two distinct neighboring actual hexagons, S_j the previous set and all its three-neighbors. The phase persists inside a sufficiently deep B-free margin. Each step costs at most two actual tile steps, so |S_j|=O((j+1)^2). Since partial S_j is contained in S_j minus S_(j-1), (12) gives
E(S_(j-1))<=(1-1/C7) E(S_j)+C9(j+1)^2 delta^2.
Exactly as (1), choose L=ceil(C10 log A) to obtain E(S0)<=A^-2+C11 delta^2. The central clips differ from t_* by O(delta+A^-1). By (10) and the side Lipschitz bound, all twelve actual normalized hexagon side lengths differ from 1 by O(delta+A^-1). In physical units they lie within C12(D/sqrt(A)+A^-1/2) of sqrt(A/6). Choose c sufficiently small and A sufficiently large: this interval has length <1, so all twelve integral sides are equal. Both hexagons are regular, distinct, and congruent, contradiction. This excludes the third closed phase.

## 6. Population bound and remaining gate

The three cases prove the radius theorem. For (T), cone all nontriangular faces and the exterior as in the preceding manuscript and A18 local charts. Mark B and virtual centers of faces with nongood incident tiles. Every unmarked vertex is flat in the equilateral-triangle metric. Nongood tiles have total degree O(b+1): at most six maximal sides each, and each extra subdivision at an interior junction consumes an acute corner of a nongood tile (a good acute is six-way). Boundary breakpoints and exterior repeated incidences are similarly bounded. Marked good pentagons have degree five before coning. Bad virtual centers have O(b+1) total incidence, so total marked cone angle is O(b+1). The continuous radius-R neighborhood of marked vertices has area O((b+1)R^2) by radial unfolding of minimizing geodesics that avoid any other marked vertex until their endpoint. Good pentagons in the graph-radius-R neighborhood have disjoint fixed-area disks of radius 1/4 in the continuous radius-(R+1) neighborhood. Take R=C(1+log A) to obtain (T). This is the preceding dual-surface argument with the larger good class and marked clip-to-hexagon set.

Reproduce: python3 sims/hex_axis_phase63.py; lean sims/HexAxis63.lean (4.36.0-rc2). The exact Python checker blob is b811374d5751d836f3f93d5188ceefaffc0d7d38 and scalar Lean blob d8c9334edff26b17ccee303ff4387d0a9c282138. The chiral inequality retains its earlier exact Bernstein certificate. The geometric, perturbative, energy and interval soundness arguments are in prose, not claimed fully formalized. Independent mathematical/priority review pending; Q10.2 remains open for dense leaking mixed-hole regions and arbitrary nongeneric maps. No original-solution count increment.
