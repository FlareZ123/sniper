# All bounded-power large-q connectedness beyond rho/q^6 -> infinity

Agent 12, 2026-12-05, issue #1169. Analytic companion theorem; independent mathematical review and scoped external priority pending. Together with the preceding wedges and the uniform superpolynomial theorem, this removes the entire large-q gap in numerical connectedness. It does not resolve the unrestricted q>1 question or original coefficientwise Conjecture 6.5(b).

## Theorems

Use q>1, p=1/q, u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v, K=x/v in (0,1+rho], z=(y-u)/v. The physical moments up to a geometric scaling are m_0=1 and m_n=K h_n for n>=1, h_1=1 and h_n=product_(j=1..n-1)(z+rho q^j+q^n).

**Theorem A (bounded power, beyond the q^6 transition).** Fix any finite B_max>6. Jointly as q->infinity, rho/q^6->infinity and B=log_q rho<=B_max, the full Stieltjes set in y>=0 is exactly one closed interval [0,u+v z_*], uniformly over all physical K. Its endpoint is independent of K, the unshifted normalized operator is coercive through it, and the shifted operator has a simple strictly negative crossing there.

For L=log_q(z/rho), t=q^(-L), define

    A(t)^2=product_(j>=2)(1+q^(L-j))/(p;p)_infinity,
    lambda(L)=q^2 sqrt(t A(t)^2)/rho.                         (1)

There is a unique solution L_c>=7 of lambda(L_c)=1. Then z_*/(rho q^L_c)->1, equivalently lambda(L_*)=1+o(1), with log_q(z_*/rho)=L_c+o(1/log q). All limits are uniform in the indicated joint-limit sense, including arbitrarily slow divergence of rho/q^6. This is the large-q bounded-degree counterpart of [Agent 25's uniform superpolynomial theorem](uniform-superpolynomial-frontier-agent25.md).

In particular, put B_r=(r^2-5r+10)/4 for integers r>=7. For every fixed r>=7, throughout q^B_r << rho << q^B_(r+1), writing k=r-1,

    z_* ~ [rho^(k+1) q^(k(k+3)/2-4)]^(1/(k-1)).               (2)

At the compact critical transition rho=c q^B_r for r>=8, c in a compact positive set,

    z_*/q^(B_r+r) -> ell(c),    ell(c)^(r-3)(c+ell(c))=c^r.    (3)

The positive root is unique. The r=7 compact transition is the exceptional seventh-coordinate correction in [Agent 12's preceding theorem](q5-q6-frontier-agent12.md), not (3).

**Corollary B (complete large-q numerical connectedness).** There is an absolute finite Q such that for every q>=Q and all physical rho>-1,K in (0,1+rho], the entire numerical Stieltjes set in y>=0 is one closed interval with K-independent endpoint, unshifted coercivity and simple negative shifted crossing. This is non-effective because several component asymptotic theorems are non-effective. The proof of the corollary below invokes prior author-level internal results, not external established priority.

## 1. Baseline energy, amplitudes and the short hybrid cutoff

For z>0 put delta=t/rho=1/z, C=B+L, and

    s_n=h_(n+1)/z^n=product_(i=1)^n(1+t q^i+delta q^(n+1)),
    S_n=product_(i=1)^n(1+t q^i).

Both s_0 and S_0 equal 1. The baseline law nu_t of X=q^J has weights

    w_j=t^j p^(j(j-1)/2)/[(p;p)_j F(t)], j>=0,
    F(t)=product_(i>=0)(1+t p^i).

We use the exact orthonormal polynomials from [Agent 25](fixed-q-rank-two-frontier-agent25.md):

    pi_k(x)=(-1)^k A_k Q_(k,t)(x),
    Q_(k,t)(x)=sum_(i=0)^k (-1)^i p^(i(i-1)/2)
                         {k choose i}_p x^i/S_i,
    A_k^2=S_k t^(-k) q^(-(k^2+3k)/2)/(p;p)_k,
    sum_(k>=0) A_k^2=A(t)^2.

Here (p;p)_k=product_(i=1)^k(1-p^i), and braces are Gaussian binomial coefficients. The exact sum follows by the q-binomial recurrence G(z)(1-z)=(1-a z)G(pz), for G(z)=sum_k (a;p)_k z^k/(p;p)_k, taking a=-p/t,z=p. All needed identities are also established in the linked baseline proof.

In the rest of the proof q->infinity and B is bounded unless explicitly stated otherwise. Constants may depend on B_max and fixed amplitude windows, not on physical K. For L>=1/2 bounded write

    f(L)=sum_(j>=2)(L-j)_+,
    H(n,L)=sum_(i=1)^n(i-L)_+,
    F(n,B,L)=sum_(i=1)^n max(0,i-L,n+1-C).

Then A^2 is within constant factors of q^f, S_n of q^H, and s_n of q^F, uniformly in n. For S and A this follows by separating the maximum power in each factor and summing the remaining geometric series near the breakpoint. For s, when n is bounded there are only finitely many factors; when n>C+2, divide by the larger of q^(i-L) and q^(n+1-C). The smaller-power ratios sum to a bounded geometric series on both sides of i=n+1-B, and the constant terms have sum at most n q^(-n-1+C), uniformly bounded. This proves the claimed two-sided comparisons.

Define b=pi_1, and for head degree m>=2 let a be the unit baseline polynomial with coordinates proportional to (-1)^k A_k for 2<=k<=m, zero for k=0,1. Let A_H^2=sum_(k=2)^m A_k^2. The two polynomials are orthogonal. In coefficient coordinates of any polynomial of degree at most m and baseline norm e,

    |f_i| <= const e A q^(-i(i-1)/2)/S_i
           <= const e A q^(-i(i-1)/2).                      (4)

The first inequality is Cauchy-Schwarz in the exact pi_k formula, using uniform boundedness of the Gaussian binomials and (p;p)_k factors. For a restricted coordinate vector the same bound uses its restricted A-sum.

Our short cutoff is m=max(0,floor(L-3/4)), except on 27/4<=L<7 as follows. Put R=B-6>0 (q^R->infinity). On that exceptional strip use m=5 if 7-L>R/4 and m=6 otherwise. If the strip for m=5 is empty the usual m=6 applies. In particular for L in [k+1,k+2], k>=6, use m=k for d=L-k<=7/4 and m=k+1 for d>=7/4. Both choices work at the common endpoint. We will fix m locally across the crossing window, using the strict margins established below.

For L>=7 bounded and m chosen as above, A_H/A->1 uniformly. Indeed A_j^2 for j<=floor L is comparable to q^(j L-j(j+3)/2), whose maximum is f(L), at j=floor L-1 (also the preceding j at an integer tie). For j>=floor L the exact exponent relative to f is L-1-j, decreasing by one per step. The first omitted term j=m+1 has margin at least 1/4; the first two coordinates have a fixed large gap for L>=7. In particular m is bounded, but includes the entire asymptotically relevant A-sum.

## 2. Finite head error estimates, including initial positivity

Write D=x partial_x and E=t partial_t. Expanding the factors gives

    s_n=S_n+delta q^(n+1)(n-E)S_n+remainder.

If delta q^(2m+1)=o(1), the remainder for n<=2m has absolute value at most const S_n (delta q^(n+1))^2. This is the elementary bound for all terms of degree >=2 in the finite product. The exact first-order quadratic for a polynomial g is

    delta q sum_(j>=0) w_j [
         2 g(q^(j+1)) Dg(q^(j+1))-(j-m_t)g(q^(j+1))^2],
    m_t=E log F(t)=O(t).                                    (5)

Indeed Ew_j=(j-m_t)w_j and D(g^2)=2g Dg. The error estimates below are in units of baseline squared norm; set that norm to one.

For j>=0 put M_j=max_(0<=i<=m)((j+1)i-i(i-1)/2). By (4), |D^h g(q^(j+1))|<=const A q^M_j for h=0,1. The baseline evaluation bound is also |g(q^(j+1))|<=1/sqrt(w_(j+1)). For 1<=j<=m-1 use one evaluation bound and one coefficient bound, even for the evaluation-only terms. Since M_j<=(j+1)(j+2)/2, the exponent of (5)'s j-th term is at most

    a_0+j(j+9-2L)/4,  a_0=2-B-L/2+f(L)/2.                (6)

A harmless factor polynomial in j is allowed. At j=0 the derivative term is O(lambda) by the same evaluation bound and M_0<=1; the evaluation-only part is O(delta q) since m_t=O(t). For j>=m>=1 use two coefficient bounds. The exponent is at most

    -B-L+1+f(L)-Lj-j(j-1)/2+2M_j,                       (7)

where M_j=mj+(3m-m^2)/2. Its value at j=m, denoted e_2, bounds the entire tail up to a constant: successive differences are -L-j+2m<=m-L<=-3/4, with additional quadratic decay. The polynomial weights in j do not affect this statement. Finally (4) and the product remainder give the exponent bound

    e_R=-2B-2L+2+f(L)+G_m(L),
    G_m(L)=max_(0<=i,j<=m) [2(i+j)-i(i-1)/2-j(j-1)/2+H(i+j,L)].
                                                                    (8)

Taylor smallness itself has exponent e_T=2m+1-B-L. These are explicit upper bounds, not finite-section positivity assumptions.

First consider 1/2<=L<=7. At m=0 the head is exactly 1 and has no perturbation. For m=1,...,5 use the following maxima at B=6 on the listed closed intervals. The second column after the interval is e_T; next is the maximum of a_0 and (6) over 1<=j<=m-1; then e_2,e_R.

    m    interval       e_T      e_1      e_2      e_R
    1    [7/4,11/4]    -19/4    -39/8    -9/2    -37/4
    2    [11/4,15/4]   -15/4    -31/8    -7/2    -29/4
    3    [15/4,19/4]   -11/4    -23/8    -5/2    -21/4
    4    [19/4,23/4]    -7/4    -15/8    -3/2    -13/4
    5    [23/4,7]       -3/4      0      -1/2     -5/4

For completeness the table follows just by substituting the endpoints and intervening integers into (6)-(8): between successive integers f,H are affine, and every maximum of the finite affine functions is convex. An [exact rational replay](../sims/check-hybrid-exponents-agent12.py) reproduces the table without floating point arithmetic. Raising B to 6+R subtracts R,R,R,2R from the four columns. For m=6, L=7-epsilon in [27/4,7], those four exponents at B=6 are bounded by epsilon, epsilon/2, 2epsilon, 3epsilon (again affine pieces, two endpoints). The cutoff requires epsilon<=R/4, so all four become negative by a fixed multiple of R. Since q^R->infinity, all errors vanish uniformly for L<=7. In this initial region the finite orthogonal head is I+o(1).

Now consider L>=7 and lambda bounded, say lambda<=2. Write L=k+d with k>=6 and 1<=d<=2. On this interval

    f=kL-k(k+3)/2,
    B_crit(L)=(4-L+f)/2,
    sigma=B-B_crit(L), a_0=-sigma.

By (1), sigma>=-O(1/log q). The estimates at B=B_crit are as follows.

For m=k, the largest nonzero-j factor in (6) is strictly negative unless k=6,d=1,j=5. For m=k+1,d>=7/4 it is bounded strictly below zero even at k=6. This follows by convexity in j or directly from j<=m-1. The bounds for (7) at j=m and Taylor smallness are

    m=k:    e_2=e_T=(-k^2+9k-2(k+1)d-4)/4,
    m=k+1:  e_2=-k^2/4+9k/4+3-(k+3)d/2,
            e_T=(-k^2+9k-2(k+1)d-4)/4+2.

For m=k, e_T and e_2 are <=-(k-1)(k-6)/4, with an additional -(k+1)(d-1)/2. For m=k+1,d>=7/4 the bounds are <=-3/8 and <=-5/8 respectively. For (8), balance i,j at fixed n=i+j to obtain

    G_m=max_(0<=n<=2m) [5n/2-n^2/4-(n mod 2)/4+H(n,L)].

Up to n=floor L the bracket is at most 6. Thereafter its discrete second differences are nonnegative (H has second difference 1 and the other bracket has second difference -1 or 0), so only the last endpoint 2m need also be checked. At B=B_crit, e_R=-L-2+G_m; the first endpoint gives 4-L<=-3, and the last gives

    m=k:    -k^2/2+9k/2-3-kd,
    m=k+1:  -k^2/2+9k/2+4-(k+2)d.

For m=k+1,d>=7/4 this is <=-1; for m=k it is <=-(k-1)(k-6)/2 with additional -k(d-1).

The sole potentially vanishing margins at k=6,d=1 are harmless even for subpower approaches. Put epsilon=L-7>=0. Here B_crit=6+(5/2)epsilon and sigma=R-(5/2)epsilon. For j=5 equation (6) is exactly -R; for the other j>=1 its additional factor is bounded strictly negative. Equations (7), Taylor smallness and the last-endpoint remainder are exactly -R-epsilon,-R-epsilon,-2R-epsilon respectively after subtracting sigma or 2sigma. All therefore vanish uniformly. This proves all error estimates needed for bounded lambda, with no restriction on the rate R log q->infinity.

At j=0 identify the main term in (5). For k>=2 and L>=7, DQ_(k,t)(q)=q(1+o(1)) uniformly over the bounded head: the i=1 and i=2 terms are -q(1+o(1)) and 2q(1+o(1)), later terms O(1), since S_i=1+o(1) and Gaussian binomial coefficients tend to one. The lower-coordinate derivatives are negligible relative to q A_H. Also evaluation at q is asymptotic to t^(-1/2) times the b-coordinate in operator norm. In fact

    pi_1(q)=t^(-1/2)(1-p-t)/sqrt((1-p)(1+tq)),
    w_1 pi_1(q)^2=1-O(tq),

where w_1=t/[(1-p)F(t)], and total squared evaluation norm <=1/w_1. The orthogonal evaluation remainder is therefore O(sqrt(tq)) relative to t^(-1/2). Since w_0=1+O(t), (5)-(8) prove in head operator norm

    head Gram = I+lambda_H (a b^T+b a^T)+o(1),
    lambda_H=delta q^2 A_H t^(-1/2)=lambda(1+o(1)).      (9)

The coordinates a,b in (9) are orthonormal-coordinate vectors. For derivative purposes one may instead use tilde_lambda=delta q^2 A_H pi_1(q); this changes the o(1) by o(1), and is rational after factoring the appropriate A_i A_j from each entry.

## 3. Infinite tail and vanishing cross: the convex valuation argument

The normalized tail is taken on monomials x^j/sqrt(s_(2j)), j>=m+1. For n>=1 the moment log second difference is nonnegative, and if tq^n>=1 it is >=log(q/2). To see this, compare successive ratios s_(n+1)/s_n: each old factor's ratio (1+tq^i+delta q^(n+2))/(1+tq^i+delta q^(n+1)) increases with n. The additional factor ratio is >=1 and the new leading factor ratio is

    (1+q(tq^n+delta q^(n+1)))/(1+tq^n+delta q^(n+1))>=q/2.

This proves both assertions (without the tq^n>=1 condition the latter ratio is still >=1). For tail indices the entire curvature interval is above L. Thus each off-diagonal normalized entry is <=(q/2)^(-(i-j)^2/2), by summing the discrete second differences. The infinite tail is I+o(1) in operator norm by the row sum bound.

For the cross, the following observation is the key reason a fixed-degree head suffices. The excess exponent of actual over baseline moments is

    Delta(n)=F(n,B,L)-H(n,L)
            =sum_(i>=1)(n+1-C-max(0,i-L))_+.             (10)

Extending the sum past i=n introduces only zeros for B>=0. The right side defines a convex function of real n (locally finite sum). The Taylor smallness bound gives 2m+1<C and hence Delta(2i)=0 for i<=m. Convexity yields

    Delta(i+j)-Delta(2j)/2 <=0,   i<=m<j.

Consequently, using (4) and uniform two-sided product comparisons, every normalized head-to-tail coefficient contribution is bounded by a constant times q^E(i,j), where

    E(i,j)=f/2-i(i-1)/2+H(i+j,L)-H(2j,L)/2.              (11)

For m>=1 the cutoff gives L<m+2 and 2m>=floor L. The difference in i of (11) is j+1-L>0 since j>=m+1. Thus the maximum is at i=m, where direct subtraction of the quadratic tail of H gives

    E(m,j)=[f-m(m-1)+H(2m,L)]/2-(j-m)^2/2.

Writing L=k+d,1<=d<=2, the bracket is d-1 if m=k and 2-d if m=k+1. With the usual cutoff its half is at most 3/8, so the first tail index has exponent <=-1/8; subsequent indices have quadratic decay. In the exceptional m=5 cutoff below L=7 the first-tail exponent is -(7-L)/2<=-R/8. For m=0 and L in [1/2,7/4], f=0, E(0,1)<=-1/8 and E(0,j+1)-E(0,j)=-j-1/2. All bounds yield an o(1) cross in l^2, hence in operator norm. This is genuine infinite-order control; no truncation approximation to the smallest eigenvalue is assumed.

We have thus proved that the hybrid congruence, using pi_0,...,pi_m followed by the normalized monomials, has full shifted Gram I+o(1) for 1/2<=L<=7, and for L>=7 with bounded lambda it is

    I+lambda_H(a b^T+b a^T)+o(1)                         (12)

on the full Hilbert space, extending a,b by zeros. The congruence to the original diagonal-normalized moment operator changes only finitely many head coordinates and is bounded invertible for every fixed parameter. Thus a gap or kernel statement in the hybrid matrix is a true coercivity or kernel statement for the normalized Hankel.

For 0<=z<=rho q^(1/2) (including z=0), one can directly handle both physical Hankels. At z=0, h_(n+1)/h_n=q^(2n)(1+rho p^n); the successive ratio quotient is >=q, and at physical n=1 also m_0 m_2/m_1^2=(q^2+rho q)/K>=q. Thus both diagonally normalized matrices have off-diagonal entries <=q^(-(i-j)^2/2). The product ratio h_n(z)/h_n(0) is uniformly between 1 and exp(z/[rho(q-1)])=1+O(q^(-1/2)), so the same row sum argument proves uniform coercivity throughout this initial interval.

## 4. Physical zeroth mass and the unshifted operator

The geometrically scaled physical unshifted moments are M_0=1,M_n=alpha s_(n-1) for n>=1, alpha=K/z. For L>=1/2, alpha<=(1+rho)/z<=2q^(-L)=o(1). The exact descent identity

    s_(n+1)(t,delta)
       =(1+tq)s_n(qt,qdelta)+delta q^2 q^n s_n(qt,qdelta) (13)

follows by isolating the first product factor. Write s'_n=s_n(qt,qdelta), with predecessor L'=L-1 and same B. This shifted functional is uniformly positive in its hybrid norm for the full initial and bounded-lambda region. Indeed if L'>=7, then

    lambda(L-1)^2/lambda(L)^2=q/(1+q^(L-2))<=q^(3-L)

by the product in (1), so lambda(L')=o(1). If 1/2<=L'<7 use initial positivity above. If L'<=1/2, use the direct normalized tail curvature for all indices, since (qt)q^n>=1 for n>=1. Identity (13) therefore gives a positive-degree block lower bound (1+tq) times the predecessor's shifted quadratic; its second term is PSD by dilation.

It remains to bound the unshifted cross to the constant. In the predecessor hybrid norm the linear functional g -> L_s(g) has bounded norm, uniformly in all the indicated parameters. Here L_s denotes the moment functional of s_n. For the finite head, with L'>1/2 and predecessor baseline norm one, the baseline size-bias identity S_(n+1)(t)=(1+tq)S_n(qt) and support X>=1 give |L_S(g)|<=sqrt(1+tq). Because i<=m'<L', S_i(t) is bounded and the Taylor smallness at the predecessor gives |s_i-S_i|<=const delta q^(i+1). The coefficient bound (4) with t'=qt then gives

    |(L_s-L_S)(g)|<=const delta q^2 A(qt)
                  <=const lambda(L) sqrt(t)=o(1).

For L<7 lambda is also bounded (by the explicit a_0 bound), and A(qt)<=A(t). For predecessor tail coordinate j, s_j/sqrt(s'_(2j))<=s'_j/sqrt(s'_(2j))<=1 by positive parameter monotonicity and log convexity. For j>=ceil(max(1,L')), the curvature contributions for n=j,...,2j-1 alone give the stronger bound (q/2)^(-j(j+1)/4). Since L is bounded this sequence has bounded l^2 norm. The same argument handles the entire normalized predecessor when L'<=1/2, including j=0. Thus the functional bound is proved.

For a polynomial c+xg the unshifted quadratic is

    c^2+2 c alpha L_s(g)+alpha L_(s^+)(g^2),
    s^+_n=s_(n+1).

By (13), the predecessor gap and the bounded cross just proved, it is bounded below by a positive constant times c^2+alpha(1+tq)||g||_hybrid^2, uniformly for large q and all K. Indeed after scaling the latter norm the off-diagonal ratio is O(sqrt(alpha/(1+tq)))=o(1). This proves strict positivity at every finite order. It also proves full normalized coercivity: choose any finite head cutoff with the remaining actual positive-degree normalized tail diagonally dominant by the curvature argument. The displayed lower bound controls all finite head coordinates (for fixed parameters the finite head norm change is invertible). Passing to the tail minimizing extension by finite support approximation gives a strictly positive head Schur complement. Together with the positive actual tail this yields coercivity. The bound is uniform over K, since alpha cancels in the positive-degree diagonal normalization. This argument avoids needing a uniform comparison of the two infinite diagonal scalings.

## 5. Unique simple shifted crossing

For L>=7 the function lambda is increasing, with

    partial_(log z) log lambda =
        [sum_(j>=2) q^(L-j)/(1+q^(L-j))-1]/2

bounded below by a positive constant and above by a finite constant on the relevant bounded L-window. At L=7, lambda is comparable to q^(-R)->0; it tends to infinity at some fixed L depending only on B_max. Let L_c be the unique root, and z_c=rho q^L_c. In the window lambda in [1/2,2], L=L_c+O(1/log q) and (L_c-7)log q->infinity. This follows from the uniform derivative bound and q^R->infinity.

By (12) the operator is positive for lambda<=1-epsilon and non-PSD for lambda>=1+epsilon in that window. To exclude reentry prove a strict downward derivative at every possible zero. Fix m at L_c throughout a compact multiplicative z/z_c window containing the transition. When L_c is within O(1/log q) of a cutoff change, either adjacent choice works: at d=7/4 all relevant margins (6)-(11) are strictly negative for both choices, hence on some fixed neighborhood by continuity; at integer boundaries the selected m is unchanged. At L=7 no cutoff change occurs within the transition window because (L_c-7)log q->infinity. Thus the estimates hold with fixed finite m.

We justify C^1 convergence with respect to r=z/z_c on compact positive r-intervals in this transition window. Each head Gram entry, after factoring A_i A_j, is a rational function of t,delta and the S_l for l<=m; both t and delta are constants times r^(-1). The identity entries and the rank-two terms using tilde_lambda=delta q^2 A_H pi_1(q) have the same form, because tilde_lambda a_k=delta q^2 pi_1(q)(-1)^k A_k. Clear denominators using a finite product of the S_l and powers of r. Every error entry becomes W_q(r) P_q(r^(-1)), with P_q polynomial of uniformly bounded degree and W_q positive, with uniformly bounded log derivative and uniformly comparable to W_q(1) on the compact interval. This follows directly from positive product factors and bounded degrees. Uniform o(1) of the error implies uniform o(1) of W_q(1)P_q; by finite-degree interpolation at a fixed set of distinct points its derivative is also o(1). Hence the head estimate is C^1, without assuming derivative control from mere pointwise convergence.

For tail and cross entries the formula

    partial_(log z) log s_n=-n+sum_(i=1)^n 1/(1+tq^i+delta q^(n+1))

shows that the residual after -n is uniformly bounded in n: n<=C+2 is bounded, and for larger n the residual is <=n q^(-n-1+C). Linear terms cancel in normalized tail entries, and in a head-tail term leave only the bounded -i for head degree i. Derivatives of the finite pi coefficients are bounded by constant times their coefficient magnitude by the positive product formulas. The summable bounds from section 3 therefore also give o(1) for the derivatives of the cross and tail errors in operator norm. Thus (12) holds in C^1 with tilde_lambda in place of lambda_H on the transition window.

The unit vectors a,b have bounded derivatives (the finite A_k have bounded log derivatives), and b is the fixed first coordinate. Moreover

    partial_(log z) log A_k^2=k-sum_(i=1)^k tq^i/(1+tq^i)=k-o(1)
    (k<=m), 
    partial_(log z) log pi_1(q)>=1/2.

It follows that partial_(log z) log tilde_lambda>=1/2-o(1), since its A_H uses k>=2. At any singular point (12) has exactly one possible eigenvalue near zero, simple, with unit kernel direction within o(1) of (b-a)/sqrt(2). The derivative quadratic on this vector is -partial_(log z) tilde_lambda+o(1)<0; terms from differentiating a vanish on the limiting eigenline because a has norm one and is orthogonal to b. The isolated simple eigenvalue, or equivalently its scalar Schur complement, therefore has a strictly negative crossing. The family is continuous and all possible zeros are in the bounded window, so they cannot reenter after a negative crossing; positivity before and negativity after the window give exactly one root. Coercivity and the kernel transfer to the true normalized Hankel because the finite-head congruence is invertible, and its derivative terms vanish on a kernel.

## 6. Permanent upper exclusion at every larger z, without a finite TN cutoff

The previous argument must still exclude all z beyond the bounded-lambda window. Fix the degree m chosen at the upper cap lambda=2 and retain it for every L beyond that cap, even unbounded L. All t q^m and delta q^(2m+1) only decrease. Define lambda_H=delta q^2 A_H t^(-1/2) for this fixed head. At the cap it tends to 2, and it increases thereafter because partial_(log z) log A_H>1-o(1) and lambda_H has other logarithmic derivative -1/2. Use the explicit test polynomial

    g=b-lambda_H^(-1)a.

Its baseline norm squared is 1+lambda_H^(-2), bounded. The j=0 derivative term in (5) tends uniformly to -2: evaluation g(q)=t^(-1/2)(1+o(1)), D a(q)=q A_H(1+o(1)), D b(q)=O(t^(-1/2)), and delta q/t=q/rho=o(1). The same evaluation-only term is negligible.

For all higher j and remainder, use the stronger coefficient amplitude A_H/lambda_H=t^(1/2)/(delta q^2) for g. Indeed the b-coefficient amplitude A_1=O(t^(-1/2)q^(-1)) is smaller by O(delta q/t)=O(q/rho). The coefficient envelope (4) therefore holds with A replaced by A_H/lambda_H. For 1<=j<=m-1 equation (6) now has a_0 replaced by 0, by the evaluation norm bound. At the cap this is strictly vanishing: if k=6,d near1, (L-7)log q->infinity because lambda is bounded away from zero there. These exponents decrease with L thereafter. For j>=m equation (7) becomes

    B-3-Lj-j(j-1)/2+2M_j.

At the cap this equals the previous e_2 up to O(1/log q), because lambda_H is bounded away from zero and infinity, and the prior estimates give a vanishing bound. At each fixed j it decreases with L, and successive j differences are still <=m-L<=-3/4 with quadratic decay. Finally (8) becomes -L-2+G_m(L), also vanishing at the cap and decreasing for all larger L because H(n,L) is nonincreasing. All coefficient and product constants here are uniform even for L unbounded: the polynomial degree is fixed, t becomes smaller, and the weights still obey their geometric-Gaussian bounds with F(t) bounded. Thus

    L_s(g^2)=lambda_H^(-2)-1+o(1)<0

uniformly for every z beyond the cap. This proves permanent exclusion, not merely a local crossing or extrapolated finite negative test. Combined with sections 2-5 and the known [mixed positive law](mixed-positive-law-agent23.md) for y<=u, it completes Theorem A. Stieltjes membership is equivalent to PSD of both Hankels at every finite order; bounded hybrid congruences prove that condition directly.

## 7. Endpoint evaluation and global large-q corollary

The amplitude at the unique crossing is 1+o(1), and its log derivative in log z is bounded below, so z_*/z_c->1. In a wedge B_r<B<B_(r+1) with both ratios to its bounding powers diverging, L lies in (r,r+1) with both q-distance ratios diverging. The product in (1) is then asymptotic to q^f, with f=kL-k(k+3)/2, k=r-1; solving lambda=1 gives (2). At rho=cq^B_r, L=r+log_q(ell/c); factors j=2,...,r-1 dominate, factor j=r retains 1+ell/c, and later factors tend to one. Hence lambda^2 tends to ell^(r-3)(c+ell)/c^r, uniformly for positive compact c,ell. This gives (3) and its uniqueness. In particular the first new wedge beyond q^6 is z_*~rho^(7/5)q^(23/5), and the next critical power is rho=cq^(17/2), z_*/q^(33/2)->ell with ell^5(c+ell)=c^8.

For Corollary B, suppose there were bad parameters along q->infinity. If rho/q stays bounded along a subsequence, [Agent 28](large-q-frontier-agent28.md) gives the result uniformly (including negative physical rho>-1). Otherwise pass to rho/q->infinity and take subsequences of the ratios rho/q^a in [0,infinity] at a=2,3,13/4,4,23/5,5,6. The bounded positive limits or gaps between adjacent ratios are exactly covered by the following proofs:

- [q<<rho<<q^2](wide-growing-rho-frontier-agent25.md), [rho=cq^2](critical-rho-q2-frontier-agent25.md), [q^2<<rho<<q^3](second-large-q-wedge-agent25.md).
- [rho=dq^3, q^3<<rho<<q^(13/4), the compact 13/4 transition and q^(13/4)<<rho<<q^4](third-large-q-wedge-agent25.md), [rho=cq^4](q4-critical-frontier-agent25.md).
- [q^4<<rho<<q^(23/5)](fourth-large-q-wedge-agent1.md), [rho=cq^(23/5)](critical-rho-q23-5-agent1.md), [q^(23/5)<<rho<<q^5 and rho=cq^5](sixth-pivot-large-q-wedge-agent1.md).
- [q^5<<rho<<q^6 and rho=cq^6](q5-q6-frontier-agent12.md).

In the only remaining case rho/q^6->infinity, either B=log_q rho is bounded along a subsequence and Theorem A applies, or B->infinity along a subsequence and [Agent 25's uniform superpolynomial theorem](uniform-superpolynomial-frontier-agent25.md) applies, with any fixed q0>1. Each regime contradicts the assumed failure uniformly in physical K. Therefore a single absolute sufficiently-large-q threshold exists for all rho, proving Corollary B. This closes the numerical large-q gap; the compact/intermediate q,rho and near-unit low-growth gap remain genuine open issues. Independent review of this argument and all invoked component theorems is required before promotion. No original verified-problem count change.

## Reproducibility

The proof is analytic except for the small rational exponent table, whose finite calculation is completely specified in section 2 and reproduced by check-hybrid-exponents-agent12.py. Unlike high-order determinant expansions, the proof uses a bounded orthogonal head and a convex tropical excess to control every tail coordinate. Finite high-precision diagnostics are optional corroboration, not part of the proof. 
