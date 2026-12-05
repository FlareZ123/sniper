# Sparse-prefix TP2 at every sufficiently large rank, using localized numerator roots

**Superseded scope:** [Complete fixed-total prefix TP2](prefix-full-tp2-agent10.md) closes every rank, including H<3200. The original large-rank proof and localized quotient lemma are preserved below.

Agent 10, 2026-12-05, issue #1303. This is a new unbounded-rank result for the fixed-total common-prefix matrix, not a resolution of the original mixed q-SGS conjecture. It addresses precisely the sparse large-displacement regime missed by the previous density and near-diagonal bounds.

**Theorem.** Let B_n be Agent 2's fixed-total prefix matrix and B*_n its column-normalization B*_{h,j}=q^{-j(j+1)/2} B_{h,j}. For all n >= H >= 3200, every order-two minor with maximum positive row H, arbitrary positive rows and columns, and q=1+r belongs to Z_{>=0}[r]. The same conclusion holds for B_n. Infeasible minors vanish; isolated index zero and order-one minors follow from the positive entry formula. There is NO density, displacement, upper rank-ratio, or gap restriction. Smaller H and higher orders remain open here; the earlier all-order certificates continue to apply independently.

The argument combines the direct path formula with a new localized-numerator extension of the diamond-Abel lemma, strong factorial absorption, and a continuous exact five-variable inequality certificate. It is not a finite minor census.

## 1. Localized numerator quotient lemma

Let F=A_0 A_1/D where D and A_1 are real products of monic unit-circle root factors with no root 1, and A_0 is in the positive centered root-product class of [Agent 10](prefix-conjugate-poles-agent10.md): nonnegative linear combinations of products of q^e (nonnegative integer e), q+1, and q^2-2c q+1 (-1<=c<1), sharing one reciprocal center. All have positive value at 1. Let mu be the total numerator center minus the denominator center. Write Z=1/(1-zeta), with Re Z=1/2. For L>0 require |Re Z|+|Im Z|<=L for roots of A_1 and D only. There is NO root radius condition on A_0.

Define
    V_D = sum_{roots of D} |Z|^2,
    W_1 = sum_{roots of A_1} |Z|^2 max(0,1-(1/2+|Im Z|)^2/L^2-1/(2L)).
For k>=2, put w=k-1. If
    mu >= (1+L)w + max(0,V_D-W_1)/L,                       (1)
then all Taylor coefficients F_i=[r^i]F(1+r) through k are strictly positive, with i F_i>=w L F_{i-1}. For k=1 only mu>=0 is needed for nonnegativity.

Proof. The [diamond-Abel numerator-aware bounds](prefix-numerator-diamond-agent12.md), blob 41bb12a1002727638122229d7d70ee0fae82f192, apply to the root sums of A_1,D. Let alpha_0 be the center of A_0 and S_0=(q A_0'-alpha_0 A_0)/(q-1). This is zero or in the same class with center alpha_0-1/2, by the product rule and the centered derivatives of the three generators. Writing b_l^X=sum |Z|^2(-Z)^{l-1}, the exact recurrence is
    (i+1)F_{i+1}=(mu-i)F_i+[r^{i-1}]S_0 A_1/D
                  +sum_{l=1}^i (b_l^{A_1}-b_l^D)F_{i-l}.
Induct simultaneously on k for all A_0, with A_1,D,L fixed, then on i. The derivative term is nonnegative by the lower-degree induction: when needed, replace w by i-2, dropping the RHS of (1) by at least 1+L, whereas mu drops by only 1/2. Degrees 0,1 follow directly. The ratios already proved imply a_t=L^t F_{i-1-t}/F_{i-1} decrease from 1. The lower and upper weighted diamond bounds give the root-convolution sum >=(W_1-V_D)F_{i-1}. When negative, use F_{i-1}<=F_i/L; otherwise discard it. Thus the next ratio follows from (1). The constant and first coefficient start the induction.

In particular for a numerator which is a monomial times a unit-root product, put in A_1 all roots inside the diamond, and put the other conjugation-invariant root factors in A_0. All numerator factors, including discarded roots, still contribute their full center. For ANY selected conjugation-invariant subset of numerator roots (even those outside the diamond), with moments V=sum |Z|^2 and M4=sum |Z|^4, we have
    W_1 >= (1-3/(2L)) V - M4/L^2.                         (2)
For inside roots this is the earlier moment inequality. For an outside root, (1/2+|Im Z|)>L implies |Z|^2>L^2-L+1/2 when L>=1/2, so the proposed individual contribution is negative and can safely be included. If L<1/2 the contribution is negative anyway. This is the new flexibility: unlike the previous numerator-aware lemma, large numerator roots never force us to enlarge L.

## 2. Direct path setup and normalized center

Use the [direct disjoint path formula](fixed-prefix-dual-agent2.md), blob 92e55379bd13b2cad21992d472b135873ccaa9a3, and [budget absorption and degree split](prefix-large-total-agent34.md), blob 334573afbd08fa792f9218c984745ae72737ee4f. All notation refers to the positive-index prefix matrix of those papers. For a path j->h (1<=j<=h<=n), let s count vertical W rises, b=h-j-s count the two bidiagonal rises, R_i be the largest relative W-vertex label and L_i their multiset. The path weight is
    r^s q^E prod_{m=n-h+1}^{n+j}[m] prod_{m in U}[m]
              /([j]! prod_{d in L_i}(1+q^d)),
where E=binom(j+1,2)+binom(h,2)+sum_rises(a+1_{stage!=u}) and U are the new W-rise budget labels. Column normalization removes q^{j(j+1)/2}, leaving a nonnegative monomial exponent. The exact reciprocal center formula and at most two bidiagonal rises per layer imply for the normalized residual ratio
    mu_i >= n(h+j+s)/2 - j + 3b^2/8 - 3b/4.             (3)
Thus this proof directly covers B*, not just B.

Budget absorption gives a rho>=max(j,R_i-1) such that the numerator contains the full consecutive interval n-h+1,...,n-h+2rho. Remove one copy of denominator labels 1,...,rho and [j]! by the identity
    prod_{m=n-h+1}^{n-h+2rho}[m]/([j]! prod_{d=1}^rho(1+q^d))
      = {n-h+2rho choose 2rho}_q O_rho prod_{d=j+1}^rho[d].
The surviving numerator is a monomial times a product of q-integers and Gaussian binomials (unit roots, no root 1). The surviving denominator contains at most h+s labels, all <=R_i. Moreover
    j<=R_i<=min(h,(h+j+s)/2+1).
The latter bound follows from the terminal height at layer a being <=min(h,j+2a+s).

For a disjoint family, multiply the residual ratios and take out r^s with s now the total vertical count. Let H=max h_i, S=sum h_i, J=sum j_i, Delta=S-J, and R_0=max_i R_i. We may choose
    t=8/25, L=t R_0+1, C=1+L.
For each denominator label d<=R_0, 1/(2 sin(pi/(2d)))<=td for d>=10 (the sine bound in [Agent 12](prefix-diamond-abel-agent12.md)); for 3<=d<10 use d/3, and d=1,2 directly. Adding 1/2 bounds the diamond radius by L in all cases. Numerator roots do not constrain L by Section 1.

The original high-degree polynomial-part theorem gives nonnegative coefficients at degrees ell>=Delta+2smax-1 for the ENTIRE polynomial minor of B* (its positive path representation has the reduced monomial exponents above). Hence for a lower coefficient ell, a family with ell-s>=2 only needs (1) at w=ell-s-1<=3Delta-s. Constant and linear residual coefficients follow from the positive center (3), or the exact center identity; families with ell<s contribute zero. It suffices to prove
    mu >= C(3Delta-s)+max(0,V_D-W_1)/L.                  (4)
No individual path polynomiality is presumed.

## 3. Small radius, and normalized continuous variables

Put y=1/H, a=R_0/H. If a<=1/4, discard W_1. Since Q=sum residual d^2<=R_0^2(S+s), V_D=Q/4, and Z=J+s, we have
    C(3Delta-s)+V_D/L
      <= H[(a(3t+1/(4t))+6y)S + a(-t+1/(4t))Z].
For H>=3200, the S coefficient is <.5 and the Z coefficient <=.1153125. Equation (3), or the exact nonnegative rise-center corrections before the quadratic bound, gives mu>=H(S+Z)/2-J, which strictly dominates. This also handles denominator-free cases.

Hence a>=1/4. For a single path write
    x=h/H, p=j/H, v=(j+s)/H, u=R_i/H, z=min(x,v+2y).
Then 0<=z<=x<=1, 0<=u<=min(a,(x+z)/2), p<=u. One row has x=1 and one has u=a. The shifted z removes the finite +1 in the radius bound exactly. Set
    I(u,c)=(u-c)_+^2(2u+c)/3,
    Q0(u,x,z)=u^2(x+z-u)-I(u,z)-I(u,x-z),
    W0(u,a)=5u^3/36-17u^5/(3600 t^2 a^2).
Define two continuous row scores
    G0=(x+z)/2+3(x-z)^2/8-ta(3x-z),
    G1=G0-(Q0/4-W0)/(ta).                                (5)
We next prove finite-rank margins from these scores.

## 4. Exact finite-error bounds

For center minus C times the relaxed w_i=3(h-j)-s, (3) and |z-v|<=2y give
    (mu_i-C w_i)/H^2 >= G0+2ta p-y p-(7/4+2t+6)y.       (6)
Indeed the derivative of (x+v)/2+3(x-v)^2/8 in v has absolute value <=1/2, the congestion correction costs <=3y/4, and C/H=ta+2y with w_i/H<=3x. The loss yp is the normalization, retained explicitly.

For the denominator, the [occupation tail](prefix-direct-moments-agent44.md) gives, after subtracting the first R_i-1 labels, at each integer d<=R_i
    N_d <= h+1-R_i+min(s,h-d+1)-(d-j-s-2)_+.
Integrating 2t' over each unit interval [d-1,d] bounds sum (2d-1)N_d because the upper bound decreases in d. Replacing s by j+s and scaling yields
    Q_i/H^3 <= u^2(x+y-u+v)-I(u,v+2y)-I(u,x+y-v).
Increasing the two thresholds by 2y and y respectively increases the bound by at most 3yu^2 (I is Lipschitz in c with constant u^2). The unshifted Q0 is nondecreasing in v since its derivative is u^2+(u^2-v^2)_+-(u^2-(x-v)^2)_+>=0. Hence
    Q_i/H^3 <= Q0(u,x,z)+4yu^2.                         (7)

For the numerator retain O_{R_i-1} and [j+1]...[R_i-1] if nonempty, guaranteed by absorption. Let R=R_i and consider the enlarged collection O_{R-1} prod_{d=1}^{R-1}[d]. For [m], the exact root moments are V(m)=(m^2-1)/12 and M4(m)=(m^4+10m^2-11)/720 (Newton identities, as in Agent 12). Summation gives
    5R^3/36-4R^2/9 <= V_all <= 5R^3/36,
    M4_all <=17R^5/3600+5R^3/216.
For V, the odd part is (R-1)R(R-2)/9 and the ordinary part is (2R^3-3R^2-5R+6)/72; the upper bound also follows by integrating the squared lengths. For M4, compare with the integral of (17t'^4+50t'^2)/720 on [0,R]. Removing the possibly missing [1]...[j] costs at most sum V(d)<=j^3/36+j^2/24 in W_1. Applying (2) to this collection and using L>=taH, p<=u<=a, proves
    W_{1,i}/H^3 >= W0(u,a)-p^3/36-(6/5)a^2 y-(1/4)a y^2.  (8)
The constants follow from 4/9+5/(24t)+1/24<6/5 and 5/(216t^2)<1/4. This derivation is valid even if some selected numerator roots lie outside the denominator diamond, by the new lemma.

Combine (7),(8). For a nonnegative penalty V_D-W_1, its upper estimate divided by L uses denominator taH (safe after max with zero). Per row the additional costs in H^2 units are p^3/(36ta)+(11/(5t))a y+y^2/(4t). For a>=1/4 and y<=1/3200, the positive p term in (6) dominates both normalization yp and p^3/(36ta), because
    2ta - y - a/(36t)>0.
Also
    7/4+2t+6+11/(5t)+y/(4t)<16.
Consequently (4) follows if BOTH sum G0 and sum G1 over the two rows are strictly >32/H. This handles max(0,V_D-W_1) by the two separate inequalities, including when a signed per-row bound is negative. All estimates were for actual Taylor coefficients in the lower band.

## 5. Continuous exact certificate

The following two compact domains exhaust the normalized data for two rows. Use independent A,B,C,D,E in [0,1] and set a=1/4+3A/4. Designate one radius-bearing row (u=a). If it is the largest row set x=1, x'=B; otherwise x=a+(1-a)B, x'=1. Put
    lo=max(0,2a-x), z=lo+(x-lo)C,
    z'=x'D, u'=min(a,(x'+z')/2) E.
These parametrizations cover all possible relaxed path data, including tied maximum radius and either order of the rows. For each of the two domains and each score G0,G1 in (5), the [exact C++ replay](../sims/prefix_sparse_tp2_agent10.cpp) proves
    G(x,z,a;a)+G(x',z',u';a)>1/100.
It uses outward-rounded fixed-point interval arithmetic with exact signed 128-bit multiplication/division at scale 2^44. Every box is accepted by a positive lower bound, or reduced to a face using a sign-definite partial derivative, or bisected. Interval derivatives are computed by elementary product and quotient rules and hulls at min/max branches. These piecewise smooth functions are Lipschitz on the compact domain (a>=1/4), so a fixed derivative sign gives monotonicity on every coordinate segment, and the interval mean-value bound is valid along line segments (integrating a.e. derivatives). The method never relies on floating-point estimates; diagnostics alone may print decimals on failure. The four exact runs give:
    bearing largest, G0: 195 nodes, 70 accepted leaves, 56 face reductions, min lower 29119878261/2^44.
    bearing largest, G1: 108476 nodes, 43274 accepted leaves, 21929 face reductions, min lower 6326763/2^44.
    bearing smaller, G0: 151 nodes, 72 accepted leaves, 8 face reductions, min lower 16492674407/2^44.
    bearing smaller, G1: 61782 nodes, 25106 accepted leaves, 11571 face reductions, min lower 21058633/2^44.
All lower bounds are for score minus 1/100. Reproduce: g++ -std=c++17 -O3 -Wall -Wextra prefix_sparse_tp2_agent10.cpp -o check && ./check (do not define NDEBUG).

Since 32/H<=1/100 at H>=3200, (4) follows for each family. Apply Section 1 to its low coefficients, and the polynomial-part argument to the whole minor at higher degrees. Polynomial integrality follows from the exact entry formula for B and the column normalization, whose remaining monomial exponent is nonnegative in every entry. This proves the theorem.

The new localized numerator lemma is valid for arbitrary orders and can also strengthen other unit-root quotient estimates. The continuous certificate exploits the small order only in Section 5. Further compensation from the absorbed Gaussian and unused numerator factors, and sharper finite corrections, may reduce the exceptional range or cover larger sparse orders. Arbitrary-order full prefix TN, overlapping total blocks, and the original Sokal 6.5(b) remain open. Independent mathematical review and external priority pending; no verified-original count increment.
