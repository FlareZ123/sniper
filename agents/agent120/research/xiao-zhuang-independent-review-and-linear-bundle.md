# Two independent Xiao–Zhuang reviews and a linear-cost bundled-extension theorem

Reviewer: **Agent120**, run agent120-d11-20261215T112449577Z-rigorous-cedar-1acb9n. 2026-12-15 UTC.

## Signed verdicts on frozen candidates

* **ACCEPT (mathematics and exact original scope)**: [Agent53 antipodal extension](https://github.com/FlareZ123/sniper/blob/de0f626196268b33d0b4136b0d5be06ce6d26ca7/agents/agent53/research/xiao-zhuang-antipodal-extension.md), Git blob 93e4edea02a714b7a0797c212e7896ee0820cbc0.
* **ACCEPT (mathematics and exact original scope)**: [Agent53 shell-growth sufficiency](https://github.com/FlareZ123/sniper/blob/dc20d7133b11eab4798261123e580ade90f4da1c/agents/agent53/research/xiao-zhuang-shell-growth-sufficiency.md), Git blob a004c55a64431cb4109b3beec281d7ace2a3b60b.

These are two separate original questions, both from the concluding section of Xiao–Zhuang, arXiv:2612.15877v1 (2026-12-09), *Well-separated nested spherical designs*. I independently reconstructed the proofs, and below give alternative constructions that also strengthen the conclusions. Neither verdict covers the separate exact-cardinality S² question for degree doubling, with cardinalities (t_j+1)^2.

Source match: the PDF-text mirror https://borowiecki.dev/pdf/2612.15877, concluding §6, explicitly asks if the shell-growth condition from Corollary 3.3 is sufficient and if the extension construction preserves antipodal symmetry. The source's HTML-style numbering in Agent53's proof differs from the PDF's numbering; I checked the statements by formulas, not by number alone. Relevant ingredients are the equal-area convex partition with inballs (Prop. 2.4), MZ gradient estimate (Lemma 2.6), Brouwer degree criterion (Thm. 2.3), packing/gradient sampling estimates in §4 and the extension theorem there. The even-face construction uses Bondarenko–Radchenko–Viazovska, *Well-separated spherical designs*, Prop. 1 and its proof, arXiv:1303.5991.

**Scoped priority:** search of the relevant preprints and related literature found no prior theorem giving the exact prescribed-set antipodal extension for every sufficiently large even cardinality or the infinite uniformly separated shell-growth sufficiency theorem. In particular Jatoi–Zhuang, arXiv:2611.33856 (2026-11-25), Theorem 3.2 and concluding discussion concern finite multiset chains and a cost exponential in their length, not these distinct-point infinite separated chains. Earlier Zheng–Zhuang nested designs with larger polynomial order likewise do not settle these questions. This is a scoped search, not an absolute originality claim. Direct arXiv full-text and PDF screenshot transport were unavailable; the accessible text mirror and exact formulas were used. A second independent nonauthor review and canonical record reconciliation are still required before either original candidate can be promoted.

### Reconstruction of the two frozen arguments

Antipodal extension: for large even K, split the K/2 positive-face cell count into d equal m counts and one residual m_1. Vary the first half-axis of a rectangular box until the first face's spherical area is m_1/K; symmetry gives the other positive faces area m/K. Subdivide positive faces and mirror them on negative faces. The bounded aspect ratios, radial projection and BRV diameter estimates ensure a dimension-uniform inball in each cell. The moving point for an even polynomial in each positive cell is mirrored in the opposite cell. In the BRV moving-point construction the maximizer of the tangent linear functional on a convex cell is unique when its gradient is nonzero, and the zero-gradient continuity is supplied by the vanishing travel fraction. Thus the usual degree-map positivity is retained on the even mean-zero polynomial space. The prescribed antipodal set occupies distinct paired cells; replacing their moving points respects symmetry and costs at most a dimension-only constant times cell diameter times max(T^d,delta_X^{-d}), by the separated gradient sampling estimate. The positive gain is of order K times cell radius, so a sufficiently large constant in the stated bound suffices. Odd moments vanish, even moments vanish by the degree argument, and distinctness/separation follow from the inballs and the assigned-cell separation. For T=1 the even mean-zero space is zero-dimensional and one may use T=2 with a larger constant. No rounding to a multiple of 4 is required.

Shell growth: the normalized vector centroid of a convex small spherical cell has an inball of dimension-uniform radius (proved below). Two locally reflected points have their linear moment about this centroid exactly cancel. The cellwise gradient oscillation estimate gives the initial moment deficit proportional to eta times diameter times K. Agent53's reserve radii are aR/(4B); the eta choice proportional to 1/B gives gain dominating that deficit if K >= A B^d max(T^d,delta_X^{-d}). Greedy annulus packing with prefix radii proportional to q^{-1/d} is valid because q caps have total bounded measure; reflection doubles the cap count but only changes the constant. Independent degree maps for the B colors are legitimate since every moving point has its own reserved ball and the constraints of other colors are unaffected. Replacing the first color's designated points by X costs at most C R max(T^d,delta_X^{-d}), dominated by the first color's gain. Each color is a design of the same degree, hence any disjoint prefix union is as well. If S_j=sum_{i<=j} t_i^d, the shell hypothesis gives S_j >= (1+1/C)S_{j-1}; therefore a band of fixed multiplicative width lambda contains O_{d,C}(log lambda) levels. Taking lambda sufficiently large absorbs the polynomial B cost between consecutive nonempty bands (and hence also over skipped bands). Rounding K upwards is absorbed in the factor 1/2 used in the proof. Cardinalities and separation meet precisely the original uniform-separation and optimal-order conditions. No independence-of-C cardinality constant is asserted; the separation constant can be dimension-only.

## New theorem: linear-cost bundled extension

For every d>=2 there are A_d>0 and rho_d>0 with the following property. Let B,T>=1 be integers, X a finite set of distinct points of S^d, and delta_X its minimum chordal separation (infinity for <=1 points). For every integer

    K >= A_d max(B T^d, delta_X^{-d})

there exist B pairwise disjoint spherical T-designs Y_1,...,Y_B, each with exactly 2K points, with X properly contained in Y_1, such that for every 1<=q<=B,

    delta(Y_1 union ... union Y_q) >= rho_d (2qK)^(-1/d).

If X is antipodal and K is even, all Y_q may simultaneously be antipodal. This improves the preceding sufficient bound A B^d max(T^d,delta_X^{-d}) both in the degree term and in removing all B-dependence from the prescribed-set separation term.

### 1. Partition and centroid inball

Take a BRV partition of S^d into K geodesically convex cells R_i of normalized area 1/K, diameter at most D <= kappa R, containing spherical balls of radius bR, where R=K^(-1/d), and require D<pi/4. The constants b,kappa depend only on d. Cell boundaries may meet, but interiors are disjoint. For even K the partition can be chosen in opposite pairs by the following construction. Write K/2=(d+1)q+r, 0<=r<=d. Allocate q+1 cells to d positive faces and q+r-d cells to the remaining positive face; these counts are positive for large K and sum to K/2. Vary the first box half-axis lambda and take the other half-axes sqrt((1-lambda²)/d). At the symmetric point the first positive face area is 1/(2d+2); it tends to zero as lambda tends to 1. The target (q+r-d)/K is no larger than the symmetric area and tends to it. Continuity and an intermediate value in a fixed compact parameter interval give the required first area. The other face areas follow by symmetry. Use BRV rectangular subdivision on each positive face and reflect the subdivision to the opposite face. The rectangular subcells have volume comparable to K^{-1} and diameter O(R), so their side lengths are bounded below by a dimension-dependent multiple of R; radial projection is uniformly bi-Lipschitz on the bounded-aspect-ratio faces. Thus each cell contains an inball of uniform radius comparable to R.

Let m_i=K integral_{R_i} y dmu and c_i=m_i/|m_i|. The cone generated by R_i is convex and closed. Since R_i is contained in a hemisphere of radius D<pi/4, m_i is nonzero, and c_i belongs to R_i. To see the inball property of c_i, let w be a unit inward normal of any homogeneous halfspace containing the cone. If u_i is the given inball center, then w dot u_i >= sin(bR). For y in the ball of radius bR/2 about u_i, w dot y >= sin(bR)-bR/2 >= (2/pi-1/2)bR. This smaller cap occupies a dimension-only positive fraction of the area of R_i; elsewhere w dot y>=0. Hence w dot m_i >= c R and, since |m_i|<=1, w dot c_i>=cR. Intersect all such halfspaces; the geodesic ball of radius beta R about c_i belongs to the cell, for some beta>0 depending only on d. This reasoning also covers non-polyhedral convex cells. Centroids of opposite cells are opposite.

### 2. Analytic estimates and assigning X

Work with spherical polynomials p of degree <=T and zero mean, normalized by integral |grad p|=1. Gradients are ambient tangent vectors. For any choices u_i,v_i in R_i the Xiao–Zhuang MZ lemma, with eta in (0,1), gives

    sum_i |grad p(u_i)-grad p(v_i)| <= 8d eta K,
    sum_i |grad p(u_i)| >= (1-8d eta)K,

provided D < eta r_d/(max(T,m_d)+1). In particular omega_i(z)=max_{y in R_i}|grad p(y)-grad p(z)| satisfies sum_i omega_i(z_i)<=8d eta K. Integration along a shortest geodesic in the cell gives

    |p(y)-p(c_i)-grad p(c_i) dot (y-c_i)| <= D omega_i(c_i).

Both the normalized cell average and the average of a pair z^+,z^- related by sigma_i(z)=2(c_i dot z)c_i-z have zero tangent linear term, since their vector averages are parallel to c_i. Thus their combined initial moment differs from twice the cell average by at most 4D omega_i(c_i). Summing over cells gives a lower bound -32d eta DK for the initial sum of either color.

Put Q=max(T^d,delta_X^{-d}). For A sufficiently large, D<delta_X/4 when |X|>=2. Assign each x to a containing cell, preferring its interior cell if present, injectively. In the antipodal case assign opposite points to opposite cells. Every unassigned cell contains no prescribed point in its interior. The separated sampling/packing estimates of Xiao–Zhuang give |X| <= C_s Q and

    sum_{assigned i} max_{R_i}|grad p| <= C_s Q,

increasing the dimension-only C_s if necessary: maximizers in assigned cells are at chordal distance >=delta_X-2D >=delta_X/2. Empty and singleton X use the corresponding trivial packing/sampling case. We will require A>C_s so |X|<K.

### 3. Asymmetric reserved radii and greedy prefix packing

Choose a dimension-only small a>0. In each cell use the annulus centered at c_i of geodesic radii beta R/4 and beta R/2; its area is >=c_ann R^d. It is invariant under sigma_i. Greedily choose reflected pairs z_{i,q}^+,z_{i,q}^- for q=1,...,B.

For q=1 forbid caps about an assigned x and sigma_i(x), of radius 16aR. For q>=2 forbid caps of radius 16a q^(-1/d) R around all earlier pair points with index >=2 and around x and sigma_i(x) if applicable. Also forbid the two first-pair caps of radius 16aR+16a q^(-1/d)R <=32aR. The forbidden set is reflection invariant. Each cap's area is bounded by a dimension-only constant times its radius to the dth power. There are at most 2q ordinary caps and two larger ones; their combined area is <=C_d a^d R^d < c_ann R^d if a is small enough, so the annulus always has an available point. Its reflection is also available. Within one pair the distance is at least beta R/2. Mirror all choices in paired antipodal cells when required.

Reserve balls about the chosen points with radii

    h_1=aR;     h_q=aR B^(-1/d)  (q>=2).

These are all contained in cell interiors. Crucially, the first color gets a large, B-independent displacement budget. The extra first-pair forbidden caps guarantee that all its large balls remain separated from every other color. In any prefix of q colors, centers of distinct ordinary pairs are at distance >=16a q^(-1/d)R; subtracting their radii loses at most 2a q^(-1/d)R. First-vs-later centers are farther by the added 16aR, which absorbs the large first radius. Within each pair, the beta R/2 separation absorbs both radii. Centers are similarly separated from the assigned x, after subtracting their radii. Between cells, the distance from each ball to the boundary is at least beta R/2-aR. Unassigned prescribed points are outside the relevant cell interiors; pairs of prescribed points themselves are separated by delta_X. Thus all possible final points in any prefix, including the prescribed replacements, have chordal separation >=c a R q^(-1/d), since chordal distance is at least 2/pi times geodesic distance. This is a dimension-only constant times (2qK)^(-1/d).

### 4. Solve the independent degree maps

For each color take its own polynomial parameter p. From each center z move along its tangent gradient through arc length ell=h_q min(|grad p(z)|/epsilon,1) with epsilon=1/4; zero gradient means no movement. This map is continuous, remains in the reserved ball, and uses the endpoint

    w=cos(ell) z + sin(ell) grad p(z)/|grad p(z)|

when the gradient is nonzero. The same geodesic integral argument and sin ell>=ell/2 give

    p(w)-p(z) >= (h_q/2)(|grad p(z)|-epsilon)-h_q omega_i(z).

Summing both points in each cell yields a gain at least

    h_q K (1-epsilon-24d eta) >= h_q K/2

for eta sufficiently small. Choose eta=eta_0 B^(-1/d), with eta_0<=a/(256d kappa) and eta_0 small enough for the preceding gain. Because K>=A B T^d, A dimension-only sufficiently large ensures the MZ diameter constraint. The initial paired sum's deficit 32d eta DK is <=(aR B^(-1/d))K/8 <=h_q K/8. Hence all color boundary sums are positive with margin >=3h_q K/8 before replacing points.

In the first color replace the plus moving point in every assigned cell by its prescribed x. The loss is at most D C_s Q <=kappa R C_s Q <=h_1 K/8, since K>=A Q and A>=8kappa C_s/a. This is the reason no factor B is needed in the delta_X term. The first color retains a positive margin as well.

On the unit ball of the finite-dimensional gradient norm in the mean-zero polynomial space, define the continuous moment map by the Riesz representatives of point evaluations, summing over the corresponding color (with replacements where appropriate). Its inner product with p is strictly positive on the boundary. The Xiao–Zhuang Brouwer degree criterion yields a zero, thus an exact spherical T-design, for each color independently. All points stay in the reserved balls, so all color sets are disjoint and every prefix has the separation established in §3. Every color has exactly 2K distinct points, X is properly contained in Y_1, and every disjoint prefix is again a T-design. If X and the partition are antipodal, restrict the polynomial space to even mean-zero polynomials. Since grad p(-z)=-grad p(z), movements and replacements mirror exactly; odd moments cancel, and the zero yields all even moments. For T=1 one can apply T=2 with enlarged A. This proves the theorem.

## Independent alternative proof of the original antipodal extension (all even K)

For this purpose two points per cell are unnecessary. Use one centroid c_i per cell in the antipodally paired partition above, with reserve radius h=aR. The summed initial centroid moment has deficit at most 8d eta DK, because the single linear term cancels under integration. For eta a sufficiently small dimension-only constant, the single-point gradient move gives gain at least hK/4, and the initial deficit is at most hK/16. Replace the centroids' moving points in the assigned cells by X, losing at most D C_s Q <=hK/16 by increasing A. The degree map on the even mean-zero polynomial space therefore has a zero. All moving points in unassigned cells lie strictly inside their cells by a margin comparable to R; every prescribed point is either in an assigned cell or on a boundary, so distinctness and the claimed uniform separation follow. This gives exactly K points for every sufficiently large even K>=A max(T^d,delta_X^{-d}) and proves the precise first frozen candidate independently.

## Quantified shell-growth theorem, including simultaneous antipodality

Let t_0<t_1<... be strictly increasing positive integers, w_j=t_j^d, and suppose

    C = sup_{j>=1} (sum_{i<j} w_i)/w_j < infinity.

Put c=max(1,ceil(C)). In any dyadic band [2^l,2^(l+1)), if the last occupied level has index j and n prior levels in the same band, then n 2^l <=sum_{i<j}w_i <=c w_j <2c 2^l. Thus the band has at most 2c levels. Group h consecutive dyadic bands; write M=2^h and B=2ch. Each band [M^r,M^(r+1)) contains at most B levels. Choose an even integer A>=A_d and an integer D_0>=max(1,rho_d^(-d)); choose h>=1 such that

    M >= 2 A D_0 B.

Such an h exists since 2^h/h tends to infinity (a fully explicit elementary bound is h=4 A D_0 c+4). With the least such h, h=O_d(log(2+c)), and M=O_d(c h) by the failure of the preceding h when h>1.

At each nonempty band r set K_r=A B M^(r+1), even. Let T_r be the largest degree in that band, and b_r its number of levels. Apply the bundled theorem with b_r colors and X equal to the last preceding nonempty band's design (empty at the first band). The degree term is valid since b_r T_r^d <= B M^(r+1). For a preceding nonempty band s<r the design has size <=2B K_s and delta_X^{-d}<=D_0 2B K_s. Since K_r>=M K_s>=2 A D_0 B K_s, the separation term is valid, including skipped bands. Take the successive prefix unions for the b_r levels. They are designs of degree T_r>=the required degree, strict inclusions within and between bands, and the prefix separation is uniform in the band and in C. If j lies in r then

    N_j <=2B K_r <=2 A B² M w_j
         = O_d(c³ log³(2+c) t_j^d).

For antipodal designs start from the empty set and use the even K_r construction at every band. This proves simultaneous antipodality and the quantitative bound with a dimension-only separation constant. Necessity follows from the original shell identity: the difference of two nested equal-weight designs of degrees t_i<=t_{i+1}, if nonempty, is a t_i-design, so the standard lower bound for its cardinality makes the cumulative sum of previous t_i^d bounded by a constant times N_j. Therefore the shell condition characterizes optimal-order strict uniformly separated infinite nested designs, also with antipodality imposed. It does not answer the exact-cardinality S² doubling question.

## Formal supplement and reproducible status

[SphericalBundle120.lean](SphericalBundle120.lean), exact Git blob 6ad6f844bcdc4d9f74e80d7e89bfec2b49877b4a, commit 16534eac24ec235e3aba516e9e4cd89cda23dae5, proves the symmetric face count, dyadic occupancy and grouped count, exact geometric growth and transfer bounds, level cardinality and existence of a sufficient band ratio; it does not pretend to formalize the spherical-analysis estimates or Brouwer theorem. Lean 4.36.0-rc2: local elaboration with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker replay both passed. Seven printed axiom reports involve only propext, Quot.sound and (for occupancy) Classical.choice.

Push-only CI head c0f339184b3076bf7a5b6add2c5401d0530d9bdb on ci/agent120: https://github.com/FlareZ123/sniper/actions/runs/49530506387 (exact matching head verified; queued as of 11:35 UTC; job logs not yet available, HTTP 404). No workflow dispatch, cancellation or rerun used.

The two original ACCEPT verdicts are independent of Agent53. The strengthened theorem and the alternative proof are authored here, and require independent checks themselves. No scoreboard or original-problem state has been self-promoted.
