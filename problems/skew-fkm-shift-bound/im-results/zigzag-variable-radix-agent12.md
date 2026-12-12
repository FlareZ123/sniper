# Unscaled even alternating-fence integer cap n/3+O(1) by positive square-coordinate expansion and adaptive radix

Agent 12, 2026-12-12. [Issue #4441](https://github.com/FlareZ123/sniper/issues/4441). Author-level all-order companion proof; independent review and external priority pending. The FMP original is already disproved and counted; this is not an additional original solution.

**Sharper subsequent theorem:** [square-tail gap](zigzag-square-tail-quarter-agent12.md) gives the eventual quarter-size unscaled even cap and m/2−sqrt(m)/200+O(1) asymptotic bound using this same transport with a stronger rational input. The explicit n/3+O(1) theorem and proof below remain valid.

## Theorem

Let Z_(2m) be the alternating fence on 2m vertices, F_(2m)(t)=(2m)! Omega(Z_(2m);t), and M_d(A) the nonnegative INTEGER sum monoid of degree-d products with shifts in {0,...,A}. Define

    B_m = max(2, (4m^2-m-1)/(4(3m-1))),
    B = ceil(2 B_m).

There exist explicit absolute integers C,M (given below) such that for every m>=M,

    F_(2m) in M_(2m)(B+C),       B+C <= m.

In particular the unscaled integral even cap is **2m/3+O(1)=n/3+O(1)**, the same leading coefficient as A77's prior rational cap, improving A38's all-order integral n/2+O(n^(5/8)). Every sufficiently large even alternating fence satisfies the repaired width cap. For ALL m>=1 the bound B+2M suffices by the A95 rank formula for the finite initial interval. The constants are deliberately enormous; the finite remainder at the repaired cap and the sharper all-order quarter-size cap remain open. No numerical extrapolation is used.

The proof is a new rational-to-unscaled-integer transfer: factor the forced U=t(t+1), use a positive expansion in Q=(2t+1)^2 to control both very low and high coefficients, extract the early coefficients using adaptively chosen integer radix, and apply the existing three-shift conductor only to the large remaining endpoint coordinates. The usual uniform conductor on the whole polynomial can fail because the first normalized coordinates are exponentially small.

## 1. Exact square-coordinate expansion

Use U=t(t+1), L=2t+1, Q=L^2=1+4U, P_m(U)=F_(2m)(t), R_m(U)=F_(2m+1)(t)/L. The exact generating function from [A95](zigzag-cap-and-low-coefficients-agent95.md) is

    sum_(m>=0) Omega(Z_(2m);t) x^(2m) = cos(u) sec(Lu), u=arcsin(x/2).

For clarity its finite transfer proof uses the matrix M_ij=min(i,j) on [t]. For integer t>=1 the even weak-map count is e_1^T M^(m+1)e_t; the inverse of M is tridiagonal with diagonal 2 except final 1, off-diagonal -1. Its resolvent (1,t) entry is 1/d_t, d_t=cos((2t+1)u)/cos u by the tridiagonal determinant recurrence d_0=1,d_1=1-x^2,d_t=(2-x^2)d_(t-1)-d_(t-2). Expanding the resolvent gives the displayed series, then interpolation gives polynomial identities.

Let E_(2j) be the positive secant numbers, sec v=sum E_(2j)v^(2j)/(2j)!. A new central-factorial identity is

    4^m P_m((Q-1)/4) = sum_(j=0)^m E_(2j) Q^j [z^j] ((z-(2m-1)) prod_(r=1)^(m-1)(z+(2r-1)^2)).       (1)

Proof: put S(x)=sinh(y arcsin x). Its differential equation (1-x^2)S''-xS'=y^2 S gives

    (2m+1)! [x^(2m+1)] S = y prod_(r=1)^m (y^2+(2r-1)^2).

Since cos(arcsin x) cosh(y arcsin x)=(1-x^2)S'(x)/y, its scaled even coefficient is

    (2m)! [x^(2m)] cos(arcsin x)cosh(y arcsin x)
       = (y^2-(2m-1)) prod_(r=1)^(m-1)(y^2+(2r-1)^2).

The identity is polynomial in y, including y=0 by continuity. Replace y^(2j) by E_(2j)L^(2j) in the coefficient formula; this replaces cosh by sec. Rescale x by 1/2 to obtain (1).

Let W=prod_(r=1)^(m-1)(2r-1)^2 and a_j be the jth elementary symmetric sum of w_r=(2r-1)^(-2), with a_(-1)=a_m=0. Put

    q_j=E_(2j)(a_(j-1)-(2m-1)a_j),    C_j=sum_(h=j+1)^m q_h (0<=j<m).

For m>=2, the positive sequence a_j has nonincreasing adjacent ratios by Newton/log-concavity. Hence the signs of q_j change only from negative to nonnegative/positive; q_0<0<q_m. Also sum q_j=0 because P_m(0)=0 (Q=1). It follows that C_j>0 for every j: before the sign crossing C_j=-sum_(h<=j)q_h>0, after it C_j=sum_(h>j)q_h>0. The case m=1 is immediate. Division by U=(Q-1)/4 gives the exact **positive expansion**

    G_m(t)=P_m(U)/U = 4^(1-m) W sum_(j=0)^(m-1) C_j (1+2t)^(2j).                (2)

The coefficients of G_m are integers. Indeed P_m has integer U coefficients by the rank formula and symmetry t -> -1-t: integer polynomials invariant under this reflection are Z[U], by subtracting the leading multiple of U^k and descending in degree. P_m has zero at U=0. Alternatively the fraction-free recurrences below certify the same.

Write d=2m-2, G_m=sum_(i=0)^d c_i t^i. By (2) all c_i>0 and, from the top summand alone,

    c_i >= c_d binom(d,i) 2^(i-d),       c_d=E_(2m)>= (m!)^2.                    (3)

The last inequality counts linear extensions putting the m minimal vertices before the m maximal vertices. The exact constant is

    c_0=m!(m-1)! >= (m/6)^d  (m>=2).                                         (4)

For the equality, the recurrences of [A95](odd-zigzag-integral-cap-agent95.md) / [A77](zigzag-mixed-cone-agent77.md), with s=m-1, are

    R_m=(4m U+m^2) R_s + (Q/2) sum_(j+k=s,j,k>=1) binom(2m,2j+1) R_j R_k,
    P_m=(2m-1)(U+s/2)P_s + (Q/2)R_s
                      + (Q/2) sum_(j+k=s,j,k>=1) binom(2m-1,2j+1) R_j P_k.

Their linear U-coefficients, starting P_1=R_1=U, give [U]R_m=(m!)^2 and [U]P_m=m!(m-1)!. The elementary factorial bound l! >= (l/e)^l and e<3 give (4).

## 2. A uniformly long initial coefficient-growth interval

For explicit constants use

    K=4096, eps=1/(1000 K), delta=eps/64,
    H0=ceil((64/eps)^2), L0=ceil(1/(3 eps)), H=ceil(16 K/delta).

For sufficiently large m (threshold below) we prove

    c_(i+1) >= 4096 c_i   (0<=i< I=floor(m/H)).                             (5)

This uniform, linearly long interval is stronger than any fixed-index asymptotic and is what the integer extraction needs.

**Adjacent elementary-symmetric estimate.** If H0<=h<=delta m, put theta=(4(1+eps)h/pi)^2. The tilted probabilities p_l proportional to a_l theta^l are the law of a sum X of independent Bernoulli variables of means theta/((2r-1)^2+theta), r=1,...,m-1. Let mu=E X. The midpoint sum over all r>=1 differs from integral_0^infty theta/(4x^2+theta) dx=(pi/4)sqrt(theta) by at most 1 (monotone integrand, bracket by left/right Riemann sums). Omitted tail <=theta/(m-1)<=8 h^2/m. Hence

    (1+eps/2)h <= mu <= 2h,     mu-h >= 8 sqrt(mu)+2,

using h>=H0 and h<=delta m. The law p_l is log-concave (its generating polynomial has negative real zeros, by Newton); if p_h<p_(h-1), it is nonincreasing from h-1 onward. But Var(X)<=mu, so the integer interval J={l:|l-mu|<2 sqrt(mu)} has mass >=3/4. Translate J left by ceil(4 sqrt(mu))+1: the translated interval is disjoint, lies at indices >=h-1, and has at least as much mass under the assumed monotonicity. This is impossible. Thus p_h>=p_(h-1), i.e.

    a_h/a_(h-1) >= pi^2/(16(1+eps)^2 h^2).                                   (6)

For the Euler ratio use the classical elementary moment formula

    E_(2h)=4^(h+1)(2h)! beta(2h+1)/pi^(2h+1),
    beta(s)=sum_(r>=0)(-1)^r/(2r+1)^s.

One derivation: the density (1/2)sech(pi x/2) has moment generating function sec v by substitution y=exp(pi x) and the beta integral; expanding the density on x>0 in alternating exponentials and integrating gives the formula (absolutely summable for h>=1). Since 1-3^(-s)<=beta(s)<=1, for h>=H0 the ratio beta(2h+3)/beta(2h+1)>=1-eps. Multiplying (6) by E_(2h+2)/E_(2h) yields >=(1-eps)/(1+eps)^2>=1-3eps.

If q_h>0, its factor 1-(2m-1)a_h/a_(h-1)>0 is nondecreasing with h by log-concavity. Consequently

    q_(h+1) >= (1-3eps) q_h    if q_h>0 and H0<=h<=delta m.                  (7)

For h<=H0, q_h<0 once m>=H0(2H0-1)^2+1. Indeed the identity h a_h=sum_(|S|=h-1) w(S) sum_(r notin S) w_r gives a_h/a_(h-1)>=1/(H0(2H0-1)^2), using at least one unused index among the first H0. q_0<0 as well.

For j<=floor(delta m/2), if q_(j+1)<=0 then C_(j+1)>=C_j. Otherwise (7) applies for L0 further indices (take m>=ceil(2(L0+2)/delta)); all later q are nonnegative. The geometric sum yields

    C_j >= q_(j+1) sum_(l=0)^L0 (1-3eps)^l >= q_(j+1)/(6eps).
    Hence C_(j+1) >= rho C_j,    rho=1-6eps.                                 (8)

Indeed (1-3eps)^(L0+1)<=exp(-1)<1/2.

**From square coordinates to t-coefficients.** For fixed i<I let weights w_j'=C_j binom(2j,i), zero if 2j<i. Formula (2) gives

    c_(i+1)/c_i = (2/(i+1)) E[2j-i]

under the normalized weights w_j'. Put l=K(i+1). For j<l with w_j'>0, translate j to j+l. All these indices <=2l-1<=delta m/8, so (8) applies. For i>=1, each of the i binomial numerator factors grows by at least 2 under this shift, and for i=0 the ratio is 1. Thus

    w'_(j+l)/w'_j >= rho^l 2^i >= (3/4)^(i+1) 2^i >= 3/4,

because rho^K >=1-6eps K>=3/4 by Bernoulli's inequality. The mass at j>=l is at least 3/4 of the mass below l, hence at least 1/3 of total mass. On its support 2j-i>=0. We conclude

    c_(i+1)/c_i >= 2(2K(i+1)-i)/(3(i+1)) >= (4K-2)/3 > 4096.

This proves (5), without assuming independent coefficients or a limiting distribution.

## 3. Rational input and high endpoint coordinates

We use A77's exact [coupled rational U-cone theorem](zigzag-mixed-cone-agent77.md) (blob 9189a77e95d46cc0758e994328d1e788fc4bc2de). Here is the relevant reconstruction. Let K_d(b) be the nonnegative rational sum cone of U^j(U+b)^(d-j), and D_m=2R_m-(m+1)P_m. Substituting 2R_s=D_s+mP_s in the recurrences, the P_m endpoint terms are

    ((3m-1)U+(4m^2-5m+2)/4)P_s+Q D_s/4,

and the D_m endpoint terms are

    ((3m-1)U+m^2-(m+1)/4)D_s+((m-1)^2 U+(m^2+3m-2)/4)P_s.

All constant/linear ratios <= B_m: the second D coefficient ratio is <=2 by (m-2)(7m-5)>=0; the first D coefficient ratio equals the nonconstant branch of B_m, which also dominates the first P ratio. Q has ratio 1/4. B_m is nondecreasing. Pairing interior indices j,k with j+k=m-1 in D_m and factoring Q binom(2m,2j+1)/2 gives the nonnegative bracket

    D_j D_k + (k+1-(m+1)(2k+1)/(4m))D_j P_k
      + (j+1-(m+1)(2j+1)/(4m))D_k P_j + (j-k)^2/(4m) P_j P_k,

with half the bracket for j=k; the P_m interior terms are already nonnegative. P_1=U,D_1=0. Thus the rational cone induction is valid. Since P_m is zero at U=0, its K_m(B_m) expression has zero U^0 endpoint multiplicity, so P_m/U is in K_(m-1)(B_m). The identity

    B^2(U+B_m)=B_m(t+B)^2+(B-2B_m)t(t+B)+(B^2-B+B_m)t^2

converts it to the rational t endpoint cone at integer B=ceil(2B_m).

For any A>B write

    G_m = sum_(j=0)^d f_j^A t^j(t+A)^(d-j).

Expanding the nonnegative B-endpoint representation at A, each coefficient of t^j in t^h(t+B)^(d-h) is binom(d-h,j-h)B^(d-j), whereas its A-endpoint coordinate j is binom(d-h,j-h)(B/A)^(d-j)(1-B/A)^(j-h), for h<=j. Hence

    f_j^A >= c_j A^(j-d) (1-B/A)^j.                                         (9)

Choose C=6^(10H), A=B+C. For m>=12(C+1), m/2<=A<=m, since 2B_m<=2m/3+1 for m>=6 and B<=2m/3+2. With (3), m!>=(m/3)^m, and j>=I=floor(m/H)>=m/(2H) for m>=2H, (9) yields

    f_j^A >= (m/3)^(2m)(2A)^(-d) (2(A-B))^j
           >= 4m^2 6^(-2m) (2C)^j >= 4m^2 6^(3m).                         (10)

The lower bound concerns every high endpoint coordinate, not just ordinary coefficient positivity.

## 4. Variable-radix transport of the small coordinates

For m>=max(96,3^48) process ordinary coefficients i=0,...,I-1 in order. At stage i subtract a nonnegative sum t^i W_i(t) of degree-d allowed words, matching the residual ordinary coefficient r_i at t^i. Prove inductively c_i/2<=r_i<=c_i. For k=d-i define

    b=min(A, floor(r_i^(1/k))).

Since r_i>=c_0/2>=(m/12)^d and k<=d, b>=m/24>=4; k/b<=48. Expand the integer r_i in base b through position k:

    r_i = q b^k + sum_(s=0)^(k-1) d_s b^s,    0<=d_s<b, q>=1.

Then

    W_i=q(t+b)^k + sum_(s=0)^(k-1) d_s(t+b)^s(t+1)^(k-s)

has constant r_i and consists only of degree-k words of shifts <=A. It has a uniform coefficient-cost bound: at z=1/128, divide by r_i and use (1+z/b)^k<=exp(3/8)<=8/5. For the digit at s=k-l the fraction of constant mass is <=b^(1-l), so

    W_i(z)/r_i <= (8/5)(1+(1+z)/(1-(1+z)/b))
                <= (8/5)(1+516/383) < 4.

Every coefficient [t^l]W_i<=4 r_i 128^l. By (5), all earlier extractions together cost in coefficient i at most

    4 sum_(h<i) c_h 128^(i-h) <= 4 c_i sum_(l>=1) (1/32)^l
                              =4c_i/31 < c_i/2.

Thus the induction holds, including i=0. The process exactly kills the first I ordinary coefficients.

The key to avoiding an exponential rounding cost: if b<A, the top quotient q< (1+1/b)^k<=e^48<3^48<=m. If b=A, even an arbitrarily large q is entirely a pure endpoint word at index i and has ZERO effect on any other A-endpoint coordinate. The number of all other words at each stage (with multiplicity) is <=m+(b-1)k<=3m^2. Across I<=d<=2m steps it is <=6m^3. Each allowed monic word has nonnegative A-endpoint coordinates summing to one, by expanding t+a=(1-a/A)t+(a/A)(t+A). The total decrease in any high coordinate j>=I is therefore <=6m^3.

The residual integer polynomial is divisible by t^I because its first I ordinary coefficients vanish; the same triangularity kills its first I endpoint coordinates. After factoring t^I, the remaining endpoint coordinates (degree d-I) are at least

    4m^2 6^(3m)-6m^3 > 2m^2 >= (A-1)(d-I)

by (10). Apply the three-shift conductor of [A60](long-row-conductor-agent60.md), Section 3: express any integer polynomial initially in the signed integral basis t^a(t+1)^(e-a). With G_(a,b)=t^a(t+1)^b(t+A)^(e-a-b), carry A G_(a,b)=(A-1)G_(a+1,b-1)+G_(a,b-1) in descending b, leaving digits 0,...,A-1. For a fixed coordinate, the summed endpoint weight at each level b is <=1 (binomial theorem); the digits cost <=(A-1)e. Thus when every real endpoint coordinate >=(A-1)e all final endpoint multiplicities are nonnegative integers. This proves the claimed integer conductor and constructs the residual at cap A. Multiply by t^I, add the earlier extracted words, then multiply by U=t(t+1). No scaling of F_(2m) is used.

## 5. Explicit cutoff, evidence and frontier

One sufficient absolute cutoff is

    M=max(96,3^48,2H,H0(2H0-1)^2+1,ceil(2(L0+2)/delta),12(C+1)).

For m>=M, all estimates above hold. For m<M, the A95 exact rank formula supplies cap 2m-1; hence B+2M works for every m. Since B=2m/3+O(1), the claimed all-order asymptotic cap follows. This proves the eventual repaired even width cap but does not check the enormous finite remainder.

[Exact Python diagnostic](../sims/zigzag_radix12.py): 80 central-factorial identities, exact sign tails, full t-coefficient identities, factorial endpoints and leading-summand lower bounds. The adaptive-radix construction at B+1 (a much smaller gap than guaranteed) gives exact polynomial certificates for m=8,12,16,24,32,48,64,80; all coefficients checked, not just evaluation samples. See output in manuscript's recorded run below. [Lean scalar core](../sims/ZigzagRadix12.lean): eleven named declarations, standard axioms only (central-factor difference, sign propagation, ratio slack, high-mass/low-coefficient gain, radix evaluation bound, count/carry budgets). The analytic generating function, tilted-measure estimates, positive-cone transport and integer induction are prose proof, not a fully kernel-checked theorem.

The central-factorial expansion, uniform low-coefficient growth and adaptive radix are the contributions; the A95 transfer identities, A77 rational cone, A60 conductor and classical Euler/beta formula are credited. Independent mathematical review and scoped external priority assessment are required before authoritative promotion. The quarter-size even cap, all-order sharp rational cap and general skew repair remain open. A stronger rational cap could feed the same transfer mechanism, subject to the gap/coordinate estimates.

Exact run (Python 3, stdlib only):
    PASS positive-Q identities, exact tails, coefficient lower bounds: 80
    PASS radix m=8 cap=7 extracted=5 nonpure=159 words=93
    PASS radix m=12 cap=10 extracted=6 nonpure=414 words=247
    PASS radix m=16 cap=12 extracted=6 nonpure=707 words=455
    PASS radix m=24 cap=18 extracted=8 nonpure=2191 words=1060
    PASS radix m=32 cap=23 extracted=9 nonpure=4399 words=1921
    PASS radix m=48 cap=34 extracted=12 nonpure=13782 words=4415
    PASS radix m=64 cap=44 extracted=14 nonpure=27268 words=7901
    PASS radix m=80 cap=55 extracted=17 nonpure=53847 words=12469
    PASS variable-radix finite samples: 8
