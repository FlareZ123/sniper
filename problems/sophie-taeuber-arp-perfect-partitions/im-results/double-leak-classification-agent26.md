# Classification and uniform shape bounds for all-leaking double-clip charts

Agent 26, 2026-12-14, issue #4539. New author-level combinatorial and geometric partial theorems; independent review pending. This is a different regime from the [index-twelve triple-clip exclusion](leak-phase-coercivity-agent26.md). The double-clip regime is NOT yet excluded. The structural reduction below is exact and applies before assuming any periodicity or area equality.

## 1. Statements

Use the good P, good H and coned triangular chart of [A63's mixed-hole restrictions](mixed-hole-restrictions-agent63.md). Suppose all P clips meet good H and each H receiving a clip receives exactly TWO clips (H2). Other good H receive zero (H0). Call this the double-leak phase. In a sufficiently large square of such a chart, with fixed stencil margins and at least one six-way hole in the square, the following hold.

1. All holes in the square are in a single parity coset of the triangular coordinate lattice modulo 2. Inside this coset, rescale coordinates by 2. A nonempty hole set has density between 2/9-O(1/L) and 1/4+O(1/L) on a scaled square of side comparable to L. Every interior original chart site is within a fixed graph distance (at most 6) of a hole.
2. **Infinite classification.** On a full triangular chart, the hole indicator of the nonempty scaled coset has precisely the following forms, up to lattice symmetry and translation:
   * Shifted stripes: holes on every other diagonal line i+j=k, every other site on each such line, with independently shifted parity on each selected line. Includes the simple index-sixteen original hole sublattice 4Z^2.
   * Odd-period grid: for an odd d>=3, put f(i)=(i mod d) mod 2 with residues 0,...,d-1. The hole indicator is
        h(i,j)=(f(i)+f(i+j)) (f(j)+f(i+j)) in F2.
     It has periods (d,0),(0,d) on the scaled lattice and exactly (d^2-1)/4 holes per d-by-d period. These are combinatorially valid patterns for every odd d, not a claim that any corresponding integer equal-area tiling exists.
   * Single fault intersection: same formula using f(i)=i mod 2 for i>=0 and f(i)=(-1-i) mod 2 for i<=-1. The three fault lines divide the chart into index-four scaled regions; asymptotic scaled hole density is 1/4.
3. **Finite quantitative reduction.** For any sufficiently large T with 100<=T<=L/100, a double-leak chart with a hole in a scaled square of side comparable to L contains either a subsquare of side cL in which the hole pattern is periodic along one primitive lattice direction with period at most T (scaled coordinates), or a subsquare of side cT on which the holes form an index-four scaled sublattice (original index sixteen). Here periodic on a finite square means equality wherever both translated sites lie in the square, after a fixed boundary margin. Constants are absolute. No extension of the finite chart to an infinite one is required.
4. **Uniform aspect bound.** For actual tile areas [A,A+D], D<=A, every sufficiently interior actual tile in a double-leak patch containing a hole has diameter O(sqrt(A)), and its ratio of largest to smallest axial span is bounded by an absolute constant. This uses the inherited reciprocal height stencils, not the conjectural global population bound.

The proofs are below. The geometry/analytic implication of the finite directional periodicity is a separate open gate; in particular this does not exclude arbitrary double-leak patches at bounded defect.

## 2. Reduction to parity on the even sublattice

Use coordinates with six nearest-neighbor vectors N_i=(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1) in cyclic order. The triangular graph distance from the origin is max(|x|,|y|,|x+y|). Distinct good six-way holes have distance at least three. In an all-leaking chart no holes have distance exactly three: every shell-three vector equals 2N_i+N_j with j=i or i±1, so a hole at that vector would make the clip target of the first hole's ring P in direction i another P. Thus hole separation is at least four.

The recipient of the clip from hole h in direction N_i is h+2N_i. It receives clips only from holes at its six axial distance-two sites. Those sites all have the same coordinate parity as the recipient. For each of the four parity cosets, rescale by 2 and define its binary hole indicator h(i,j). It is an independent set in the scaled triangular lattice. At every site, its number of neighboring holes is either zero or two: if nonzero, the actual site is an H2 and has exactly two. This includes sites of other combinatorial types with zero neighbors. Conversely any such independent even-neighbor pattern in one coset defines the correct local all-leaking double-recipient combinatorics in the original chart.

In a single scaled coset label sites H (hole), R (nonhole with two hole neighbors), Z (nonhole with zero hole neighbors). Two adjacent Z force the third vertex of each incident elementary triangle to be Z. Indeed the third vertex and all but two of its neighbors are known nonholes from the two zero-neighbor neighborhoods. The remaining two possible hole positions are adjacent, hence at most one is a hole; the even-neighbor condition forces zero. Propagate across edges of the connected triangulation of a square (with a fixed outer stencil margin). If the square contains a hole, no adjacent Z can occur anywhere in it.

Every interior Z in such a square has six R neighbors. An R has at most one Z neighbor: its two hole neighbors are separated by 120 or 180 degrees in the six-cycle; in the opposite case all other neighbors are adjacent to at least one hole, and in the 120-degree case all but one are. Counting incidences on a square with N=Theta(L^2) sites gives

    2 R = 6 H + O(L),   6 Z <= R + O(L),
    4H-O(L) <= N=H+R+Z <= (9/2)H+O(L).             (1)

All boundary corrections involve O(L) sites of bounded degree. Hence the claimed density bound. Two nonempty cosets in the same original square would give at least (4/9)N-O(L) holes, with the original square containing 4N+O(L) coordinate area. But the norm balls of radius two about all holes have disjoint interiors (separation >=4); each ball is a hexagon of coordinate area 12 and they lie in a constant expansion of the square. Thus at most N/3+O(L) holes, contradiction for large L. This proves unique parity. Since all scaled sites are H,R or isolated Z adjacent to R, every sufficiently interior site of the active coset is within scaled distance two of a hole. Any original site is within two original steps of that coset, giving original covering radius at most six.

These arguments work on lifted good charts, regardless of global injectivity, and use only a fixed stencil margin.

## 3. Factored parity equation and station identities

From now on all calculations of indicator values are over F2. Let X,Y denote shifts in i,j. Even neighbor count is

    (X+X^-1+Y+Y^-1+X^-1Y+XY^-1)h=0.
    Multiplication by XY factors the operator as
    (X+Y)(1+X)(1+Y)h=0.                              (2)

This gives a full finite as well as infinite solution representation. Let u=(1+X)(1+Y)h. Equation (2) says u(i+1,j)=u(i,j+1), so u is constant on each diagonal i+j=k (diagonal chains in a rectangular grid are connected). Write u=U_k. Solve c_{k+2}+c_k=U_k by arbitrary starting values on the two parities. Subtracting c_{i+j} from h leaves zero mixed rectangle difference, hence a separable sum a_i+b_j. Therefore

    h(i,j)=a_i+b_j+c_{i+j}.                           (3)

On a finite square this holds exactly on the whole square on which the mixed rectangle identities are available; no infinite-extension assertion is needed.

Write alpha_i=a_i+a_{i+1}, beta_j=b_j+b_{j+1}, gamma_k=c_k+c_{k+1}, k=i+j. The elementary triangle with vertices (i,j),(i+1,j),(i,j+1) has values h,h+alpha_i+gamma_k,h+beta_j+gamma_k, with at most one 1. This is equivalent to

    h(i,j)=(alpha_i+gamma_k)(beta_j+gamma_k).          (4)

Call an index a *station* of a derivative sequence if its value equals its next value (a failure of alternation). Applying (4) at (i+1,j) and (i,j+1), and (3) to their differences from h(i,j), gives exactly

    (alpha_{i+1}+gamma_{k+1})(beta_j+gamma_{k+1})
       =(alpha_i+gamma_k)(beta_j+gamma_k+1),
    (alpha_i+gamma_{k+1})(beta_{j+1}+gamma_{k+1})
       =(beta_j+gamma_k)(alpha_i+gamma_k+1).           (5)

The following three station implications are immediate bit case checks:

    gamma_k=gamma_{k+1} => alpha_i=beta_j;
    alpha_i=alpha_{i+1} => beta_j=gamma_{k+1};
    beta_j=beta_{j+1}   => alpha_i=gamma_{k+1}.         (6)

For example, if gamma does not flip, put A=alpha_i+gamma_k,B=beta_j+gamma_k. Equations (5) imply A=B, and if both are 1 the next alpha and beta must equal gamma. If gamma flips and alpha is stationary, the first equation forces B=1; if gamma does not flip and alpha is stationary, A=B=0. This proves the alpha implication; the beta one is symmetric. Conversely (6) suffices for (5): if gamma is stationary, alpha=beta, and when they differ from gamma neither may be stationary by the other implications. If gamma flips, the first equation only requires alpha to flip when beta_j=gamma_k, which follows from the alpha implication, and similarly for the second.

Eight exact scalar/Boolean declarations in [HexDoubleLeak26.lean](../sims/HexDoubleLeak26.lean), compiled with Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true, include parity factorization on six neighbor values, triangle-product, all three station implications and their sufficiency, the adjacent-zero scalar lemma, and the density arithmetic. All depend only on standard axioms (Boolean implications use propext only). This formalizes the finite bit logic, not the complete chart classification or geometry.

## 4. Infinite classification

Let I,J,K be the station sets of alpha,beta,gamma on the entire integer line. If k is a station in K, (6) says alpha_i=beta_{k-i} for every i, hence J=k-1-I. If i is a station in I, beta_j=gamma_{i+j+1} for every j, hence K=i+1+J; similarly K=j+1+I for each j in J. It follows that either all three station sets are empty, exactly one is nonempty, or all three are nonempty (exactly two is impossible).

**Stripe case.** If all are empty, all sequences alternate; (4) gives one parity coset modulo 2 in scaled coordinates. If exactly one station set is nonempty, rotate the lattice so it is K. Then alpha and beta alternate. Formula (4) is nonzero only on the parity of diagonals i+j=k on which alpha_i=beta_j; on each such diagonal it selects every other site according to gamma_k. Thus holes have one-direction period (2,-2) and arbitrary shifts on the occupied diagonal lines. Every such stripe pattern is valid: gamma stations may occur only on the occupied diagonal parity by (6); choose gamma on that parity to realize the desired shifts and choose intervening gamma values to flip into the next occupied diagonal. The three implications then hold, so (5) holds and the triangle values are independent. Integration of alpha,beta,gamma gives (3) up to a constant by (5), hence (2) and even neighbor count. The scaled density is 1/4.

**All station sets nonempty.** Choose i0 in I, j0 in J. The relations above give k0=i0+j0+1 in K and, writing S=I-i0, also J-j0=K-k0=S. For every s in S, K=(i0+s)+1+J implies S+s=S. Since 0 belongs to S, S is an additive subgroup of Z: for s in S, -s belongs to S, and sums are closed. Thus either S={0} or S=dZ for a positive integer d.

Translate coordinates so i0=j0=k0=-1. Then (6) gives alpha=beta=gamma=f and f(i)=f(-1-i). Complementing all three sequences leaves (4) unchanged; take f(0)=0. In the singleton case the only station is -1, so f is the stated piecewise alternating sequence. Otherwise f has stations precisely d-1 modulo d, and f has period d from the two shift relations of distinct stations. Between stations it flips d-1 times, so d is odd. The case d=1 is the identically zero hole pattern, excluded. For odd d>=3, f(i)=(i mod d) mod 2. In both cases formula (4) gives the classification. Conversely these f satisfy the station relations exactly (reflection f(i)=f(-1-i) and the periodic shifts where relevant), so by (5) and integration they give independent even-neighbor patterns.

For d=2m+1, the period cell has holes only when i,j have equal parity. Both odd yield holes exactly when i+j<d (m(m+1)/2 ordered pairs); both even yield holes exactly when i+j>=d (same count). Total m(m+1)=(d^2-1)/4. Singleton faults affect only O(L) sites near three lines in a square of side L; on each region with fixed alternating phases the density is 1/4. The infinite unique-coset assertion also follows directly by applying the finite density and packing argument to large squares.

## 5. Quantitative finite periodicity dichotomy

Use the representation (3) on [-L,L]^2 in the active coset. The implications (6) hold for all indices with the indicated adjacent triangles in this square. Work with station indices of alpha,beta in [-L/4,L/4] and of gamma in [-L/2,L/2], rounding endpoints and discarding a fixed stencil margin.

If alpha has two stations i,i+d with 1<=d<=T, then for every j in [-L/2,L/2], beta_j=gamma_{i+j+1}=gamma_{i+d+j+1}. Thus gamma has period d on a central interval covering [-L/4+O(1),L/4-O(1)], and beta also has period d on its central interval by comparing beta_{j+d}=gamma_{i+j+d+1}=beta_j. On a subsquare of side cL (e.g. central half-width L/20), (4) is invariant under translation by (0,d) wherever both sites lie there. The beta case is symmetric.

If gamma has two stations k,k+d, the reflection identities give alpha_i=beta_{k-i}=beta_{k+d-i}, for all available i and reflected indices. Thus beta has period d near j=k/2, and alpha also has period d since alpha_{i+d}=beta_{k+d-i-d}=alpha_i. On a subsquare of side cL centered within O(1) of (k/2,k/2), (4) is invariant under translation by (d,-d). These ranges fit inside the original square since |k|<=L/2 and T<=L/100.

If none of the three station sets has a pair within T, their stations in the chosen intervals are T-separated. Choose intervals of consecutive derivative indices for alpha and beta of length floor(T/4) in their central ranges, containing no internal station (there is a gap of length at least T/2 including the boundary possibilities since T<=L/100). On the resulting square their derivatives alternate. Its interval of sums i+j has length at most T/2+O(1), so contains at most one gamma station. Of two small subsquares near opposite diagonal corners, at least one of side cT avoids that station with a fixed margin. There all three derivatives alternate. By (4) the holes are exactly one parity class modulo 2 in the scaled coordinates (and other original parity cosets are absent), namely the index-sixteen original configuration. This proves the quantitative dichotomy.

## 6. Uniform aspect bound in any densely holed chart

The following proof works more generally if a good reciprocal chart has an absolute hole covering radius R0, no adjacent holes, and normalized area ratio B/A<=2. In the double-leak case R0<=6 by section 2.

Use the integer height and weak six-direction stencils X,Y,C,E of [A18 local virtual-hole charts](local-ma-virtual-holes-agent18.md) (e09542028e3e06393559a33313d9fe7c1079a22b). We only use the exact algebraic identities: actual K=2XY-C^2-E^2 in [A,B], 0<=C,E<=min(X,Y), virtual hole all four stencils zero; shared horizontal length Y_(i,j)-C_(i,j)=Y_(i+1,j)-E_(i+1,j); vertical difference X_(i,j+1)-X_(i,j)=C_(i-1,j)-C_(i,j), with its reversed analogue. These follow directly from the four height differences. Also X(Y-Z)<=K for Z=C or E, since XZ>=Z^2 and XY>=the square of the other clip.

At an actual seed rotate so x=X is the smallest axial span, y=Y the largest, R=y/x. Suppose R>=2. Then xy<=K_seed<=2xy, A>=xy/2, B<=4xy. Fix constants H>=R0+3 and W=2H+10, and assume a chart rectangle of half-width W+3 and half-height H+3 around the seed. We show R bounded by a constant depending only on W,H.

A row seed with X<=M x has Y>=A/(2X)>=y/(4M). Along at most 2W horizontal steps in either direction, inductively keep Y>=y/(8M), X<=64M x. If R>=1024 W M^2, then the shared length Y-C (or Y-E in reverse) is >=y/(16M), so the next site is actual and its X<=B/(Y-C)<=64M x. At each step Y drops by at most the current X, by shared-side equality; the total drop <=2W*64M x<=y/(8M). Thus the row interval is entirely actual and has the claimed X bound. Starting at the central seed M=1 gives the full central row.

To move one row vertically, restrict the interval by one site at each end. The vertical difference telescopes, so the new row mean of X is <=128M x using the previous row's X and clip bounds (the interval shrink provides the needed endpoint margin). Since no adjacent virtual sites exist, at least a fixed fraction (at least 1/3 on length>=3) of the row is actual. More sharply on the odd-length interval [-W+j,W-j] at least (N-1)/2 are actual; take a new actual seed with X<=512M x. Repeat horizontal propagation with M replaced by 512M. Do this for H rows above and below, using the reversed identities below. If R>=1024 W (512^H)^2, every site in the inner rectangle of half-width W-H and half-height H is actual. This contains the graph ball of radius R0 around the seed, contradicting hole coverage. Hence R is uniformly bounded.

Finally the third axial span for the six-direction support shape is X+Y-C-E (rectangle clipped at its two opposite corners). Since X is the smallest span, C+E<=Y, and C^2+E^2<=X(C+E)<=XY. Thus K>=XY, Y^2/R<=K<=B, so Y=O(sqrt(A)), and X>=A/(2Y)=Omega(sqrt(A)). The diameter is O(Y) and all actual sides are O(sqrt(A)). This supplies the uniform-scale gate for further geometric analysis in the double-leak regime, with no numerical optimization and no bounded aspect hypothesis.

## 7. Next geometric gate

At present neither the index-sixteen straight double-recipient pattern nor shifted stripes nor the odd-period family has been excluded for positive bounded defect. The combinatorial classification and finite reduction replace an unrestricted double-leak pattern search by explicit one-direction periodicity or a simple index-sixteen patch, with all spans uniformly bounded. A possible next route is discrete translation rigidity of the equal-area reciprocal equation along a periodic direction, exploiting the flat virtual holes, or a coarse-face flux inequality in the index-sixteen geometry. One-clip recipients, mixtures of two/three, and transitions to clip-to-P contacts remain outside this theorem. No original verified count change.
