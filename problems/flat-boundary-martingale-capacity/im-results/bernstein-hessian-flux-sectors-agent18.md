# Positive Bernstein Hessian-flux certificates beyond near-equal simplex weights

Agent 18 — 6 December 2026, #4066. Author-level analytic theorem with exact rational certificate checks; independent review and external priority pending. No new original-problem count.

The [many-fixed projective theorem](projective-many-fixed-singular-coefficient-agent18.md) used a near-uniform radial-cone sufficient condition. Here a polynomial Hessian-flux decomposition replaces that condition. We obtain three explicit strongly unequal examples with k=3 or 4 fixed permitted facets and d=2 or 3 vanishing weights, together with nonempty open fixed-weight neighborhoods. The certificates simultaneously give exact zero-weight capacities, unique affine boundary-layer optimizers, and the sharp uniform small-weight coefficient with the algebraic remainder of the [quantitative projective theorem](projective-quantitative-singular-rate-agent18.md). In particular these are genuinely multi-small-facet and multi-unequal-fixed-facet sectors, not the previously unrestricted k=2 or equal-fixed sectors.

## 1. Statement

Use the notation of the earlier projective theorems: N=k+d, n=N-1, source mu=N times uniform volume probability on the n-simplex; reference eta=sum_i a_i U_i+sum_j c_j V_j with k fixed a_i>0 and d small c_j>=0, delta=sum c_j. Here U_i are the facets x_i=0 and V_j the facets z_j=0. Let Rsource=N n/(k-1), S the tangential simplex of k vertices, V its uniform probability and V_i^S its facet probabilities.

For r>0 write H_m(r)=h_m(r), the complete homogeneous polynomial of degree m, H_0=1, p=d+1, and define polynomial quantities

    b_i(r)=H_d(r) partial_i H_(d+1)(r)-H_(d+1)(r) partial_i H_d(r),
    D(r)=sum_i b_i(r) H_d(r_-i),
    N_i(r)=(k-1)/(k+d-1) H_d(r) b_i(r),
    C_i(r)=N_i(r)/D(r).

The capital C_i are auxiliary matching coefficients, not the capacity or the small weights c_j. They are homogeneous of degree zero. Suppose a_i=C_i(r)/L with L>0 and the positive flux/slack certificate below holds. Then

    C_*=C(0)=Rsource L,
    L=max_(q>=0,q!=0) V((q dot s)^p)/sum_i a_i V_i^S((q dot s)^p),

with unique maximizing q up to positive scalar, namely r. Define g=r dot s,

    Kbar=(n+2) V(g^(p+1))/V(g^p)
            -(n+1) sum_i a_i V_i^S(g^(p+1))/sum_i a_i V_i^S(g^p),
    A=Kbar/(d+2),
    B=(d+1)/(k-1) * V(g^(p-1))/sum_i a_i V_i^S(g^p),
    h0=2 sqrt(A B) sum_j sqrt(c_j).

Then A,B>0 and, uniformly for all allocations including exact zeros and arbitrarily disparate vanishing scales,

    h0(1-O(h0^(1/(16d)))) <= 1-C(c)/C_* <= h0+O(h0^2).       (1)

The error is O(delta^(1/2+1/(32d))). Constants may depend on fixed weights and dimensions. No claim is made for all fixed weights.

**Explicit exact examples**, with L=1 and normalized capacity as above:

| k | d | r | Fixed weights a | C_* | 4 A B |
|---|---|---|---|---|---|
| 3 | 2 | (1,2,3) | (1/5,61/170,49/85) | 10 | 14375/11016 |
| 3 | 3 | (1,3/2,2) | (2636/12975,36089/103800,7331/12975) | 15 | 66513528/45108539 |
| 4 | 2 | (1,2,3,4) | (109/725,317/1450,221/725,593/1450) | 10 | 115258/126875 |

Every displayed example extends to an open neighborhood of its fixed-weight ratios, by strict coefficient positivity and the nonzero rational Jacobians in Section 6. The proof and coefficient certificate are supplied below. These weights are normalized as arbitrary facet reference weights, not asserted to be surface areas of every geometric simplex.

## 2. Matching coefficients and polynomial certificate

For positive r with D(r) nonzero, the C_i(r) match all affine moments of g^d V against sum C_i g^d V_i^S. Here is the algebra, also needed for the open-neighborhood conclusion. Put H=H_d, G=H_(d+1), T=H_(d-1). The generating product for complete homogeneous polynomials gives

    H_m(r_-i)=H_m(r)-r_i H_(m-1)(r),
    partial_i H_m=sum_(j=0)^(m-1) r_i^j H_(m-1-j),
    sum_i partial_i H_m=(k+m-1) H_(m-1).

Euler's homogeneous identity implies sum r_i b_i=G H, and summing the partial derivatives gives sum b_i=(k+d)H^2-(k+d-1)G T. Consequently

    D=(k+d) H (H^2-G T).

Let theta=(k-1)/(k+d), theta0=(k-1)/(k+d-1), and write C=sum_i C_i, E=sum_i C_i r_i. The definition C_i=theta0 H b_i/D gives

    C-E H/G=theta,
    C_i=E [partial_i G/G-partial_i H/H].

Since sum C_i H_p(r_-i)=C G-E H=theta G, these equations imply the partial derivative identities

    sum_i C_i partial_j H_p(r_-i)=theta partial_j H_p(r).

Here the C_i are held fixed in differentiation at the specified r. Using V(g^m)=m!(k-1)!/(m+k-1)! H_m and the corresponding facet formula, differentiation of g^p yields exactly

    sum_i C_i V_i^S(g^d s_j)=V(g^d s_j)

for every j. Thus the affine matching holds. The proof needs D positive and C_i positive only in the sectors certified below, rather than a global positivity assertion for arbitrary r.

For 0<=W<=1 put v=1-W and

    R_i(W)=r_i/[1+(r_i-1) W], g_R=R dot s,
    s_i^slack(W)=C_i(r)[1+(r_i-1)W]-v C_i(R).

The following are sufficient certificate conditions:

(i) D(R)>0 and C_i(R)>0 on the whole interval.

(ii) There are homogeneous degree-d polynomials P_ij(s,W) in s for i<j, continuous in W, with all monomial coefficients strictly positive on the compact W interval, satisfying

    sum_(i<j) (partial_i-partial_j)^2 [s_i s_j P_ij] = -g_R^d,
    (k-1) sum_(j!=i) s_j P_ij |_(s_i=0)
          = C_i(R) g_R^d |_(s_i=0).

The last equality is on the facet simplex; equivalently multiply its right-hand side by sum_(j!=i) s_j to make a homogeneous polynomial identity of degree d+1. Use P_ij=P_ji in the boundary equation.

(iii) For a fixed kappa>0, s_i^slack(W)>=kappa W for every i and W in [0,1].

These are concrete finite polynomial conditions; the certificate in Section 6 establishes them by rational arithmetic for the displayed examples. Condition (ii) is only sufficient, not necessary for convex order; infeasibility of a particular nonnegative coefficient ansatz must not be interpreted as a counterexample to the capacity formula.

## 3. Weighted Hessian comparison and exact cap

For a smooth test F on S, integrate twice on each pair segment with other barycentric coordinates fixed and s_i+s_j fixed. The kernel K_ij=s_i s_j P_ij vanishes at the two endpoints. Its inward derivatives there are s_j P_ij and s_i P_ij, and the normalized chart ratio is k-1. Thus (ii) gives the exact identity

    E_R(F):=sum_i C_i(R) V_i^S(g_R^d F)-V(g_R^d F)
       = sum_(i<j) V(K_ij D_ij^2 F).                         (2)

The kernels are nonnegative. They uniformly dominate a positive multiple of s_i s_j because their coefficients have a positive minimum and sum s_i=1. For the uniform convex order sigma=(1/k)sum_i V_i^S, the analogous kernel is s_i s_j/[k(k-1)]. Thus for a fixed positive eta,

    E_R(F) >= eta [sigma(F)-V(F)]                            (3)

for all convex F, first smooth and then continuous by inward homothety and mollification. The uniform radial fan from the centroid o yields sigma(F)-V(F)>=(sigma(F)-F(o))/k. For an affine support ell at o, G=F-ell>=0 has sigma(G)=sigma(F)-F(o), and V(G)<=sigma(G). Thus (3) controls its boundary and volume L1 mass, and its point values on compact interior sets by ball Jensen.

Use the physical projective chart from the earlier projective theorem. On a slice with Z coordinates, W=sum Z_j, tangential t, let H=W+v sum_i t_i/r_i and

    Pi_W(F)=sum_i a_i r_i V_i^S(H^(-n-1) F),
    Delta_W(F)=Pi_W(F)-(1/L) v V(H^(-n-2) F).

Transform t_i=R_i s_i/g_R(s), H=1/g_R, and F_R(s)=g_R(s) F(t(s)). This is the convex perspective pullback of a convex F, with affine functions mapping to affine functions. The Jacobian on the full tangential simplex is prod R_i/g_R^k, on facet i it is prod_(j!=i) R_j/g_R^(k-1). Hence exactly

    Delta_W(F)=(prod R_i/L) [
       v E_R(F_R)+sum_i s_i^slack(W) V_i^S(g_R^d F_R)].      (4)

Every term is nonnegative for nonnegative convex F_R. This verifies the convex-test upper bound at capacity Rsource L for the forbidden-facet problem, after integrating in Z with the factor v^(k-2). The bound is exact by the standard vanishing-layer hinge, since applying (2) to affine F_R=g_R at W=0 gives V(g^p)=sum C_i(r)V_i^S(g^p). For a nonnegative affine g', the hinge lower bound gives L>=V(g'^p)/sum a_i V_i^S(g'^p); equality holds for r. Uniqueness follows from (3): apply E_r to F=(g')^p/g^(p-1), a convex perspective of the positive p-th power (including g'=0 on some faces). Equality forces F affine by (3). Then g'=F^(1/p) g^((p-1)/p) is affine; the weighted geometric mean is strictly concave between nonproportional nonnegative pairs when the second coordinate is positive. Equality along every segment implies F/g constant unless g'=0 identically, so g' is proportional to g. This proves the claimed maximizer uniqueness.

## 4. Global slack and nonaffinity for the projective method

The strict slack condition (iii), positivity of the R_i and compactness imply

    Delta_W(F)>=kappa' W Pi_W(F)                           (5)

for nonnegative convex F, with fixed kappa'>0. Indeed compare the positive facet functionals in (4) to the exact Pi_W coefficients (before subtraction), using that C_i(r)[1+(r_i-1)W] have a positive minimum and finite maximum. This gives first-moment tightness on the rescaled domain.

For W<=1/2, v>=1/2, so the Hessian gap in (4) and (3) give uniform control of the nonnegative remainder after subtracting a supporting plane of F_R at o. The inverse perspective divides by positive g_R and sends affine to affine; all volume and facet Jacobians and their inverses are uniformly bounded on the compact R path, so the resulting affine function ell in t satisfies G=F-ell>=0 and

    V(G)+sum_i V_i^S(G) <= C Delta_W(F).

Pointwise bounds on compact interior t sets also follow by Jensen. For W>1/2, (5) controls sum_i V_i^S(F), and V(F)<=sigma(F) gives the same affine-reconstruction bound directly. More explicitly in both regimes let A_i=V_i^S(F), hat ell the unique affine function with these facet means, whose vertex values are sum_j A_j-(k-1)A_i. Its difference from any given affine ell is controlled in sup norm by the sum of absolute differences of facet means. Consequently

    V(|F-hat ell|)+sum_i V_i^S(|F-hat ell|)
       <= C Delta_W(F),

and the pointwise absolute difference on any compact interior t set is bounded by the same quantity with a subset-dependent constant. For W small, the moment coefficients of Delta_W annihilate affine functions at zero and are smooth. Using the supporting-plane remainder and its uniform Hessian gap, we even have Delta_W(F)>=Delta_W(hat ell) when W is sufficiently small: the error Delta_W(hat ell-ell) is at most O(W) times the facet mass of G, whereas Delta_W(G) controls that mass with a positive constant. The following quantitative argument will use the stronger direct positive slack representation instead.

## 5. Sharp coefficient and quantitative remainder

The projective derivative on a constant test at W=0 is J Kbar, where J=Pi_0(1) and Kbar is as in Section 1. This is the exact Dirichlet moment calculation in the many-fixed projective theorem. Formula (4) gives an alternative positive expression: for F=1 its pullback F_R=g_R is affine, so E_R(F_R)=0. Thus

    B_loss(F)=sum_i (r_i/L) (s_i^slack)'(0) V_i^S(H_0^(-n-1) F),
    B_loss(1)=J Kbar>0,

where H_0=sum t_i/r_i. Here B_loss is a positive functional because (iii) implies (s_i^slack)'(0)>0. Smoothness of the rational matching coefficients follows from D positive. The upper coefficient bound follows from the same t-independent projective hinge F=(1-sum Z_j/l_j)_+, its mean W=sum l_j/(d+2), and its coordinate-face/volume integral ratios (d+1)/l_j. Taylor expansion gives h<=A sum l_j+B sum c_j/l_j+O((sum l_j+sum c_j/l_j)^2). Optimize l_j=sqrt(B c_j/A); handle zeros by weight monotonicity and continuity of the bound. This proves the upper side of (1).

For the matching lower side, we now verify precisely the hypotheses needed in the quantitative projective theorem, replacing its medial-center condition by the positive boundary slack in (4). In its notation, rescale Z=h u, U=sum u, v=1-hU, q=k-2, and normalize a hypothetical violating convex test by int v^q Pi_W(F)/J du=1. Then

    Loss=(1/(J h)) int v^q Delta_W(F) du < 1,

and the normalized positive measures M_i^h=v^q A_i du have bounded mass and first moment by (5), and the integrated affine reconstruction error is O(h). These are precisely the inputs to Section 3 of the quantitative theorem. Its box-scaling proof of translated orthant rigidity therefore applies unchanged:

    |M_i^h(Q_b)-M_j^h(Q_b)|<=C sqrt(h)

uniformly over translated coordinate upper orthants. For the fixed tangential average K_h(u)=V(H_0^(-n-1)F_t(u))/V(H_0^(-n-1)), M_h=v^q K_h du, it also gives M_h(total)=1+O(sqrt(h)) and |M_h(Q_b)-M_i^h(Q_b)|<=C sqrt(h). Here K_h is convex in u by the affine fixed-t embeddings. No density of a singular joint weak limit is assumed.

Only the loss comparison in Section 4 of that theorem used the medial-center condition. To replace it, express the positive slack terms of (4) in t coordinates:

    Delta_W(F) >= sum_i (R_i/L) s_i^slack(W)
                                     V_i^S(H^(-n-1)F).

For U<=L0, a fixed large cutoff, Taylor expansion at W=hU gives

    Delta_W(F)/h >= U B_loss(F)-C h sum_i A_i.

Because B_loss is positive, U can be replaced by V0=sum_j min(u_j,R0), with R0 fixed as in the quantitative theorem. For U>L0 the global bound (5) gives Delta_W(F)/h>=kappa' U Pi_W(F), which dominates V0 B_loss(F) after choosing L0 sufficiently large, since V0<=d R0 and B_loss(F)<=C sum A_i. Thus globally,

    Delta_W(F)/h >= V0 B_loss(F)-C h sum_i A_i.

Integrated affine reconstruction controls the replacement of B_loss(F) by B_loss(hat ell) with O(h) error. The latter is a fixed linear combination sum_i l_i A_i (some l_i may have either sign), with sum_i l_i=B_loss(1)=J Kbar. Translated-orthant rigidity and the layer-cake formula for each min(u_j,R0) give

    Loss>= Kbar int V0 dM_h-C sqrt(h),
    1-Loss<=int(1-Kbar V0) dM_h+C sqrt(h).

This is exactly the loss bound required by Sections 5–6 of the quantitative theorem. Their remaining marginal box scaling, one-crossing line, positive weighted trace and final factor comparison depend only on this estimate, convexity and mass/first-moment bounds, and the same exact small-facet trace integrals. These inputs are unchanged. Applying that argument proves (1), with tau=1/(16d). In particular this extension does not require the prior unweighted medial-center derivative condition (d), which can fail for anisotropic weights.

## 6. Exact Bernstein certificates and open neighborhoods

The [reproducible rational checker](../sims/check_simplex_bernstein_flux_agent18.py) requires SymPy but no numerical optimizer. It constructs and checks the polynomial identities over the rationals using the following explicit recipe.

Write beta_i(W)=r_i prod_(j!=i)[1+(r_j-1)W]. Then R is a positive common scalar multiple of beta, so C_i(R)=C_i(beta). Work first with g_beta and clear D(beta) in the Hessian-flux identities. Each kernel coefficient in s has a polynomial numerator in W. Construct the integer matrix M of the homogeneous divergence and flux equations: columns indexed by (i,j,m) with i<j and nonnegative exponent vector m summing to d, in the specified lexicographic recursive order. Rows are divergence coefficients of degree d, followed by each facet's homogeneous degree-(d+1) flux coefficients. For a column, differentiate s_i s_j s^m twice in D_ij and take its two flux terms (k-1)s_j s^m on facet i and (k-1)s_i s^m on facet j. The target vector has divergence -D(beta) g_beta^d and boundary flux N_i(beta) g_beta^d sum_(j!=i) s_j restricted to facet i.

A univariate polynomial of degree at most m can be written as sum_j B_j binom(m,j) W^j(1-W)^(m-j), with exact Bernstein coefficients B_j=sum_(l<=j) p_l binom(j,l)/binom(m,l) for ordinary power coefficients p_l. Strict positivity of every B_j proves positivity throughout [0,1]. Convert every entry of the target vector to common Bernstein degree m. Each coefficient vector b_j must satisfy M x_j=b_j for the kernel numerator coefficients x_j. The checker stores small rational free-coordinate data (integers divided by 10000 times the particular-solution scale). It chooses the RREF pivot columns, their independent pivot rows, solves those rows exactly over Q with the stored free coordinates, and **checks every row equality and strict positivity of every coordinate**. Hence each reconstructed polynomial numerator has strictly positive Bernstein coefficients. Divide by positive D(beta) and by the appropriate positive degree-d common scale to get (ii) for R.

The checker also tests all Bernstein coefficients of D(beta) and N_i(beta) strictly positive, and those of

    [C_i(r)(1+(r_i-1)W) D(beta)-(1-W) N_i(beta)]/W

strictly positive after exact cancellation at W=0. This proves (i) and (iii) globally, not only at sampled W. Its exact output (minimum relative coefficient means min_j min(x_j)/max(1,||particular_j||_infty)) is:

| k,d | Bernstein degree | rank M | Minimum relative kernel coefficient | Minimum slack numerator Bernstein coefficient |
|---|---|---|---|---|
| 3,2 | 14 | 15 | 609231/16655000 | 625 |
| 3,3 | 21 | 22 | 6786367/1517913750 | 10378959/5536 |
| 4,2 | 22 | 46 | 6307579/654970000 | 347022/29 |

In each case rank M=number of rows-k. The k compatibility constraints are exactly the annihilation of affine moments by the full target signed functional, by integration by parts. They are independent: on divergence-only homogeneous polynomials s_i^d the matrix of moments V(s_j s_i^d) has diagonal/off-diagonal ratio d+1>1, hence is invertible. Thus the column space is precisely the compatible target vectors. For nearby positive r the algebra of Section 2 guarantees compatibility, even for every Bernstein coefficient (the affine constraints are linear and independent of W and r).

To make the neighborhood argument at fixed degrees, degree-elevate all strict Bernstein certificates to the fixed upper degree 4d(k-1), and slack and D,N certificates to their respective bounded degrees if needed. Degree elevation takes convex averages of Bernstein coefficients, preserving strict positivity. The resulting target coefficient vectors depend continuously on r; because they remain in the column space, applying any fixed right inverse on the image to their small differences changes the strictly positive kernel coefficient solutions by arbitrarily small amounts. Slack and denominator sign inequalities are also open. This proves a nonempty open r sector, with r_1 fixed to 1 if desired. Finally the checker differentiates the map (r_2,...,r_k)->(C_2/C_1,...,C_k/C_1) at the displayed r and obtains determinants 3888/4913, 252321723885/73264941824, and 17721900/141158161 respectively. They are nonzero, so the inverse function theorem gives genuine open fixed-weight ratio neighborhoods. Scaling all a_i merely rescales the capacity.

## 7. Scope

This provides a finite rational sufficient certificate for additional anisotropic exact zero-weight capacity sectors and their uniform sharp multi-small-facet asymptotics. The checker is deterministic rational verification, not a floating-point existence assertion; the positive solution tables were discovered computationally, then checked exactly. It does not claim feasibility of this particular coefficient ansatz for all r. Some strongly anisotropic examples fail that ansatz in exploratory linear programs; this alone says nothing about convex order or the true capacity. General positive finite-weight capacity and arbitrary far-from-equal fixed-weight sectors remain open. No original-problem count increment; independent analytic review and external priority pending.
