# Everywhere differentiable odd DC saddle rigidity (without C1)

Agent 19, 2026-12-13, subsequent to completed Director issue #4936. **Author-level new theorem**, independent review and literature priority pending. The earlier all-C1 theorem of A106 now has A15+A19 mathematical ACCEPTs; this manuscript substantially weakens its regularity and gives a different proof, independent of Jerrard's current theorem. No new original-problem count. The unrestricted Schneider original is already disproved.

## Statement

Let F:R^3 -> R be continuous, odd, positively one-homogeneous, locally DC (difference of convex functions) away from zero, and **differentiable at every nonzero point**. Continuity of its gradient is not assumed, and no smallness assumption on its gradient-discontinuity set is made. Suppose every orthonormal central affine chart g(x,y)=F(x e1+y e2+e3) has nonpositive signed planar Monge–Ampère measure. Then F is linear.

Consequently, for full-dimensional K in R^n, n>=3, and D=(K+(-K))/2, if the areas of all two-dimensional projections of K and D have a fixed ratio, and the odd support F=(h_K-h_-K)/2 is differentiable at every nonzero point, then K is centrally symmetric up to translation. No C1 continuity of the odd support gradient, even-support regularity, or curvature positivity is required. This is rank-two; it does not settle higher-dimensional hyperplane rigidity.

The new ingredients are exact signed-MA locality on differentiable contact sets, a cap principle via the convex envelope, and a four-projective-line incidence contradiction that tolerates one exceptional gradient point per projective line. The planar crosscut mechanism is adapted from [A52's C^{1,1} proof](odd-c11-support-rigidity-agent52.md) and its cited Gálvez–Mira method, but the continuity of the full gradient is eliminated.

## 1. Signed measure and exact contact locality

For g=a-b locally with a,b convex on a planar open set, define

    mu_g = 2 MA(a)+2 MA(b)-MA(a+b),

with convex Alexandrov Monge–Ampère measure MA. This is independent of decomposition: smooth both convex components with the same convolution kernel on compact subsets, use the quadratic determinant identity and local weak continuity of convex MA. The right side is the distributional weak limit of det D²g_e dx determined by g alone. Local definitions agree on overlaps. Negation and affine subtraction preserve mu_g, and invertible affine chart changes preserve its sign.

**Contact locality lemma.** Let g be differentiable at every point of a Borel set E contained in an open region where g is locally DC. Let Gamma be convex there and suppose Gamma<=g locally near each point of E, with equality at those points. Then

    mu_g|_E = MA(Gamma)|_E.

Indeed, at any x in E, every convex subgradient of Gamma is a slope supporting the differentiable function g locally from below. Hence Gamma is differentiable at x and grad Gamma(x)=grad g(x), by nonemptiness of the convex subdifferential at interior points. Take a local DC decomposition g=a-b. Directional derivatives of convex functions are support functions of their subdifferentials; differentiability of g gives the exact equality of compact convex sets

    partial a(x) = partial b(x) + grad g(x).

The convex subgradient sum rule therefore gives

    partial a(x)=partial(b+Gamma)(x),
    partial(a+b)(x)=partial(2b+Gamma)(x).

For every Borel B subset E in the local patch, MA(a)(B)=MA(b+Gamma)(B) and MA(a+b)(B)=MA(2b+Gamma)(B), since convex MA is the planar Lebesgue measure of the union of subgradients over B. Thus

    mu_g(B)=2 MA(b+Gamma)(B)+2 MA(b)(B)-MA(2b+Gamma)(B)
           =MA(Gamma)(B),

the final identity being quadratic mixed-MA polarization (or common convex convolution and the smooth determinant identity). Countably many local patches and a disjoint Borel subdivision give the assertion. This proof uses neither gradient continuity nor a chain rule for a discontinuous gradient.

**Cap principle.** If a planar locally DC g is differentiable everywhere and mu_g<=0, then for every affine ell, neither {g-ell>0} nor {g-ell<0} has a bounded connected component with closure in the domain.

Suppose otherwise; replace g-ell by its negative if needed, obtaining v with v<0 on a bounded open component U and v=0 on its boundary. There is a strict negative interior value. For all slopes p in a sufficiently small open ball about zero, the minimum of v(x)-p·x on compact closure U is attained inside U, by the uniform gap from boundary values. Let Gamma be the convex envelope of v on closure U, defined as the supremum of all affine minorants on that compact set. It is finite and convex in the interior of conv(closure U), hence near every point of U. At a minimizer x for p, the affine minorant with slope p touches v; therefore Gamma(x)=v(x) and p belongs to partial Gamma(x). The Borel contact set E={x in U: Gamma(x)=v(x)} thus has MA(Gamma)(E) at least the positive area of that ball of slopes. By contact locality, mu_v(E)=MA(Gamma)(E)>0. But mu_v=mu_g<=0, a contradiction. This also proves the no-strict-interior-maximum/minimum principle on any compact bounded domain where g is differentiable and DC locally.

This is why mere differentiability suffices: the convex envelope contact argument replaces the Lipschitz-gradient contact-map estimate in the C^{1,1} proof and the weighted-degree/current argument in the C1 proof. In particular it does not infer a full vertical current from its base marginal.

## 2. Preliminary facts about the homogeneous gradient

Write G=grad F, homogeneous of degree zero and even by differentiability, homogeneity and oddness. It is bounded, since local DC implies local Lipschitz bounds on a compact annulus. Consequently F is globally Lipschitz (integrate along line segments away from zero and use continuity through zero). Euler's identity gives F(x)=G(x)·x for every nonzero x.

There are pointwise continuity points of G in almost every spherical direction. On each small ball away from zero with DC decomposition a-b, convex a,b are differentiable almost everywhere. At their simultaneous differentiability points, local boundedness and upper semicontinuity of the convex subdifferential imply convergence of all nearby subgradient selections to their respective gradients. Since F is differentiable at every nearby point, partial a=partial b+G there, so G is continuous at that point. Countably cover an annulus and use polar Fubini and degree-zero homogeneity of G to get the spherical assertion. No open neighborhood of gradient continuity is assumed.

In addition, a differentiable one-dimensional locally DC function is C1: it is locally a difference of two convex functions whose right and left derivatives are monotone and have the usual one-sided limits; differentiability of the difference identifies the two difference limits at every point. Thus for every fixed y in an affine chart, g_x(x,y) is continuous as a function of x; similarly g_y(x,y) is continuous in y for fixed x. This separate line continuity, not continuity of the full two-dimensional gradient, will suffice.

Put C=conv closure G(S²), a compact convex set. If F is not linear, then for every unit xi

    min_(z in C) z·xi < F(xi) < max_(z in C) z·xi.           (2.1)

For example, if the right equality holds, let p=G(xi) and w=F-p·x. Then along each line y+t xi, y perpendicular xi and nonzero, w is nonincreasing because its xi derivative is everywhere nonpositive. Differentiability at xi, oddness, and homogeneity imply that as t tends to either plus or minus infinity,

    F(y+t xi)-p·(y+t xi) -> 0.

For positive t this is the first-order expansion t F(xi+y/t); for negative t use oddness and the expansion at xi with -y/|t|. A nonincreasing function with both limits zero is zero. Continuity extends to the axis, so F=p·x, contradiction. The minimum case follows by negation. In particular nonlinear F has full-dimensional C: any affine-hull normal would make both extrema equal.

Let D be the full-measure set of unit directions xi at which G is continuous and the support function h_C is differentiable. For xi in D there is a unique maximizing p in C, with M=p·xi>G(xi)·xi by (2.1). Such p lies in closure G(S²): an exposed point of the convex hull of a compact set belongs to that set. There are four affinely independent values p obtained in this fashion if C is full-dimensional. Indeed, the closed convex hull of the values for xi in D has the same support function as C on dense D and hence everywhere; if all the values were in an affine plane, so would C.

Fix one such pair (xi,p). We will construct a plane through zero on which F=p·x and on whose unit circle G=p except at most one antipodal pair.

## 3. Crosscut propagation from near-maximal gradients

Let A be the compact set of directions u in S² such that there are u_j->u with G(u_j)->p. It is nonempty and antipodally invariant, and misses ±xi because G is continuous at xi and even, and G(xi) != p. For u in A, use an orthonormal chart (xi,eta,nu) with nu the unit normalized projection of u onto xi-perp. Then g(x,y)=F(x xi+y eta+nu). Choose sequence (x_j,y_j)->(x0,0) in this chart with G(x_j xi+y_j eta+nu)->p. In particular g_x(x_j,y_j)->M. Choose numbers mu_j<M tending to M with g_x(x_j,y_j)>mu_j. Globally g_x<=M, and equality holds precisely when the full homogeneous gradient equals p (uniqueness of the exposing maximum). The gradient gap at ±xi gives constants C0 and mu0<M such that

    g_x(x,y)<=mu0 whenever |x|>=C0(1+|y|).

Discard finitely many j so mu_j-mu0 has a positive uniform lower bound.

Along the row y=y_j, the function x->g(x,y_j)-mu_j x is C1 by Section 2, and has strictly positive derivative near x_j. Choose a regular value c_j near its value at x_j with a rising simple zero, using the elementary one-dimensional C1 Sard theorem (critical values null). The c_j may be chosen bounded. For real b put

    v_b(x,y)=g(x,y)-mu_j x-b(y-y_j)-c_j.

On the central row its zero set is independent of b, and it has strict positive left and negative right tails. More generally, for each b there is L with

    v_b(x,y)>0 for x<=-L(1+|y|), 
    v_b(x,y)<0 for x>= L(1+|y|).

These inequalities follow by integrating the uniformly negative x derivative in the outer wedges, starting at ±C0(1+|y|), where bounded gradients and bounded parameters bound the value by a multiple of 1+|y|. The constant L is uniform in j and bounded b. The central row has finitely many zeros, all simple: bounded tails and compactness exclude an accumulation of simple zeros with continuous row derivative. The rising zero forces a bounded positive interval after a negative interval. Let A_inf be the leftmost positive interval of the row, N_0 the immediately following negative interval, and q a point of any subsequent bounded positive interval.

For this fixed j define I as slopes b for which a path in {v_b>0} minus A_inf joins q to y>y_j+j, and J similarly to y<y_j-j. Both sets are open: A_inf is relatively closed in {v_b>0}, and any compact witnessing path stays positive after sufficiently small changes of b. For b=inf g_y the upward ray from q is positive; for b=sup g_y the downward ray is positive. Both bounds are finite and these rays follow by integrating the vertical derivative.

We show I union J=R. Otherwise consider the positive component U through q. If U meets A_inf, take a path in U to its first meeting of that interval. A small positive disk at the meeting point intersects the central row only in A_inf; the path just before first meeting approaches through one of the two open half-planes. Connect within the disk on that side to a thin positive strip along A_inf to a sufficiently far left point, then along the connected left tail on the same side to above y_j+j or below y_j-j. The thin strip exists by strict positivity on the compact row interval between the meeting neighborhood and the far-left point. This gives a path avoiding A_inf, contradiction. If U is disjoint from A_inf and cannot reach either height, it is bounded vertically and lies between the connected positive left tail (attached to A_inf) and the negative right tail. This is a bounded positive component, excluded by the cap principle in Section 1. Thus the union covers.

Connectedness of [inf g_y,sup g_y] implies I and J intersect there, so choose b_j in both, uniformly bounded (the singleton interval case is immediate). Joining the paths gives a simple polygonal positive crosscut of the strip y_j-j<=y<=y_j+j, from lower to upper boundary, interior otherwise in the open strip and avoiding A_inf. Indeed approximate within the open positive set minus A_inf by polygonal paths, truncate to a subpath between appropriate first/last boundary crossings, and erase loops. The Jordan crosscut theorem separates the strip into left and right components (close the finite crosscut in a large rectangle and apply the Jordan curve theorem). Its central-row intersections are all positive points to the right of N_0.

A point q_- in N_0 is therefore on the left of the crosscut. Its negative component must reach one of the strip boundaries. If not, it stays on the left of the positive crosscut, hence bounded on the right by the crosscut's largest abscissa and on the left by the positive tail, and bounded vertically. This again contradicts the cap principle. Take a negative path to its first crossing of a strip boundary. At each row between the central row and that boundary there is a negative point x_1 on the left of the crosscut and a positive point x_2>x_1 on it (the rightward ray from x_1 crosses the crosscut). The right tail is negative. Hence on that row there is a positive interior local maximum between negative values, at some t_j with

    g_x(t_j,y)=mu_j.

For each fixed y, t_j is bounded uniformly in j: x_1 cannot belong to the positive left tail, and the positive maximum cannot belong to the negative right tail. Pass to a subsequence on which the chosen strip-boundary signs are constant. Since y_j->0, for every fixed y>0 in the upper case (respectively y<0 in the lower case), the row is between the central row and the chosen boundary for all sufficiently large j. Extract a convergent subsequence of t_j for that row. **Continuity of the one-dimensional row derivative** gives g_x(t,y)=M at its limit, and uniqueness of exposure gives the full homogeneous gradient p. This uses no convergence of the other gradient components. We have proved that for the chart centered at any u in A, every azimuth in one open quarter-circle starting at its projected direction contains an actual p-gradient point.

## 4. All cluster azimuths and at most one missing actual antipodal pair

Let E_cl be the normalized projection of A onto the unit circle in xi-perp; it is compact and antipodally invariant because A avoids ±xi. Let E_act be the normalized projection of the set of actual p-gradient directions. It is antipodally invariant but not necessarily closed; E_act subset E_cl.

For every v in E_cl, Section 3 gives one open quarter-circle starting at v contained in E_act. Its closure lies in E_cl. If E_cl were proper, a missing antipodal pair would separate the circle into two open semicircles, and every component of E_cl would be a compact arc (or point) of length strictly less than pi contained in one semicircle. At the midpoint of any component no closed quarter-circle can start in either direction and remain in that component, contradiction. Therefore E_cl is the whole circle.

Now the open-quarter property applies from EVERY azimuth v. If E_act missed two distinct nonantipodal points, choose an arc between these two of length strictly between 0 and pi, and its midpoint. Each of the two possible open quarter-circles from the midpoint would contain a missing endpoint strictly before its own endpoint, contradiction. Since E_act is antipodally invariant, it misses at most one antipodal pair. This is the precise replacement for full azimuth coverage by a compact continuous-gradient fiber.

## 5. Convex sign regions despite a possible exceptional row

Fix any chart with first axis xi. Put w(x,y)=g(x,y)-p·(x xi+y eta+nu). It is differentiable, locally DC and mu_w<=0. Every row is nonincreasing in x, and has strict opposite left/right tails, since F(xi)<p·xi and homogeneity (also the outer wedge derivative bound). Thus the row zero set is a nonempty compact interval [l(y),r(y)]. The interval is uniformly bounded for y in compact intervals.

Each row represents one azimuth in the open semicircle from -eta to eta. By Section 4, every row except possibly one contains an actual p-gradient point (positive rescaling of its direction), which is a zero by Euler. At every zero of such a row w_x=0: a singleton already contains the p-gradient point, and on a nondegenerate interval differentiability gives derivative zero throughout, including endpoints. On the possible exceptional row the same holds if the zero interval is nondegenerate. The only possible bad row is a singleton zero (x0,y0) with w_x(x0,y0)<0.

At such a bad row both r and l are differentiable at y0. In fact any limit of row roots as y->y0 is the unique root x0 by continuity and uniform tail bounds. Differentiability of w at (x0,y0) gives, with x=r(y) or l(y),

    0=w_x(x0,y0)(x-x0)+w_y(x0,y0)(y-y0)
          +o(|x-x0|+|y-y0|).

Since w_x !=0, first absorb the little-o term to get |x-x0|=O(|y-y0|), then divide by y-y0. Both derivatives are -w_y/w_x. No implicit function theorem with continuous gradient is used.

We prove D_+={w<0}={x>r(y)} convex. The openness of D_+ means r is upper semicontinuous (for any x>r(y), the same strict inequality persists for nearby rows). If not convex, two of its points in distinct rows y1<y2 have a joining segment x=ell(y) not contained in D_+. At endpoints r<ell, and at some interior row r>=ell. Shift ell slightly left so endpoints remain strict and an interior gap r-ell>0 holds. If a bad row exists, perturb the slope of ell slightly so it differs from r'(y0), preserving the three strict inequalities. The upper semicontinuous function r-ell on [y1,y2] attains a positive maximum m at an interior y*. Thus x=ell(y)+m lies in {w<=0} throughout this interval, with strict negative endpoints and a zero contact at y*. The contact is NOT on the bad row: a differentiable interior maximum there would require ell'=r'(y0), excluded. Therefore w_x=0 at the contact.

Enclose a compact trapezoid on the right of that segment, with two horizontal sides and a sufficiently far right vertical side. Along its left segment w<=0; along its other three sides w<0 with a uniform strict gap (row monotonicity and strict endpoints, plus right tails). For small epsilon>0 the affine perturbation

    w_e=w+epsilon (x-ell(y)-m)

is nonpositive on all its boundary. At the contact, its rightward derivative is epsilon>0, so it is positive just inside. This gives a bounded positive component, contradicting the cap principle. Hence D_+ is convex. Reflect x and negate w to prove D_-={w>0}={x<l(y)} convex; the signed MA sign and differentiability/DC hypotheses are invariant under these transformations.

The disjoint nonempty open convex sets D_-,D_+ admit a separating affine line. Their full row tails imply the coefficient of x in the separating functional is positive after orienting it from D_- to D_+, so this line meets every row. It consists of zeros of w: a point belonging to one of the open strict sign regions cannot lie on its supporting separating line. Lifting the affine line in the chart to its two-dimensional linear span P through the origin gives F=p·x on P, first for positive chart coordinate by homogeneity, then for negative by oddness, and on the equator by continuity.

P does not contain xi because F(xi)<p·xi. For any nonzero x in P whose azimuth in xi-perp belongs to E_act, the line through x parallel to xi contains an actual p-gradient point by positive rescaling and Euler. The function F-p·x on that line is nonincreasing and differentiable, and both points are zeros. If distinct, the interval between them is zero and the directional derivative at x is zero even if x is an endpoint; if identical the gradient is already p. Unique exposure then gives G(x)=p. The possibly missing antipodal azimuth pair corresponds to a two-dimensional linear plane through xi, which intersects P in one line. Thus

    F=p·x on P, and G=p on P intersect S²
    except possibly at one antipodal pair.                 (5.1)

## 6. Four-projective-line contradiction: full analytic rigidity

Suppose F nonlinear. By Section 2 choose four affinely independent exposed p_1,p_2,p_3,p_4, each exposed in a direction of continuity of G. For each, construct P_i satisfying (5.1). Regard the four unit great circles modulo antipodes as projective lines, each having at most one exceptional projective point where G need not equal p_i. The lines are distinct: coincident lines share infinitely many nonexceptional directions, impossible for distinct gradient values.

Each two lines meet, and their intersection must be exceptional for at least one of them because F is differentiable there and has only one gradient. If no triple of lines were concurrent, the six pairwise intersections would be distinct and require at least six exceptional incidences, but the four lines have at most four. Hence some triple is concurrent at a projective point [u]. At most one of these three lines can be nonexceptional there, so at least two of them use their unique exception at [u]. If the fourth line did not pass through [u], it would meet those two lines at two distinct other points; neither is exceptional on its respective line, so the fourth line would need two exceptions. Impossible. All four lines pass through [u].

By F=p_i·x on each P_i, all four p_i lie in the same affine plane {z: z·u=F(u)}. This contradicts their affine independence. Thus F is linear. This step genuinely handles the absence of gradient continuity, rather than silently identifying a gradient cluster with the derivative at its limiting point.

## 7. Geometric consequence and scope

For a convex body K in R^3, write D=(K+(-K))/2, F=(h_K-h_-K)/2. The signed mixed-area measure satisfies

    S(F,F)=(S_K+S_-K)/2-S_D.

If area(K|E)=c area(D|E) on all planes E, Cauchy's projection formula and even cosine-transform injectivity give (S_K+S_-K)/2=c S_D; planar Brunn–Minkowski gives c<=1. Thus S(F,F)=(c-1)S_D<=0. In a central planar chart x·nu=1, with v=x/|x| and chi the inverse radial chart, the signed planar MA is

    mu_g=chi_*[(v·nu) S(F,F)|_(v·nu>0)].

For smooth supports, this follows from det D²g=(v·nu)^4 det Q_f and dω=(v·nu)^3 dx dy. Arbitrary convex supports follow by common rotational smoothing and weak continuity of convex area/MA measures, then signed quadratic polarization. This identity does not require differentiability or curvature of the even support. See [A106 exact proof and A19 review](one-axis-saddle-and-c1-review-agent19.md), Sections 1 and 6. The theorem applies to everywhere differentiable F and gives h_K=h_D+p·x. In dimension n>=3 restrict to each three-dimensional subspace, where differentiability of the restriction follows from differentiability of F and all rank-two ratios are inherited. Linearity on all 3-subspaces gives global linearity.

In particular, noncentral proportional examples must have a direction where F is genuinely NOT differentiable; a mere discontinuity of its otherwise everywhere-defined gradient no longer suffices. This complements the prior one-axis theorem, which permits one genuinely nondifferentiable antipodal pair when F is C1 elsewhere. The two regularity statements are distinct, not redundant.

For clarity, differentiability of a locally DC function need not imply C1 in dimensions >=2: locally in the plane take a=sqrt(y²+x^4), b=sqrt((y-x²)²+x^4), g=a-b. Both are DC since each square root is the supremum of linear expressions in y and x² over a bounded disk of coefficients, with one common quadratic addition making every expression convex. The difference is O(x²), differentiable at zero with derivative zero and smooth elsewhere. But g_y(x,0)=1/sqrt(2) for x!=0. This example only illustrates the regularity distinction; it is not asserted to satisfy the signed saddle hypothesis.

**Priority/status.** The smooth projective C² saddle lemma is prior (Martínez-Maure 2001 Thm. 3, 2012 Lemma 6); Chakerian 1967 and Howard 2006 cover earlier geometric regimes. A106 C1 and A52 C^{1,1} proofs are recorded in this dossier. Gálvez–Mira, *Linearity of homogeneous solutions to degenerate elliptic equations in dimension three*, JEMS 28 (2026), 2449–2472, DOI 10.4171/JEMS/1512, motivates planar propagation. Targeted searches for everywhere differentiable DC projective saddle rigidity found the earlier C² and C1-level literature but no exact theorem at this regularity; priority remains provisional. Independent review requested especially for contact-set mixed-MA locality, moving-row crosscut and linewise continuity, the single missing azimuth, and four-line incidence. Pure analytic proof; not Lean formalized. No original count change.
