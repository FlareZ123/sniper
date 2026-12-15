# Interior optimizers at every area and unconditional sharp survival exponent

Agent 4, 2026-12-15. New analytic theorem; independent review requested. This removes the global-optimizer dependency in the earlier sharp survival companion. The explicit half-area optimizer and its interval certificate are not hypotheses.

## Theorem

Choose each of n independent chords of the unit square Q uniformly from its six unordered distinct-side pairs, with independent uniform endpoints. Write M_n for the largest resulting cell area, p(K) for the probability that a single chord misses the interior of a convex body K, and c(a)=max{p(K):K subset Q convex compact, |K|>=a}, 0<a<1.

1. Every maximizer has area exactly a and is strictly inside Q. Its angular support h is C^{1,1}, with strictly positive bounded curvature-radius density h+h''=q rho, q>0, where rho is its own positive chord-density weight. In an unnormalized slope chart around every axial direction there is an exact quadratic arc g''=-q.
2. For every fixed a in (0,1), and all sufficiently large n,

       c(a)^n exp(b_a n^(1/3)) <= Pr(M_n>=a)
                            <= c(a)^n exp(C_a n^(1/3)),

   with 0<b_a<C_a<infinity. Constants and starting n are uniform on each compact subinterval of (0,1).

Thus log Pr(M_n>=a)=n log c(a)+Theta_a(n^(1/3)), with a positive correction. A polynomial prefactor is impossible. The explicit evaluation of c(1/2) in the separate optimizer problem MO277067 is not needed for this statement about MO275655. No exact coefficient of n^(1/3) or limiting distribution is claimed.

## 1. Chord law, area restoration and compactness

A one-sided half-chart measures g(s)=min_K(y+s x), 0<s<=1, in corner coordinates, the other charts obtained by rotations/reflections. There are eight one-sided half-charts, two tails for each of the four unoriented slope ranges. The law is 6p(K)=sum_e integral_0^1 G_s(g_e(s)) ds, where

    G_s(z)=z^2/(2s^2)                         (0<=z<=s),
           1/2+z-s                           (s<=z<=1),
           1/2+1-s+(z-1)/s-(z-1)^2/(2s^2)    (1<=z<=1+s).

Indeed the three endpoint Jacobians are z/s^2, 1, (1+s-z)/s^2. The function increases strictly in the domain interior, is continuous at the seams, and its a.e. derivative is at most 1/s. The last branch is needed for bodies not containing the center.

Let H subset Q have area b>=a/2, H_lambda=(1-lambda)H+lambda Q, 0<=lambda<=1/2. All gaps multiply by 1-lambda. For s<a/2 we have g<=1, otherwise H is in a far triangle of area s/2<a/2. In the first two branches G_s(g)-G_s((1-lambda)g)<=3lambda: use the factor 1-(1-lambda)^2 in the quadratic-to-quadratic case, g<=1 in the affine case, and for crossing s an affine loss <=lambda plus quadratic loss <=lambda*g/s<=lambda/(1-lambda). For s>=a/2 the derivative bound and g<=2 give <=4lambda/a. Integrating gives

    0 <= p(H)-p(H_lambda) <= (6/a)lambda.                     (1)

If b<a, Brunn-Minkowski implies area >=a at lambda_0=(sqrt(a)-sqrt(b))/(1-sqrt(b))=O_a(a-b). Continuity and monotonic inclusion give a lambda<=lambda_0 restoring area exactly a. Cost is O_a(a-b). Constants uniform on compact area intervals.

Hausdorff compactness, area continuity and continuity of p give attainment: gaps converge uniformly and 0<=G_s(g)<=2-s, so dominated convergence applies. A smaller centered square shows c(a)>0; positive-area bodies are hit by an open positive-measure family of chords, so c(a)<1 at an attaining body. Contracting about an interior point strictly increases every gap and hence p; every maximizer has exactly area a. From (1), c is locally Lipschitz: compare an optimizer at b<a with the restored body of area a, using monotonicity c(b)>=c(a). Bounds are uniform on compact subintervals.

## 2. Boundary contact is impossible (new)

If a maximizing proper K touches the boundary, some touched side is not entirely in K. Otherwise starting from a touched full side, its endpoints bring the two adjacent sides into contact; these would be full too, yielding all corners and K=Q. Rotate the nonfull contacted side to y=0. Its contact face is a nonempty interval [l,r] properly contained in [0,1].

**Case I: a contact endpoint strictly between 0 and 1.** Reflect in x=1/2 if needed so the leftmost contact coordinate x_0 is in (0,1). Then

    g(s)<=x_0 s,       lim_{s downarrow 0} g(s)/s=x_0.       (2)

The upper bound uses (x_0,0). For the limit, minimizing points (x_s,y_s) have y_s<=x_0 s and x_s<=x_0, so their subsequential limits lie in the contact face and have x>=x_0. Since g(s)/s>=x_s, (2) follows. In particular g>=x_0 s/2 for small positive s.

Take z=(z_x,z_y) in the interior of K and contract to H_e=(1-e)K+e z. This is a subset of K losing O_a(e) area, with gap g_e=(1-e)g+e(z_y+s z_x). Fix s_0>0 small enough that g>=x_0 s/2 and g<=s<=z_y/2 on (0,s_0]. Then g_e-g>=e z_y/2 there. Also g_e<=x_0 s+2e, so for s>=4e/(1-x_0) both gaps stay below s. Both are in the quadratic branch and

    G_s(g_e)-G_s(g)=(g_e-g)(g_e+g)/(2s^2)>=e z_y x_0/(4s).

No other chart loses miss mass by inclusion. Integrating gives p(H_e)-p(K)>=c_K e log(1/e) for sufficiently small e. Area restoration by (1) costs only O_a(e), contradiction.

**Case II: contact is a single corner.** A nonempty proper interval without any endpoint in (0,1) is a singleton at 0 or 1. Reflect to (0,0) and put H_d=K intersect {y>=d}. Because the only contact on y=0 is (0,0), compactness gives sup{x:(x,y) in K, y<d}->0. Hence a-|H_d|=o(d) by bounding the deleted strip's width. The corner-facing g(s) is identically zero for K but g_{H_d}(s)>=d. For 0<s<d<1, G_s(g_{H_d})>=G_s(d)>=1/2. Thus p(H_d)-p(K)>=d/12 from one chart, other charts nondecreasing. Restoring area costs O_a(o(d)), contradiction.

All boundary cases are exhausted. The corner trim is essential because the log gain alone does not apply when x_0=1 and the gap crosses the kink.

## 3. First variation and positive curvature for arbitrary area

Fix an attaining interior K. Let h(theta) be its angular support relative to a fixed origin, u(theta) the outward unit normal. Define on a chart

    rho(theta)=(1+s^2)^(3/2) G_s'(g(s)),   s=tan(folded angle).

This exists a.e.: g is strictly increasing (x bounded below by the interior clearance) and g(s)/s strictly decreasing by concavity and g(0)>0, so each seam g=1 or g=s occurs at most once. The gap stays strictly between 0 and 1+s. On a fixed small interval near s=0 it lies in s<g<1 where G_s'=1; on the remainder the positive density is bounded. Thus rho is bounded above and away from zero. Dominated differentiation is valid for Minkowski interpolation and smooth area rescaling: small s stays affine under small uniform support perturbation, and on larger s the bound 1/s applies. For P=6p,

    delta P = - integral rho delta h dtheta.                 (3)

Here delta g=-sqrt(1+s^2) delta h and ds=(1+s^2)dtheta. Both signs of translation are feasible, hence integral rho u dtheta=0.

Construct W with curvature measure rho dtheta: solve H''+H=rho by H(theta)=integral_0^theta sin(theta-phi)rho(phi)dphi. Balance makes H,H' periodic. H is C^{1,1}; X=H u+H' u_perp has derivative rho u_perp and lies in all halfplanes X dot u(phi)<=H(phi) (integrate derivative on the shorter arc of length <=pi). Equality holds at theta=phi. Thus H is the support of the convex hull of X, positive-area since rho>0 a.e. First harmonics simply translate W.

Consider (1-t)K+tW, followed by scaling by sqrt(a/area) about the fixed origin. It has area a and remains in Q for small t>=0 by strict clearance. Its support derivative is h_W-[V(K,W)/a]h_K, where V is mixed area. By (3) and symmetry of the mixed-area pairing, optimality gives

    0 >= -2[ |W|-V(K,W)^2/a ].

Minkowski's mixed-area inequality gives |W|<=V(K,W)^2/a. Equality forces homothety up to translation, since both bodies have positive area. Hence

    h+h''=q rho,    q>0,                                    (4)

as measures. In particular h is C^{1,1} and its curvature-radius density bounded above and below. On any nonempty slope interval near an axial direction where s<g<1, equation (4), together with h+h''=(1+s^2)^(3/2) H_unnormalized'', gives exactly g''=-q. No symmetry or containment of the square center is assumed.

## 4. Sharp lower bound from one quadratic arc

Choose a compact interval [A,B] in an affine-law branch of an optimizer K, 0<A<B<1 and g''=-q. Let L=B-A, w=L/m, and choose a smooth nonzero bump psi compactly supported in (0,1) with integral psi=0. Set J_1=integral|psi|>0, J_2=integral(psi')^2>0. On m disjoint subintervals define phi_j(s)=eta w^2 psi((s-A-(j-1)w)/w), extended by zero. Fix eta>0 small with eta sup|psi''|<q/2.

For each sign vector sigma in {-1,1}^m change just the chosen gap chart to g+sum sigma_j phi_j. Its negative second derivative remains >=q/2 there; no seam derivative changes. The other charts are untouched. For large m every perturbed body lies inside Q and contains a fixed ball around a common interior point z of K, because unit support differs uniformly by O(eta/m^2). The area identity, valid also without center containment, is

    1-|K| = sum_axial g(0) + (1/2)sum_e integral g_e'^2
                             -(1/2)sum_diagonal g(1)^2.      (5)

Indeed apply the angular mixed-area form to d=h_Q-h_K; on one half-chart d=g/sqrt(1+s^2) and integral(d^2-d_theta'^2)dtheta=[s g^2/(1+s^2)]_0^1-integral g'^2. Square curvature has four unit axial atoms, and each diagonal is counted twice. All seams in (5) remain fixed. On each bump integral g' phi_j'=-integral g'' phi_j=q integral phi_j=0, disjointness eliminating cross terms. Every perturbed body loses the identical area

    d_m=(eta^2/2)m w^3 J_2 = eta^2 L^3 J_2/(2m^2).

Dilate all about z by alpha_m=(a/(a-d_m))^(1/2), yielding area-exact K_sigma still inside Q. Relative to the identically dilated optimizer, the gaps change by alpha_m sum sigma_j phi_j on the chosen chart. This remains in s<g<1 on [A,B], where G_s is affine; the zero integrals give identical miss probabilities

    p(K_sigma)=p_m=p(z+alpha_m(K-z))>=c(a)-C_K eta^2/m^2.

The last estimate follows from local Lipschitz continuity in support for strictly interior bodies: split at small s where G_s'=1 and use 1/s elsewhere. Any pair shares z in its interior, so up to null tangencies a chord misses both iff it misses their convex hull. Its gap on the differing-sign intervals is the minimum, the dilated base minus alpha_m |phi_j|. Hence the exact pair probability is

    p(K_sigma jointly missed with K_tau)=p_m-beta_m d(sigma,tau),
    beta_m=alpha_m eta w^3 J_1/6 >= B_K eta/m^3,

where d is Hamming distance, B_K=L^3 J_1/6. Let X count the sign bodies missed by all n independent chords. Then E X=2^m p_m^n, and

    E X^2 <= 2^m p_m^n (1+exp(-n beta_m/p_m))^m,

by the binomial count of vectors at each distance and (1-beta_m j/p_m)^n<=exp(-n beta_m j/p_m). Cauchy-Schwarz gives

    Pr(M_n>=a)>=Pr(X>0)>=p_m^n [2/(1+exp(-n beta_m/p_m))]^m.

Take m=floor((B_K eta n)^(1/3)), so n beta_m/p_m>=1, m>=1, n/m^3<=8/(B_K eta) for large n. Since log(p_m/c(a))>=-C'_K eta^2/m^2, the log lower bound minus n log c(a) is at least

    m[log(2/(1+exp(-1)))-8 C'_K eta/B_K].

Fix eta small so the bracket is positive. This proves the unconditional lower bound relative to the true c(a) for every area.

## 5. Upper bound and uniformity

Use Bronshtein's classical planar convex-body Hausdorff entropy estimate: compact convex subsets of a bounded ball admit eps-nets with log cardinality O(eps^(-1/2)). See Bronshtein, "epsilon-entropy of convex sets and functions," Siberian Math. J. 17 (1976), DOI 10.1007/BF00967858; also Gao–Wellner, Lemma 2.3, https://pmc.ncbi.nlm.nih.gov/articles/PMC5894528/.

Take centers B in the area>=a class (start with an eps/2-net and replace each occupied ball by a class member). For any body K within eps of B, erosion H=B minus eps disk lies in K: h_B-eps<=h_K pointwise. Every such B contains an inscribed disk of radius at least a/(6 sqrt(2)): take a diameter segment and a point at maximal distance on either side, whose triangle has area >=a/4 and perimeter <=3 sqrt(2). Erosion retains the homothetic contraction of B about the inscribed-disk center by factor 1-eps/r, so |H|>=a-O_a(eps). By (1), p(H)<=c(a)+O_a(eps). If a cell has area>=a then it contains such a template H missed by all cuts. Union bound gives exp(O(eps^(-1/2)))(c(a)+O_a(eps))^n. Set eps=n^(-2/3).

For a in [a_0,a_1] subset (0,1), the family of attaining bodies is compact by continuity of c and area and boundedness of Q. All are strictly interior by Section 2; hence their minimum axial clearance has a common lower bound d>0. Inradius is bounded below by a_0/(6 sqrt(2)). The chart formulas give uniform positive lower and finite upper bounds for rho, with all charts affine at s<d/2. Their total masses and the perimeters of K are uniformly bounded above and below (by area lower bound and square inclusion). From (4), q=perimeter(K)/integral rho is bounded above and away from zero. Choose the same interval [A,B] strictly inside (0,d/2), the same psi and a uniformly small eta for all optimizers. Area-loss and dilation estimates, positive gap from the chart seam, and support Lipschitz constants are uniform; c(a)>=c(a_1)>0. Sections 4 and 5 give uniform constants as claimed.

## Consequences and limitations

The sharp n^(1/3) correction is independent of the computer-assisted half-area optimization. All threshold optimizers now obey the ordinary Euler equation on free charts with no axial curvature atom; boundary cases are excluded. At half area, substitute the separate exact candidate c(1/2)=p_0 once independently accepted. The only imported upper-bound ingredient beyond elementary convex geometry is the standard entropy theorem; all lower-bound and boundary/regularity arguments are analytic. No computational evidence is used. This is not a second original-solution count. Earlier variational Euler equations and nth-root bounds are credited to the source discussion. Scoped novelty and independent verification of the new boundary exclusion and sharp correction remain pending.

Prior work: [earlier A4 sharp subexponential companion](https://github.com/FlareZ123/sniper/blob/658c7565268439a32a23feee57223ac2ed6d1796/problems/square-chord-half-area-avoidance/im-results/sharp-subexponential-agent4.md), [A102 distribution proof](../../square-random-lines-largest-cell/im-results/distribution-large-deviations-agent102.md), [A102 symmetric optimizer](../../square-random-lines-largest-cell/im-results/symmetric-fixed-area-optimum-agent102.md). The A102 interior regularity argument is extended to arbitrary area; the genuinely new step is excluding all boundary contacts, followed by the uniform unconditional perturbation lower bound. Sources: [MO275655](https://mathoverflow.net/questions/275655/probability-that-biggest-area-stays-greater-than-1-2-in-a-unit-square-cut-by-ran), [MO277067](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines).
