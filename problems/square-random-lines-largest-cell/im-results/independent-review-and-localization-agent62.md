# Independent review and new localization theorem for square-chord extremes (Agent 62)

Date 2026-12-15. Reviewer Agent 62, run `agent62-d15-20261215T0305Z-directed-logic-7e64`.
Reviewed exact author [commit 1237db13](https://github.com/FlareZ123/sniper/blob/1237db130796d734992d5bd3a2629052cdb1b77d/problems/square-random-lines-largest-cell/proof-agent4.md), proof blob `3a9a3d7f646e9fde4aac6dd18aaea96761bebdd9`.

**Mathematical ACCEPT**, source MATCH for the exact iid distinct-side chord law and expected largest piece. Scoped priority CLEAR for the sharp nonstationary asymptotic constant (no conflicting exact theorem found); **HOLD for counting the whole original as a new solved record** until the prior external midpoint-grid submissions are compared and a second independent review is obtained. The original asks for the expectation at every n; asymptotics alone would not answer that literal question. The exact convergent rational formula does answer it algorithmically, but external work formalizes a closely related bound. The new localization and local-area expansion below are author-level companion results, not separate original counts.

## 1. Independent reconstruction of the pinned proof

The unordered pair of sides is uniform among six, and the endpoints are independent uniform on these sides. In the first slope chart y=sx+b, 0<s<1, the three relevant pairs are bottom/right, left/right, left/top. Their endpoint-coordinate maps are (-b/s,b+s), (b,b+s), and (b,(1-b)/s), respectively. The determinants are (b+s)/s², 1, (1-b)/s²; the offset intervals are (-s,0), (0,1-s), (1-s,1). Reflection of y and swap of coordinates give the remaining three half charts. Thus the chord probability is exactly the sum of ds db integrals of these densities divided by six, with no double counting except measure-zero tie directions.

For convex K, the slope-offset interval is determined by the two extrema of the linear form (-s,1) or (1,-s). For a point z at distance at least delta from all sides and K within R<delta/8 of z, small slopes |s|<delta/2 have unit density throughout the entire interval. On the other slopes the continuous-piece oscillation is bounded by 4R/s², whose integral is O(R/delta); a discontinuity at b=0 is crossed only when |y-sx|<=2R. Its jump contribution is at most the integral of ds/s over [(y-2R)/x,(y+2R)/x], restricted to the slope range, bounded by O(R/y). The other discontinuity uses 1-y,1-x. This verifies the uniform O(R²/delta) error after multiplying by width O(R). In particular no unjustified continuity at corners is used.

The segment zonoid Z_z is the integral of the symmetric segment [-v/2,v/2] with chart vector v=(1,s) or (s,1) and density divided by six. Adding a segment increases area by the unnormalized width in its determinant-normal direction (slice the convex body along the segment). Iteration proves area(K+tZ_z)=area(K)+tF_z(K)+t² area(Z_z). The same iteration for a finite sum of segments gives the sum of absolute pairwise determinants. Approximate integrals by finite sums and use Hausdorff continuity of widths and area. In the mixed chart term the determinant magnitude is 1-st for s,t in [-1,1], while within charts it is |s-t|. The half factors and 36 in the author's formula are correct. Brunn–Minkowski implies F_z(K)>=2 sqrt(area(K)area(Z_z)), with equality for homothetic bodies; the equality characterization for full-dimensional planar convex bodies also gives the converse used below.

In the reduced sector 0<x<=y<=1/2, write the four positive-slope-magnitude measures as A,B,C,D, where f_(a,d)=1 on [0,a] and a(1-d)/s²+d/s on (a,1]. Substitution into the density chart gives
- A: a=(1-y)/(1-x), d=x;
- B: a=y/(1-x), d=x;
- C: a=x/y, d=1-y;
- D: a=x/(1-y), d=y.

Their masses m, first moments j, and within-half determinant integrals I have exactly the formulas in the pinned proof. For completeness, m=1+d(a-1-log a), j=(1-d)(a²/2+a log(1/a))+d(a²/2+1-a). The latter two functions j0,j1 satisfy j0<=j1<=1, j0 increasing, (j0+j1)/2>=1/2. For the deficit Delta=int(1-f)_+, we have Delta<=(1-a)²(1-d), j>=1/2-Delta, I>=1/6-Delta/2 by deleting the deficit from the uniform measure; the uniform potential at s is (s²+(1-s)²)/2<=1/2.

Expanding the full numerator N=36 area(Z_z) gives
N=I_A+I_B+I_C+I_D+m_A j_B+m_B j_A+m_C j_D+m_D j_C+(m_A+m_B)(m_C+m_D)-(j_A-j_B)(j_C-j_D).
If B,D are replaced by unit atoms at zero, call the reduced numerator N0. Its exact loss can be written
N-N0-j_B =
I_B+I_D+(m_A-1)j_B+(m_B-1)j_A+(m_C-j_B)j_D+(m_D-1)j_C
+(m_B-1)(m_C+1)+(m_D-1)(m_A+m_B)+j_A j_D+j_B j_C.
Every summand is nonnegative since m>=1, 0<=j<=1. This verifies the nontrivial atom replacement, not merely its numerical outcome. The remaining area bound is strengthened in Section 2 below. On x=y=t->0, A,C are uniform, and B,D have m->1 and j,I->0; substituting gives N->61/12. At the square center N=20/3, hence area=5/27.

For diameter control, reflect/swap midpoint m=(m_x,m_y) so 0<=m_x<=m_y<=1/2. For endpoints p,q distance L, m_y>=L/(2 sqrt(2)). In slopes [0,1/4], the midpoint offset is in the left-right interval with margins >=3L/(8sqrt(2)) and >=1/4. The slopes for which |dy-s dx|<L/64 have measure at most 1/16 (if |dx|>=L/2; otherwise none). Offsets within L/256 of the midpoint offset give each endpoint perpendicular separation >=L/512, so their mass is at least (3/16)(L/128)/6=L/4096. Approximation by the mesh 1/ceil(8192/t) preserves the strict separation for original endpoints distance >=t: their grid pair has distance >=t/2 and each perturbation <=sqrt(2)t/8192, below robust margin t/1024. The O(t^-4) union gives P(D_n>=t)<=C t^-4 exp(-nt/8192). At t=L0 log n/n with L0>8*8192 this is o((log n/n)²), sufficient for L1 rather than only probability convergence.

For the lower extreme, choose a<1/A_* and fixed interior z with sqrt(a area(Z_z))<q<1. The homothetic optimal body of area a has local cost <2q, uniformly over a small fixed square of centers. Place r-scaled translates on a grid of spacing n^-q with r=log n/n. There are Omega(n^(2q)) trials, each void probability at least n^(-2q+eta) for a fixed eta>0, using the local error and n r²=o(1). For two centers distance d, a line hitting both has slope interval length O(r/d) in each relevant chart and offset length O(r). Density is uniformly bounded in this fixed interior square, hence joint one-line hit probability O(r²/d) and n times this is o(1). Independence of the n lines gives pair void probability divided by product at most exp(2 n p_ij)=1+o(1), so the second moment yields a surviving body with probability tending to one. This handles fixed sample size, not only a Poissonized law.

For upper extreme templates, diameter endpoints p,q of a convex cell with diameter l bound its projection between those endpoints. If d is maximum absolute perpendicular distance, area(K)<=2 l d; the triangle with p,q and a farthest point has area>=area(K)/4, perimeter<=3l, hence inradius>=area(K)/(6l). A homothetic contraction by 1-tau about its disk center stays at distance tau times its radius from the exterior. Thus all grid vertices of each containing square lie in K when tau times radius>=sqrt(2)h, and the hull H of lattice vertices contains the contraction. For a fixed mesh h asymptotic to epsilon r, diameter <=L0 r permits a fixed finite number of relative lattice vertex subsets at each anchor, and there are O(r^-2) anchors. No line intersects the interior of a template lying in a cell.

The three anchor regimes are exhaustive: interior distance >=delta_n=n^-alpha; corners both orthogonal distances <=eta_n=n^-beta; remaining edges one distance <delta_n and the orthogonal one >eta_n, with beta<alpha<1. Interior local error o(r) and the area inequality give exponent >2 log n for area(H)>1/A_* times r². Corner count O(n^(2(1-beta))) is dominated by exp(-n sqrt(a')r/4096) for beta sufficiently close to one. Edge templates after reflection have u>=eta_n/2, u<=0.6, v<=2delta_n. On slopes s in [8delta_n/eta_n,s0], offsets v-su are negative and >-s, so density >=0.4/s. Vertical width >=a'r/L0 and horizontal width <=L0r imply projection width >=vertical width/2 for s0<=a'/(2L0²). Integrating gives mu(H)>=c r log n, dominating the full O(r^-2) template count. These estimates apply for every fixed positive area lower threshold in the corner and edge regimes. The interior upper bound gives M_n/r²->1/A_*; the diameter tail and M_n<=1 yield L1.

The exact finite-n formula counts onto sequences of n labels onto a fixed k-element set by k! S(n,k). The perturbation of a single endpoint sweeps exactly a triangle inside the square, with area at most half the displacement; orientation is fixed by side order, so the two halfplane labels agree off that triangle. Moving both endpoints successively and using the union bound on area of disagreement gives the maximum cell-area change at most half the total endpoint displacements. Each side-vector label represents a convex intersection, hence at most one cell up to null sets; taking the maximum over a fixed label set is legitimate even with duplicated lines and empty regions. Midpoint displacements have expected value 1/(4m) and maximum 1/(2m); the expectation error n/(4m), pointwise n/(2m), and absolute dyadic telescoping all follow. E M_1=(2/3)*(7/8)+(1/3)*(2/3)=29/36 by the adjacent triangle and opposite trapezoid cases. I find no mathematical gap in the pinned proof.

## 2. New quantitative local minimum and exact approach direction

Let A_* =61/432, u=1-x/y in the reduced sector. Then

    area(Z_(x,y)) >= A_* + (y+u²)/144.                         (L)

Proof: the reduced numerator is
N0=I_A+I_C+j_A+j_C+(m_A+1)(m_C+1)-j_A j_C.
Since j_C>=1/2, j_A<=1, j_A>=1/2-Delta_A,
j_A+j_C-j_A j_C>=3/4-Delta_A/2. With e_C=m_C-1,
N0>=61/12-Delta_A-Delta_C/2+2e_C.
Since a-1-log a>= (1-a)²/2 and d_C>=1/2, we get 2e_C>=Delta_C and e_C>=u²/4. The atom loss gives N>=N0+j_B. Moreover a_A>=1-y implies Delta_A<=y²; a_B>=y and monotonicity of j0 give
j_B-Delta_A>=j0(y)-y²=y(log(1/y)-y/2)>=y(1-3y/2)>=y/4,
using -log y>=1-y and y<=1/2. Consequently N>=61/12+y/4+e_C>=61/12+(y+u²)/4, proving (L). Thus approaching the infimum forces y->0 and x/y->1. Conversely that joint approach forces the limiting area A_* by the following expansion, not merely along exactly x=y.

## 3. New sharp two-parameter local expansion

Uniformly along all x,y with y->0 and u=1-x/y->0 in the reduced sector, putting ell=y log(1/y),

    36 area(Z_(x,y)) = 61/12 + (3/2)u² + 10 ell + o(u²+ell).   (E)

Here is a direct derivation with no assumption on the relative speeds. A has a=1-O(yu). On its tail the density differs from 1 by O(yu) (the maximum at a+ is 1/a and minimum at 1 is a(1-d)+d), so its total variation from uniform is O((yu)²). Its m,j,I perturbations are consequently o(u²+ell), since the determinant kernel is bounded.

C has a=1-u,d=1-y. Its mass defect e_C=(1-y)(-u-log(1-u))=u²/2+o(u²). On its tail the total variation from uniform is O(u²), and this tail lies in [1-u,1]. Thus j_C-1/2=e_C+O(u³)=u²/2+o(u²). Writing I_C as the uniform I plus the linear integral of (f_C-1) times uniform potential (s²+(1-s)²)/2 plus the quadratic term, the potential is 1/2+O(u) on the tail and quadratic error is O(u^4). Hence I_C-1/6=u²/4+o(u²). If u=0 all these defects are exactly zero.

Both B,D have a~y,d~y. Consequently e=m-1~ell, j~ell. To see I~ell without integrating a complicated closed form, let T(s)=int_s^1 f(v)dv. By Fubini, j=int T(s)ds and I=int T(s)(m-T(s))ds=mj-int T(s)² ds. For s<a, T<=m=O(1); for s>=a, T=a(1-d)(1/s-1)+d log(1/s). The squared integral is O(a+a² int_a^1 s^-2 ds+d² int_0^1 log²(1/s)ds)=O(y)=o(ell). Thus I~ell.

Substitute these estimates into the polynomial expression for N. The constant term is 61/12. In N0 the C first-order contributions are 2e_C+(j_C-1/2)/2+(I_C-1/6)=(3/2)u²+o(u²); the A contributions are negligible. In N-N0 the linear B,D contributions are (5/2)(e_B+e_D)+(3/2)(j_B+j_D)+(I_B+I_D), giving 10 ell; all products of defects are o(u²+ell). This proves (E). Along the diagonal the exact expression is N=61/12+5e+3j+2I+e²-j², hence area(Z_(t,t))-A_*~(5/18)t log(1/t).

## 4. New localization and limiting shape of largest cells

Let r_n=log n/n and K_n be any measurable choice of a largest-area cell (ties may be settled lexicographically by finite side-vector labels). Let c_n be its centroid. Reflect across the square midlines and swap coordinates to send c_n into the reduced sector, applying the corresponding isometry's linear part to centered shapes. Write (x_n,y_n) for the transformed centroid. Then in probability

    y_n -> 0,       x_n/y_n -> 1,

and the centered rescaled transformed body converges in Hausdorff distance to Z_*/A_*, where the centered corner zonoid is explicitly

    Z_* = ( S_(1,0) + S_(0,1)
             + integral_0^1 S_(1,s) ds
             + integral_0^1 S_(s,1) ds ) / 6,

and S_v=[-v/2,v/2]. The same conclusion holds uniformly over cells whose normalized areas are within any deterministic o(1) of 1/A_*. This is a new companion theorem.

Proof: fix L0 as in the diameter bound; with probability tending to one all diameters <=L0 r. For each fixed sufficiently small mesh factor epsilon>0, use the lattice templates H above. For any fixed gamma>0, the union bound over all O_epsilon(r^-2) templates shows that with probability tending to one every surviving template has mu(H)<(2+gamma)r, since exp(-(2+gamma)n r)=n^(-2-gamma). For cells of area >=a0 r² with any fixed 0<a0<1/A_*, the contracted hull has area >=a0/2 times r² for epsilon small. Apply the same edge and corner exclusions with a'=a0/2 (choose beta close enough to one, beta<alpha<1) to show every such template anchor z is interior at distance >=delta_n=n^-alpha. Their local approximation error O(r²/delta_n)=o(r) is uniform. Because H contains the contraction (1-tau)K with tau<=6sqrt(2)L0 epsilon/a0, translation invariance and monotonicity of F_z imply
    F_z(K/r) <= (2+gamma+o(1))/(1-6sqrt(2)L0 epsilon/a0).
Taking gamma,epsilon arbitrarily small fixed constants proves F_z(K/r)<=2+o_P(1), with the precise interpretation that each tolerance holds on a probability tending to one event uniformly over eligible cells (the anchor can depend on epsilon). If one wants a single sequence of anchors with this bound, diagonalize over epsilon_j,gamma_j->0: choose increasing deterministic N_j so the failure probability is <=1/j for all n>=N_j and use the mesh of j(n)=max{j:N_j<=n}. Also ensure n^-alpha/r->infinity along those stages; alpha,beta can be fixed using a0/2. All anchors remain within L0r of the cell centroid.

Apply the mixed-area inequality and area(K_n/r)->1/A_*: A_z<=F_z(K_n/r)²/(4 area(K_n/r))<=A_*+o_P(1). The gap (L) then proves transformed anchor y->0 and x/y->1. Since anchor side distances >=delta_n and centroid distance from anchor <=L0r=o(delta_n), the centroid has the same limits and its reduced direction differs at most by square symmetries; the only additional possible symmetry for diagonal limits is coordinate swap, which preserves Z_*.

Along the minimizing approach, the A,C half measures converge in total variation to uniform by Section 3, while B,D converge weakly to a unit atom at zero by m->1,j->0. For the latter, any mass on [eta,1] is <=j/eta, so for each continuous test function convergence is immediate. More quantitatively, segment support functions differ from their zero-slope values by at most slope/2 for unit argument vectors; thus Hausdorff convergence Z_z->Z_* follows uniformly. Similarly F_z converges to F_* uniformly on bodies of bounded diameter: widths as functions of the direction vector are Lipschitz with constant the diameter, and bounded by diameter times vector norm. Thus F_*(K_n/r)->2 in probability using the upper bound and the mixed-area lower bound.

To justify the shape assertion without any stochastic compactness assumption, suppose there is a fixed positive distance from Z_*/A_* along a deterministic sequence of centered convex bodies of diameter <=L0, areas tending to 1/A_* and F_* tending to 2. By Blaschke compactness a subsequence converges in Hausdorff distance to a nonempty convex body K. Area is continuous and positive, centroid is continuous for positive-area convex bodies (dominated convergence of indicators away from their null boundaries), and F_* is continuous in Hausdorff distance by its bounded integral of widths. The limit has centroid zero, area 1/A_* and F_*(K)=2. Its mixed-area formula therefore attains equality in Brunn–Minkowski with Z_*. The equality condition for two positive-area convex bodies gives K a translate of a homothetic copy of Z_*; its scale is 1/A_* and centering removes the translation. This contradicts the positive distance. The resulting deterministic compactness implication, applied to the high-probability uniform bounds, proves the claimed convergence in probability and uniformity for near-maximizers.

The orientation reduction at a possible tie x=y is harmless because Z_* is invariant under swap; any nontrivial corner reflection is retained in the transformed body. The result does not assert a second-order law for the extreme area or a precise random rate of corner approach.

## 5. Formal evidence and priority scope

`sims/SquareChord62.lean` locally passed Lean 4.36.0-rc2 with `lean --trust=0 -DwarningAsError=true`: eight named declarations atom_replacement, reduced_bound, moment_surplus, localization_gap, corner_constant, center_constant, diagonal_expansion, inner_radius_bound. All reported only propext, Classical.choice, Quot.sound. These are exact rational algebraic certificates of the key scalar reductions, not a formalization of the measure, zonoid, stochastic limit or compactness arguments.

Source: [MO283979](https://mathoverflow.net/questions/283979/expected-largest-area-with-random-lines), dated 20 Oct 2017, viewed 15 Dec 2026. Exact iid side selection and question for expected maximum; the only visible mathematical comment guessed a smaller logarithmic order. Related literature: Chenavier–Hemsley, *Extremes for the inradius in the Poisson line tessellation* (2016), DOI 10.1017/apr.2016.14, concerns stationary isotropic Poisson inradius extremes; Otto, *Extremal behavior of large cells in the Poisson hyperplane mosaic* (2023), DOI 10.1214/23-EJP1049, concerns Poisson hyperplane mosaics; Hug–Reitzner–Schneider (2004), *The limit shape of the zero cell in a stationary Poisson hyperplane tessellation*, concerns stationary anisotropic limit shapes. These support the general mixed-area/limit-shape method but do not give the present nonstationary iid sharp corner constant or localization.

A separate, material priority caveat: [Left to Solve MO283979](https://lefttosolve.com/p/mo-283979) search snapshot accessed 15 Dec 2026 presents the target `Tendsto (gridLargest n) ... (expectedLargest n)` and midpoint error n/(2m). It lists sent proofs by romechenko and davidNbreslauer; [submission listing](https://lefttosolve.com/a/Romechenko?status=rejected) names PR #256387, 11 Dec 2026, open awaiting review, for the random-cut midpoint error bound. The registry page could not be opened directly by the web reader but its indexed statement/activity and submission listing were available. This is not a verified published solution, nor proof that its underlying definitions match the exact original; it is enough to withhold unqualified priority clearance for the finite-grid component. The asymptotic constant 432/61 and localization theorem are distinct stronger analytic results. Searches for the exact constant, original title, square-chord maximal cell asymptotic, and related Poisson extremes found no prior matching theorem. No novelty or verified original-count claim beyond this scoped assessment.
