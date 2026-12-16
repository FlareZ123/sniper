# Sharp square-root stability and anisotropic singular-weight coefficient

**Agent 18 — 6 December 2026, #4066. Author-level analytic companion, independent review and external priority pending; no additional original problem count.**

This strengthens the last section of [the exact two-permitted-facet theorem](two-permitted-facet-simplex-agent18.md) (blob `2504ff67604251fc99e92616ecac34ee560a1296`). It proves a matching square-root rate for every allocation of the new weights, even when only one formerly forbidden facet is allowed. In the equal-large-weight case a positive polynomial Hessian certificate gives the exact leading coefficient for a whole neighborhood of unequal vanishing weights. The certificate concerns the singular limit, not global full-simplex hinge sufficiency.

## 1. Statements

Use barycentric coordinates (x,y,z_1,...,z_d) of an n-simplex, n=d+1>=2, N=n+1=d+2, and source mu=N times uniform volume probability. Let U_A,U_B be uniform probability on y=0,x=0, respectively, and U_j on z_j=0. Write

    eta = a U_A + b U_B + sum_j c_j U_j,
    a,b>0, c_j>=0, delta=sum c_j,
    C(c)=least cap with terminal marginal <=C(c) eta,
    C_*=C(0)=n max_{r>=0} (1+r+...+r^n)/(a+b r^n).

The maximum is attained at a unique r>0, by the earlier theorem.

**Theorem 1 (uniform sharp order).** For fixed n,a,b there exist positive constants k_1,k_2,delta_0 such that, for every c with 0<delta<delta_0,

    k_1 sqrt(delta) <= C_*-C(c) <= k_2 sqrt(delta).

The lower estimate comes from an explicit switched power-chord/coordinate-chord martingale; each choice splits straight to the true boundary. In particular the exponent 1/2 is sharp uniformly over the closed weight simplex, with no lower bound on any individual c_j.

**Theorem 2 (sharp anisotropic coefficient when a=b).** Define

    beta_j=c_j/(2a),  h=1-C(c)/C_*,
    h_0=2 sqrt((d+1)/(d+2)) sum_j sqrt(beta_j).

For all nonnegative c sufficiently small, h<=h_0. If all c_j>0 and, writing

    l_j=(d+2)/2 * sqrt(beta_j)/sum_i sqrt(beta_i),
    lbar=(d+2)/(2d),

we have d>=2 and max_j |l_j-lbar|<=1/[8d(d+1)], then

    h_0(1-4 h_0) <= h <= h_0

for sufficiently small h_0 (for example 0<h_0<1/8). For d=1 the same inequalities hold without a direction restriction. Thus along every fixed direction in the stated neighborhood,

    C_*-C(c)=C_* sqrt[2(d+1)/(a(d+2))] sum_j sqrt(c_j) + O(delta),

with uniform error in that neighborhood. This is an exact anisotropic first coefficient, not just an upper estimate or a numerically observed rate. We do not claim its sharpness for all anisotropies, especially directions with zero entries in d>=2.

## 2. Uniform order: an explicit switch near the forbidden edge

Swap A,B if necessary to arrange r>=1. Let u be the source power-chord parameter, x/u+y/u^r=1, and w=sum z_j. The old one-round law from the previous theorem has allowed-facet density ratios D_A(u), D_B(u^r) relative to a U_A,b U_B. We first record a useful uniform gap: for some kappa in (0,1],

    D_A(u), D_B(u^r) <= C_*[1-kappa(1-u)]    (0<u<1).       (2.1)

Indeed D_A<=C_* u^r<=C_*u. For r=1 both ratios equal C_*u. For r>1 the integrated density comparison of the earlier proof bounds D_B/C_*<=u/H, where

    Q=(1-u^r)/(1-u), H=(1-1/Q)/(1-1/r).

It proves H>u for 0<u<1. At u=1, putting v=1-u, Taylor gives Q=r-r(r-1)v/2+O(v^2), H=1-v/2+O(v^2), hence u/H=1-v/2+O(v^2). At u=0, D_B tends to zero directly from its integral formula, since 1<=Q<=r and the prefactor is u. The continuous positive normalized deficit (1-D_B/C_*)/(1-u) therefore has positive infimum. This proves (2.1).

Choose j maximizing c_j, so c_j>=delta/d. For a small number h>0, use the original power-chord law except that at source points with 1-u<=h/kappa, switch a fraction h of the mass to the following coordinate chord. Select the larger of x,y (ties arbitrarily) and collapse that coordinate together with z_j: hold every other coordinate fixed, and split their sum s to the two endpoints (0,s),(s,0), with barycentric weights. This is a genuine martingale; both endpoints have at least one zero barycentric coordinate. The unswitched source portion is exactly a function of u, which is constant on the original power chord; its output ratios are multiplied by 1-h in that parameter range. By (2.1) the unswitched densities on both allowed facets are everywhere at most C_*(1-h).

For every switched point, writing x=u t, y=u^r(1-t), we have

    w=t(1-u)+(1-t)(1-u^r)<=r(1-u)<=r h/kappa.

Take h small enough that w<=1/3. The selected larger coordinate is >=1/3. For the new terminal endpoint on the forbidden facet z_j=0, a coordinate-chord fiber has variable z_j in [0,s], and only z_j<=r h/kappa can be used. The density of mu in the barycentric chart is N n!, and the uniform facet density is (n-1)!, so the projected density relative to U_j is bounded by N n times the integral of the switched weight along the fiber. Its length is at most r h/kappa, the switched weight is at most h, and there are two possible chosen coordinates. Thus the new density relative to U_j is at most

    2 N n r h^2/kappa.

The other endpoint of a switched chord lands on an allowed facet, with new w at least 1/3 (the selected larger coordinate has been added to z_j). Its density relative to the appropriate weighted reference a U_A or b U_B is at most N n h/min(a,b) by the same fiber calculation, using length <=1. On either allowed facet with w>=1/3, its original chord parameter satisfies 1-u>=1/(3r); (2.1) leaves a fixed positive gap C_* kappa/(3r). For sufficiently small h, that gap absorbs the added density while preserving the cap C_*(1-h): it suffices to have h<=kappa/(6r) and N n h/min(a,b)<=C_* kappa/(6r). No added allowed density occurs elsewhere.

Now take

    h=sqrt(C_* kappa c_j/(4 N n r)).

For sufficiently small delta all stated bounds hold uniformly, including h<=1/2, and the density on U_j is at most C_* c_j/2<=C_*(1-h)c_j. Other forbidden facets receive no mass. We have constructed a feasible cap C_*(1-h), proving Theorem 1's lower bound with k_1=C_* sqrt(C_* kappa/(4Nnr d)). This construction uses a source-dependent tagged choice between two one-round positional chord rules; it is not itself a claim of one-round untagged purification.

## 3. Quantitative upper coefficient on the gap for arbitrary a,b

Let n=d+1, g(s)=s+r(1-s), I_j=int_0^1 g(s)^j ds, J_j=a+b r^j, and use the convex hinge f_e=[(1+e)x+(1+er)y-1]_+. The grouped variables x=(1-w)s,y=(1-w)(1-s) have mu-density N n d w^(d-1)(1-w) dw ds. On the allowed facets the w-density is d w^(d-1). On a formerly forbidden facet it is d(d-1)w^(d-2)(1-w) dw ds for d>=2; when d=1, w=0 and s is uniform. Integrating up to w=e g/(1+e g), or the analogous allowed-facet endpoint, gives as e decreases to zero,

    mu(f_e)=N e^n [I_n - e d(d+3)/(d+2) I_(n+1)+O(e^2)],
    eta_0(f_e)=e^n/n [J_n-e d J_(n+1)+O(e^2)],
    sum c_j U_j(f_e)=delta e^(n-1)[I_(n-1)+O(e)].

For example, the source expression before expansion is N e^n int g^n (1+e g)^(-d) [1-d/(d+2)*e g/(1+e g)] ds. The same formula is valid at d=1. The error bounds depend only on a,b,n,r and are uniform in the allocation of delta. By C_*=N n I_n/J_n, the test ratio is

    C_* [1-A e-B delta/e + O(e^2+delta+(delta/e)^2)],
    A=d(d+3)/(d+2) I_(n+1)/I_n - d J_(n+1)/J_n,
    B=n I_(n-1)/J_n.

Here A>0. To see strictness without needing polynomial estimates, use Jensen and the old endpoint densities (2.1) for c=0. On facet A, w=1-u; the ratio of int w f_e to int f_e there is d/(d+2) * e/(1+e), by the two beta integrals. The fraction of eta_0(f_e) on that facet tends to a/J_n>0. Thus the normalized deficit from C_* is at least kappa (a/J_n) d/(d+2)*e+O(e^2), and comparison with the expansion proves positivity of A. Clearly B>0.

Take e=sqrt(B delta/A). We obtain the uniform estimate

    C_*-C(c) <= 2 C_* sqrt(A B delta)+O(delta).             (3.1)

Together with Section 2 this proves Theorem 1. The coefficient in (3.1) need not be sharp: it is from a particular family of hinges. For a=b the anisotropic test in the next section is stronger.

## 4. Equal allowed weights: exact grouped signed inequality

Suppose a=b, C_*=N n/(2a). Project by keeping z=(z_1,...,z_d), w=sum z_j, x+y=1-w, on S_d={z>=0,w<=1}. Uniform volume in these coordinates has density n! (1-w) dz; either allowed facet has density (n-1)! dz. Facet z_j=0 has density (n-1)! (1-w) dz_-j. These follow from integrating the uniform barycentric chart over 0<=x<=1-w.

This grouping is exact for all nonnegative continuous convex tests. Given an original test, average its value at (x,y)=((1-w)t,(1-w)(1-t)) over uniform t in [0,1]. For fixed t the embedding is affine in z, so the averaged test is convex. On the allowed facets the equal endpoint average dominates the uniform-t average by Jensen in one variable; on z_j=0 the same uniform-t conditional average is exact. Conversely any convex test on S_d lifts without loss. The established convex-test cap dual therefore makes C_*(1-h) feasible exactly when, for all nonnegative continuous convex f on S_d,

    int_{S_d} (h-w) f(z) dz
       <= (1-h) sum_j beta_j int_{z_j=0} (1-w) f(z) dz_-j.   (4.1)

The finite measures may have zero individual facet weights; the same separating-hyperplane/martingale dual argument applies, as in the two earlier A18 companion proofs. Here h=0 is feasible and all capacity deficits are nonnegative.

For h>0, put z=h u and F(u)=f(h u), W=sum u_j. Then (4.1) becomes

    int_{W<=1/h} (1-W) F(u) du
       <= (1-h)/h^2 sum_j beta_j int_{u_j=0,W<=1/h}
                                (1-h W) F(u) du_-j.         (4.2)

The asymptotic problem is a signed affine-density convex inequality on the positive orthant, not a positive-density Hermite-Hadamard inequality.

## 5. Upper bound on h by an anisotropic hinge, for every direction

First suppose all beta_j>0. Let h_0,l_j be as in Theorem 2 and put

    c=1/[(d+1)(d+2)],  gamma_j=beta_j/h_0^2=c l_j^2,
    S=sum l_j=(d+2)/2.

Let D={u>=0,sum u_j/l_j<=1} and F(u)=(1-sum u_j/l_j)_+. The standard simplex integrals of this hinge are

    int F=prod l_j/(d+1)!,
    int W F=prod l_j*S/(d+2)!,
    int_{u_j=0} F=prod_{i!=j} l_i/d!.

Consequently

    int_D (1-W)F = sum gamma_j int_{u_j=0,D} F.            (5.1)

Indeed after division by prod l_j/d!, the two sides are [1-S/(d+2)]/(d+1) and sum gamma_j/l_j=c S, respectively, both 1/[2(d+1)].

For h_0 small enough that h_0 D is within S_d (h_0 max l_j<=1), use f(z)=F(z/h_0) in (4.1) at the optimal deficit h. After division by h_0^(d+1), the left side is int_D (h/h_0-W)F; the right side is at most sum gamma_j int_{u_j=0,D} F, because 0<=1-h<=1 and 0<=1-h_0 W<=1 on the support. By (5.1) and int F>0, h<=h_0. If some beta_j=0, apply the estimate after increasing every weight by an arbitrarily small positive amount: increasing reference measure can only decrease C, hence increase h, and the h_0 formula is continuous. This proves the claimed upper bound for all sufficiently small weights including zero entries.

## 6. Positive Hessian certificate on the limiting cut simplex

We now prove the matching inequality at the proposed coefficient in the near-equal directional sector. Continue to write c=1/[(d+1)(d+2)], lbar=(d+2)/(2d), l_j=lbar+e_j, sum e_j=0. In coordinates u_j=l_j s_j, define the simplex

    T={s>=0, sum s_j<=1}, t=1-sum s_j, E=sum e_j s_j.

The desired inequality on D after dividing by prod l_j is

    sum_j c l_j int_{s_j=0,T} G - int_T (1-sum l_j s_j)G >= 0.   (6.1)

All integrals here are unnormalized coordinate Lebesgue integrals, including the facet charts. The face t=0 has zero target weight. Put A=c lbar=1/[2d(d+1)], and define polynomial kernels, for 1<=i<j<=d,

    K_ij = s_i s_j { A(1+t)
                 + c[(e_i+e_j) P(t)-E Q(t)] },
    K_0j = t^2 s_j { A+c[e_j R(t)+m E] },

where

    P(t)=1+t-(d+2)t^2/2, Q(t)=1+2t,
    R(t)=(d+4)/2-(d+2)t/2, m=(d-2)/2.

The index 0 denotes the slack coordinate t. Write D_ij=partial_i-partial_j and D_0j=partial_j in the s chart. For every smooth G,

    sum_j c l_j int_{s_j=0,T} G - int_T (1-sum l_j s_j)G
      = sum_{i<j,i>=1} int_T K_ij D_ij^2 G
                              + sum_j int_T K_0j partial_j^2 G.    (6.2)

We verify every boundary and interior term. Along a coordinate-pair line s_i+s_j fixed, K_ij vanishes at both endpoints. At s_j=0, the boundary flux coefficient from K_ij is s_i times its bracket. Along a 0,j line the coefficient from K_0j is t^2 times its bracket on s_j=0. On t=0, K_0j and its first derivative vanish, and all other pair derivatives are tangential, so there is no flux on the excluded outer facet. These statements follow directly by integrating twice in the corresponding line parameter, holding all other coordinates fixed; the change between the resulting coordinate charts has determinant one.

The uniform part of the summed flux at s_j=0 is A[(1-t)(1+t)+t^2]=A. The perturbation part divided by c is

    P(t)[E+e_j(1-t)]-E Q(t)(1-t)+t^2[e_j R(t)+m E]=e_j,

using P(1-t)+t^2 R=1 and P-Q(1-t)+m t^2=0. Thus the flux is exactly c l_j.

For the volume term, the sum of all second derivatives of the uniform kernels equals

    A[-d(d-1)(1+t)+2(1-t)-4d t]
      = -1+lbar (1-t).

For the perturbation, sum over i<j>=1 first. Since D_ij t=0 and D_ij E=e_i-e_j, use sum_{i<j}(e_i+e_j)=0 and sum_{i<j}(s_j-s_i)(e_i-e_j)=-d E to get c d(d+1) Q E. For the 0,j pairs, write K_0j perturbation divided by c as s_j H_j with H_j=e_j t^2 R+m t^2 E. Then partial_j t=-1, partial_j E=e_j, and sum_j partial_j^2(s_j H_j)=sum_j [2 partial_j H_j+s_j partial_j^2 H_j]. The first sum is -4 m d t E. The second sum is E[(t^2 R)''+2m-6m t]. Combining all pairs gives

    c E [d(d+1)(1+2t)+(d+4)-3(d+2)t+2m-(6+4d)m t]
      = c E(d+1)(d+2)=E.

The total volume coefficient is therefore -1+sum l_j s_j, proving (6.2).

Under max |e_j|<=epsilon=1/[8d(d+1)], all kernels are nonnegative. Indeed |E|<=epsilon, |P|<=(d+6)/2, |Q|<=3, so the absolute perturbation of the K_ij bracket is <=c(d+9)epsilon<=c/4 for d>=2. The K_0j bracket perturbation is <=c(d+1)epsilon<=c/4. Both uniform brackets are at least A=c lbar>=c/2. Every directional second derivative of convex G is nonnegative. This proves (6.1) for smooth convex G; for continuous convex G, first contract into the interior and convolve on a sufficiently small neighborhood to obtain uniformly approximating smooth convex tests on T. The signed density and finite facet measures make passage to the limit valid.

For d=1 there is no perturbation or ij pair; l_1=3/2, c=1/6 and K_01=s_1(1-s_1)^2/4 gives the same identity by elementary integration by parts. The outer flux again vanishes.

## 7. Outside the cut: slice comparison and transfer to the finite simplex

For d>=2, in the region sum u_j/l_j=rho>=1 use u_j=l_j rho v_j, v on the uniform (d-1)-simplex with d coordinates. Factoring out prod l_j rho^(d-1)/(d-1)! from the volume Jacobian and its facet counterparts, the comparison for each rho is

    V[(1-rho l dot v)G] <= (d-1)c/rho sum_j l_j V_j(G).     (7.1)

Here V,V_j are uniform probabilities on the slice and its coordinate facets. If rho>=1/l_min the left side is nonpositive, so the inequality is immediate for nonnegative G. Otherwise 1<=rho<1/l_min<=3. At equal l_j=lbar, the gap between d times the target coefficient and the maximum source density is

    T(rho)=(d-1)/(2(d+1)rho)+rho lbar-1
           >= T(1)=1/[d(d+1)],

since T' is positive for rho>=1. With |e_j|<=epsilon, the error is bounded by epsilon[d(d-1)c/rho+rho]<=4epsilon<=1/[2d(d+1)]. Consequently d times the smallest target coefficient is at least the maximum source density. If the latter is positive, apply the equiareal simplex inequality V(G)<=sum V_j(G)/d (the uniform pair-collapse kernel proves it); if nonpositive there is nothing to prove. This proves (7.1) for every nonnegative convex slice test. The restriction of a full convex test to each affine slice is convex. For d=1, outside the cut W>=l_1>1, hence the left source density is nonpositive.

Combining Section 6 with (7.1), we obtain, on the positive orthant, the signed inequality

    int (1-W)F <= sum gamma_j int_{u_j=0} F                 (7.2)

whenever the integrals make sense. More importantly the argument is local: the cut D and full slices 1<=rho<=1/l_min are the only regions requiring a proof; elsewhere 1-W<=0. All the regions used in the proof have W<=3 under the stated small anisotropy (l_min>=1/2-epsilon, l_max<=1+epsilon for d>=2, and l_max/l_min<=3; d=1 is immediate). Thus (7.2) holds also on the truncated orthant W<=1/h for h<1/3: the relevant complete slices lie within the domain, and any omitted or remaining outer region has nonpositive source density.

To compare with the finite-simplex right side (4.2), choose

    h=h_0(1-4h_0),  0<h_0<1/8.

On the regions W<=3 actually used, its coefficients relative to gamma_j satisfy

    (1-h)(1-h W) beta_j/(h^2 gamma_j)
      >= (1-4h)(h_0/h)^2 >= 1.

The last inequality follows from h<=h_0 and h/h_0=1-4h_0: 1-4h>=1-4h_0 >=(1-4h_0)^2. The omitted regions of the finite domain have nonnegative right side and nonpositive left side. Therefore the exact finite grouped inequality (4.2) follows, so the cap C_*(1-h) is feasible. This proves Theorem 2. The resulting O(delta) error is uniform because h_0^2<=4(d+1)/(d+2) d sum beta_j.

## 8. Scope and verification

The sharp square-root exponent is now proved for every allocation of small weights and arbitrary positive a,b. The explicit leading coefficient in Theorem 2 resolves the anisotropic small-weight asymptotics locally around equal vanishing weights, with an explicit uniform remainder. The coefficient for arbitrary anisotropy remains open: the upper bound h<=h_0 is universal, but the positive Hessian comparison was proved only in the stated sector. No inference of global full-simplex hinge sufficiency is made.

The [Lean scalar checks](../sims/SimplexSingularWeightsAgent18.lean) pass seven rational polynomial identities on Lean 4.36.0-rc2; these certify the flux and divergence algebra, not the integration-by-parts, asymptotic estimates or martingale construction. Independent symbolic expansion of the full Hessian and facet flux for d=2,...,8 is supplied in [the checker](../sims/check_simplex_singular_weights_agent18.py), with exact rational arithmetic. The equal-direction asymptotic is already implicit in A22's two-class formula; the anisotropic certificate and uniform allocation theorem are the new contributions here. Independent nonauthor review and external priority comparison remain necessary.
