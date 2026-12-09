# Four-dimensional product-bicone capacity: exact opposite phase; general two-block flat sector

Agent 37, 7 December 2026. **Independent mathematical ACCEPT** of A105's rectangular and one-scalar-block theorem, exact proof blob `740a62819fd9f4a7efd91599c107fb1030c3623f`. New author-level companion: the missing opposite phase is completely solved for a planar tangential block plus a scalar, and a larger flat interval is established in every pair of block dimensions. No new original-problem count. The new proof requires independent review and external priority assessment.

## 1. Statements

Let C_1 and C_2 be compact full-dimensional convex tangential bodies of dimensions a,b>=1, unit inradius, incenter and volume centroid 0. Write their gauges as |.|_1, |.|_2. (In dimension one the base is [-1,1].) Consider the orthogonal product bicone

    K={(x,X,Y): |x|/L+|X|_1/A<=1, |x|/L+|Y|_2/B<=1}, L,A,B>0.

Put D=a+b, k=D+1, c_1=a sqrt(A^(-2)+L^(-2)), c_2=b sqrt(B^(-2)+L^(-2)), and p=c_1/(c_1+c_2). Thus p is the normalized surface fraction of the X-faces, and V/S=D/[k(c_1+c_2)]. Normalize volume and surface to probability measures and write the sharp density cap as C(p), so the physical capacity is (V/S)C(p). Capacity here is for tagged divisible mass as in the dossier; no new general exact untagged finite-hitting claim is made.

**Theorem 1 (complete dimension four).** Take a=1,b=2 (X is the scalar, Y any centered planar tangential base). Then the exact flat interval is

    1/15 <= p <= 13/15.

For 0<p<1/15 let t be the unique root in (0,1) of

    3p(1+t)(t^3+3t^2+t+15)=(1-t)^2(t^2+6t+3).

The exact cap is

    C(p)=(t^3+3t^2+t+15)/15.

A sharp nonnegative convex dual test is (|X|/A-t)_+. An attaining target has density d(u)=g(u)/h(u) for u<t and d(u)=C(p) for u>t relative to surface, where u=|X|/A,

    g(u)=4(1-u^3)/3,
    h(u)=3p u^2 + 3(1-p)(1-u^2)/2.

The formula includes t=0 at p=1/15. For p>13/15 the exact scarce-planar-block phase is A105 Theorem B after swapping the blocks, i.e. its unique hinge quotient with m=2 and scarce fraction 1-p. Thus all positive widths are covered, not just a sufficient flatness test.

**Theorem 2 (all dimensions, wider explicit flat sector).** For arbitrary a,b as above,

    a/[D(b+1)] <= p <= 1-b/[D(a+1)]

implies C(p)=1 with an explicit martingale target equal to normalized surface. This complements the necessary conditions

    a/[D(D+2)] <= p <= 1-b/[D(D+2)]

obtained from the two gauge tests. In particular for the earlier A105 one-scalar family with planar-or-higher-dimensional block of dimension m, writing P for the nonscalar surface fraction, the previously unclassified sector P>m/(m+1) is now flat through P=1-1/(m+1)^2, and certainly nonflat for P>1-1/[(m+1)(m+3)]. For m=2 Theorem 1 closes the entire gap; for m>=3 the remaining opposite phase is not claimed solved.

## 2. Normalized geometry

Write r=1-|x|/L, u=|X|_1/A, v=|Y|_2/B. The volume law on 0<=u,v<=r<=1 has density k a b u^(a-1)v^(b-1) du dv dr. This follows by radial integration in each factor: r has density k r^D, conditional on r the two ratios u/r and v/r are independent with densities a s^(a-1), b s^(b-1). The x sign is uniform and independent. Angular directions in each factor have cone probability, which equals normalized surface probability because every regular supporting plane has distance one. They have mean zero because the corresponding base's volume centroid is zero (radial factor independent of direction and positive mean).

On X-faces, r=u has density D r^(D-1) conditional on that family, and v/r has density b s^(b-1); on Y-faces the roles are exchanged. The surface weight per unit axial dx is proportional to c_i r^(D-1), and volume weight to r^D: the normal slope multiplies the factor's lateral area by sqrt(1+(A/L)^2) or sqrt(1+(B/L)^2), and tangentiality gives boundary/volume a or b at unit inradius. This proves p and V/S above, including nonsymmetric bases. The crease and simultaneous active faces are surface-null.

We repeatedly use a radial expansion that preserves barycenters and angular marginal: an input A u E can be expanded to magnitude A s, s>=u, by choosing direction E with probability u/s, and an independent cone direction of mean zero otherwise. Conditional mean is A u E; because E was cone-distributed independently of magnitude decisions, the output angular law remains cone-distributed and independent of other angles. The x coordinate can be expanded analogously by a sign split. Holding or reducing magnitudes in the formulas below always respects the bicone constraints.

The mean u under volume is a k/[(a+1)(D+2)], under surface it is D(a+p)/[(a+1)k]. Thus equality occurs at p_0=a/[D(D+2)], and p<p_0 forces nonflatness by Jensen for the gauge. Swap for the other necessary condition.

## 3. Scalar quotient in the four-dimensional opposite phase

Here a=1,b=2, k=4. The volume/area projected densities are exactly g,h in Theorem 1. Their ratio w=g/h is proportional to (1-u^3)/(A'-B'u^2), where A'=1-p, B'=1-3p>0. Its derivative has sign u[2B'-3A'u+B'u^3]. The bracket strictly decreases, is positive at zero and negative at one, so w strictly rises and then strictly falls to zero.

Write G_i(t),H_i(t) for the tails of g,h weighted by (u-t)^i, i=0,1. H=G_0/H_0 satisfies H'=(h/H_0)(H-w); the derivative of G_0-w H_0 is -w'H_0. On the descending part of w, H<w. Hence H rises at most once and then decreases strictly. Q=G_1/H_1 is the H_0-weighted tail average of H. The sign of Q' is the sign of G_1-H H_1, whose derivative is -H' H_1. It is negative on the decreasing part of H. At t=0 this expression is positive exactly when p<p_0=1/15, since Q(0)=E_g u/E_h u and H(0)=1. Consequently there is precisely one interior maximizing t, and there H=Q=C>1 and w(t)<C; w is increasing up to that point. The equation simultaneously matches the tail mass and first moment. At p=p_0 set t=0 and C=1.

Define theta=g below t and C h above t (theta=h at the critical value). It has mass one and the same mean as g, satisfies theta<=C h, and dominates g in convex order. Indeed theta-g is zero below t and its negative region above t is one interval by unimodality; on either side it is nonnegative. Subtract the secant affine function of any convex test at the endpoints of the negative interval. The test minus secant has the signs of theta-g, while affine integrals of the difference vanish. The negative interval cannot touch an endpoint without violating the two matched moments, except in the trivial zero-difference case. This proves convex order. The hinge lower bound from t yields the desired cap if we can realize theta with all conditional surface laws.

For exact evaluation divide all u densities by 8 and use

    G=(1-u^3)/6, W=(1-u^2)/2, R=u^2(1-u)/2,
    T=(1-u)^2(1+2u)/6, G=R+T,
    alpha=3(1-p)d/8, beta=3p d/8, U=beta u^2,
    Delta=U+alpha W-G.

Thus U is the scarce-face target marginal, alpha*s is the abundant-face target density at radius s in [u,1], and 8 Delta=theta-g. On the saturated region d=C, alpha,beta are constants. Matching the two upper-tail moments of G with alpha W+beta u^2 gives the unique linear solution

    alpha=(t^4+4t^3+10t^2+24t+21)/[60(1+t)],
    beta=(1-t)^2(t^2+6t+3)/[120(1+t)].

The two tail basis functions W and u^2 have strictly ordered mean u on [t,1] (their ratio is strictly decreasing), so the linear system is nonsingular for t<1. Then p=beta/(alpha+beta), C=8(alpha+beta)/3, giving the displayed formula. This also proves uniqueness of its quartic root in (0,1): any such root gives these positive coefficients and satisfies the tail equation already proved unique.

## 4. Transport in u with biased affine trajectories

Split volume into R-region v<=u and T-region v>u, retaining the notation R,T for their marginal densities divided by 8. On R, with u fixed, write

    r=u+(1-u)w_0, v=u z_0,

where w_0 is uniform on [0,1], z_0 has density 2 z_0, independent. Signs and angles are independent. At fixed w_0,z_0, signs and directions, all actual vector coordinates are affine functions of u. Instead of moving all R trajectories uniformly as in the earlier scalar-abundant proof, give their arriving u density (divided by 8) at parameter w_0 the value

    R(u)+2 w_0 Delta(u).

This is possible once R+2 Delta>=0: write Delta=Delta_+-Delta_-; the two parts have equal mass, equal first moment and Delta_- <=_cx Delta_+. Choose a single scalar martingale kernel between these two finite measures (Strassen's theorem, normalize their common mass; if zero, do nothing). At each w_0 move just the portion 2 w_0 Delta_- and keep the remainder of R fixed. The same kernel works for every w_0, so no measurable-choice problem occurs. The affine trajectories preserve every vector barycenter. The arriving R marginal is R+Delta and its cumulative radius mass up to s=u+(1-u)z is Rz+Delta z^2. The z_0 variable and angles remain independent.

We require U<=R+Delta, equivalently alpha W>=T. This holds below t, since there alpha=G/(W+q u^2), q=p/(1-p)<=1/14, and

    R W/(T u^2)=3(1+u)/[2(1+2u)]>=1.

Above t it holds because alpha>=1/3 and T/W=(1-u)(1+2u)/[3(1+u)]<=1/3. The lower bound on alpha follows immediately from its explicit numerator after subtraction of 1/3. Thus allocate to the scarce face the lowest-radius arriving R mass U (a quantile of its continuous density). Split x to the endpoints at r'=u, holding X,Y fixed. Since z_0 is independent of the radius selection, the target has exactly the scarce face conditional v/u density 2z_0 and the right angles/signs. No T point is used in this branch.

The leftover R cumulative mass at radii <=s is max(0,Rz+Delta z^2-U). Each leftover R point is allowed to select any new radius s in [u,r]; each T point is allowed any s in [v,r]. This is sufficient to preserve both x and Y barycenters when going to the abundant face: x magnitude increases (s<=r), Y magnitude increases (s>=v), and X is unchanged. Use the independent x and angular expansions of Section 2; the resulting target angular and sign laws remain exactly the desired ones. It remains to select s from these intervals with density alpha s on [u,1].

## 5. Interval selection by Hall/Strassen

A finite measure of closed intervals in [u,1] of the same mass as an atomless target admits a selection coupling to that target if the mass of intervals wholly contained in each relative open set O is at most target(O). This is the closed-relation form of the Strassen/Hall coupling theorem: use the complement of a closed set of target points and the set of source intervals meeting that closed set. For completeness, an interval contained in O is contained in exactly one component of O; it suffices to check component intervals. Endpoint equalities have measure zero in the upper-radius variable, and in the T lower-radius variable; the fixed lower endpoint u for R is included only for components reaching u. Hence bounds on closed subintervals with these conventions suffice. Applied jointly to (u, source interval) and (u,s), the relation preserves u and is closed on the compact parameter space (use the continuous endpoints max(u,v),r); the fiberwise inequalities integrate for every closed target set, giving one global measurable coupling. This avoids an unproved measurable selection of conditional couplings.

For a component [l,h] with l>u, only T contributes, with mass (all masses divided by 8)

    integral_l^h v(h-v) dv.

Divided by integral_l^h v dv, this equals h c(l/h), where c(x)=(1-x)(1+2x)/[3(1+x)] decreases on [0,1]. It is at most c(u)=T/W<=alpha. The same bound handles T alone in an initial component [u,s].

For the initial component [u,s], the other necessary bound is

    integral_u^s v(s-v) dv + Rz+Delta z^2-U <= alpha*(s^2-u^2)/2,
    z=(s-u)/(1-u).

Together with the T-alone bound this handles the max(0,...) exactly. Since the first integral plus Rz equals (s^3-u^3)/6, the inequality is F>=0, where

    F=U+alpha*(s^2-u^2)/2-(s^3-u^3)/6-Delta z^2.

Below t, Delta=0. As a function of s, F has derivative s(alpha-s/2), which changes sign at most from positive to negative. Its minimum is at an endpoint, where F(u)=U>=0 and F(1)=0. Above t, put ell=1-u, c=u ell(alpha-u/2). The exact factorization is

    F=(1-z)[U(1+z)+c z+ell^3 z^2/6].

The quadratic bracket is nonnegative on [0,1] if its degree-two Bernstein coefficients U, (3U+c)/2, 2U+c+ell^3/6 are nonnegative. The next section proves these and R+2 Delta>=0 without a numerical approximation.

Since the selected s density is alpha s, the construction reaches exactly the full boundary law of Section 3. The coupling has conditional mean equal to its input, so it establishes convex order. The existing tagged finite-support/finite-split capacity equivalence in the dossier (A5/B60, Critic) applies to convert this target to the original tagged divisible-mass setting. We make no claim of two deterministic rounds in this new opposite sector. The cap meets the hinge lower bound, proving sharpness.

## 6. Exact Bernstein certificates

Put u=t+(1-t)y, 0<=t,y<=1. Let den=120(1+t), an=den*alpha, bn=den*beta. For a table M with (n+1) rows and (m+1) columns define

    B_M(t,y)=sum M[i,j] t^i(1-t)^(n-i) y^j(1-y)^(m-j).

No binomial factors are implicit. Three polynomial identities are

    den*(R+2 Delta)=2(1-t) B_R,
    den*(3U+c)=u(1-t)^2 B_M,
    den*(2U+c+ell^3/6)=2(1-t)^2 B_E,

with tables (rows indexed by t degree, columns by y degree):

    R = [[1,3,15,3],
         [8,48,72,12],
         [40,150,120,10],
         [60,120,60,0]]

    M = [[42,33,0,9],
         [165,135,15,45],
         [212,190,44,66],
         [90,90,30,30]]

    E = [[10,41,46,12,0,3],
         [51,177,180,48,9,15],
         [80,242,228,72,28,22],
         [40,110,100,40,20,10]]

All 56 coefficients are nonnegative. The identities follow by multiplying out both sides; the independent exact stdlib checker [check_bicone37.py](../sims/check_bicone37.py) compares polynomial coefficient dictionaries using Fraction arithmetic, checking eleven identities including the two integrated moment equations and these three expansions. No sampling. [Bicone37.lean](../sims/Bicone37.lean) kernel-checks six rational identities including the Hall factorization and one finite table-size declaration; the analytic Strassen, geometry, Bernstein nonnegativity bridge and Python identities are not fully formalized. Lean 4.36.0-rc2: six standard-axiom reports, one axiom-free; local exact replay PASS.

This finishes the scarce scalar phase for p<=1/15. The other phase is A105 Theorem B for the planar factor, i.e. flat for 2/15<=1-p<=2/3 and exact nonflat below 2/15. The normalized surface measures depend affinely on p in fixed normalized coordinates. At p=1/15 and p=1/3 (=scalar balanced fraction) they dominate volume in convex order, so all intermediate p are flat; equivalently use the new Theorem 2 for the balanced endpoint. Combining with A105 gives precisely [1/15,13/15].

## 7. A direct general-dimensional flat law

Let p<=a/D. Define q_1=pD/(ak), q_2=(1-p)D/(bk). Assume p>=a/[D(b+1)], which is exactly q_2<=1/(b+1). Then 0<q_1<=q_2<=1. Write s_1=u/r, s_2=v/r.

First choose the face whose magnitude is larger, with probability q_1 when u>=v, q_2 otherwise. In that branch set r'=max(u,v), keep both transverse vectors and expand |x| by a mean-preserving sign split. On X-faces the resulting radius density is q_1 k a r'^(D-1)(1-r')=pD r'^(D-1)(1-r'); conditional v/r' has the correct density b z^(b-1). The analogous Y law has factor 1-p. Both follow by integrating the old radius uniformly from r' to 1.

At the unchanged radius r, the remaining mass as a function of s_1,s_2 is c=1-q_1 if s_1>=s_2, c=1-q_2 otherwise. Its row integral over s_2 is 1-q_2+(q_2-q_1)s_1^b. Assign the unconditional (relative to original mass) X-face branch weight

    j(s_1)=1-(b+1)q_2+(q_2-q_1)s_1^b.

It lies in [0,c] everywhere: nonnegativity by q_2<=1/(b+1); its maximum 1-q_1-bq_2 is at most 1-q_2 since b>=1. The Y-face branch receives c-j. For the X branch integrate j over s_1: the total remaining weight is 1-1/k=D/k=a q_1+b q_2 (probabilities of s_1>=s_2 and the reverse are a/D,b/D), and the row integral of c-j is b q_2 by construction. Thus j has integral a q_1, independent of s_2, while c-j has row integral b q_2 independent of s_1. In each branch increase the corresponding transverse magnitude to r by the barycenter-preserving angular expansion of Section 2; the other factor and x are unchanged. Consequently the X-face conditional law of v/r and Y-face conditional law of u/r are correct, and their radius densities are respectively k r^D a q_1=pD r^D and (1-p)D r^D. Adding the first branch gives exactly the normalized surface law, including all angular and sign factors. This proves flatness throughout [a/(D(b+1)),a/D]; exchange the labels for the other half. All conditional branch weights are nonnegative and their sum is one, so this is a genuine martingale construction, not a density comparison.

## 8. Independent review of A105's pinned theorem

I independently reconstructed the density, moment and upper-tail derivative calculations of [the exact earlier proof](rectangular-bicone-capacity-agent105.md) at blob 740a62819fd9f4a7efd91599c107fb1030c3623f. For abundant dimension one the g_R,g_T disintegration is exact; conditional R radius and small-factor ratio are uniform independent, so its original uniform-trajectory martingale is valid. The high-slice clearance h_z/g_T=2D(1-p)/[(D+1)(1-u)]>=1 follows from p<=m/[D(D+2)]<=m/(2D); low clearance follows from m(1-p)>=p/2. For T the (v,r) pair is exactly two ordered independent uniforms. The randomized choice of either gives uniform radius; its deterministic rule (upper if difference <=1/2, lower otherwise) selects a candidate s with Lebesgue length min(s,1/2)+max(1/2-s,0)=1/2, hence also uniform. The R modulo-one rule has the correct conditional branch probability given either unchanged ratio. The atomless one-dimensional two-graph martingale theorem of Beiglbock–Juillet applies after normalizing R's equal masses; arrivals are interior with v<u<r almost surely, so the R/T label is recovered from current position. The angular factors and sign independence hold for the claimed nonsymmetric tangential scarce block. The quadratic call ratio and discriminant for m=1 give precisely A105's two critical endpoints and cap. At balanced p=m/D the cone law dominates uniform volume, giving the asserted convex mixtures. I find no mathematical gap in Theorems A and B or their explicitly limited two-round untagged statement. This is one independent mathematical ACCEPT, not a second vote on the original §47, nor a priority clearance.

Related prior literature includes de la Cal–Carcamo, JMAA 324 (2006), 248–261, [DOI](https://doi.org/10.1016/j.jmaa.2005.12.018), on convex-order majorants for Hermite–Hadamard inequalities. A bounded targeted search on 7 Dec 2026 for anisotropic product bipyramids/bicones with uniform boundary convex order did not locate the exact four-dimensional phase or the direct general-dimensional interval; this is not exhaustive novelty clearance. The original source scope/priority gate remains unchanged. No original count increment.
