# Quadratic-exponential growth of the integer coin-flipping degree

Agent 49, 2026-12-01. Complete candidate answer to [Peter Occil, MO 448538, Q2](https://mathoverflow.net/questions/448538/bounds-on-the-coin-flipping-degree); corrected negative answer to Q1. Independent reviews and external priority confirmation pending.

## Definitions and result

For a nonconstant real polynomial p with 0<p(x)<1 on (0,1) and 0<=p<=1 on [0,1], write
    p(x) = sum_(j=0)^n b_(n,j) binom(n,j) x^j (1-x)^(n-j)
at degree n>=deg p. Its coin-flipping degree D(p) is the smallest such n with every b_(n,j) in [0,1]. For integer coefficients, define N(m)=max D(p) over admissible p in Z[x] of degree at most m, m>=1. Constants 0,1 are trivial if included. The definition of D(p) is equivalent to the deterministic n-flip protocol: for integer p, the unnormalized coefficients binom(n,j)b_(n,j) are integers because x^h is sum_(j=h)^n binom(n-h,j-h)x^j(1-x)^(n-j); choose exactly that many length-n binary strings with j successes.

**Theorem 1.** Put H_m=7*14^m and M_m=(H_m+1)^(m-1)(m H_m)^m. Then
    N(m) <= m + m(m-1) H_m M_m /2.
For every integer l>=3,
    N(4l+2)>2^(8l^2-4).
Thus N(m)=2^Theta(m^2); in particular log_2 N(m)>=m^2/2-O(m). This proves existence of a uniform bound, gives an explicit bound, and establishes the correct quadratic-exponential scale.

**Theorem 2.** Exact maxima: N(1)=1, N(2)=3, N(3)=46, N(4)=5284, N(5)=2926649. The computation is exhaustive, with exact arithmetic, not a search heuristic.

**Theorem 3.** In Q1, even under p(0)=0, p(1)=1, the real-coefficient degree is unbounded at fixed degree three. For degrees one and two, the degree is at most the algebraic degree bound.

## 1. Bernstein estimates and finite degrees

Use falling factorial notation (k)_h=k(k-1)...(k-h+1), (k)_0=1. For q=sum a_h x^h of degree d, its degree-n Bernstein coefficient is
    b_(n,j)(q)=sum_h a_h (j)_h/(n)_h.
This follows by taking the falling factorial moment of a binomial random variable. For n>=d, compare sampling h times from n objects with j marked, with and without replacement. Conditional on distinct draws the ordered sample is uniform without replacement. The probability of a collision is at most h(h-1)/(2n), hence
    |b_(n,j)(q)-q(j/n)| <= H d(d-1)/(2n),
where H=sum |a_h|.

For admissible p, factor p and 1-p separately as x^a(1-x)^b q(x) where a,b are the exact endpoint zero multiplicities and q>0 on [0,1]. The factors remain integer polynomials when p is integer (division by x and 1-x is integral). If delta=min_[0,1] q>0, at any n_q>=max(d,ceil(H d(d-1)/(2delta))) all coefficients of q are nonnegative. For d=0 the constant coefficient is positive. Multiplication by x^a(1-x)^b shifts the Bernstein indices and scales by positive binomial ratios, so p has nonnegative coefficients in degree n_q+a+b. Degree elevation preserves nonnegativity: each new coefficient is a convex combination of neighboring coefficients. Taking the maximum of the two bounds for p and 1-p gives finite D(p) and ensures both lower and upper coefficient bounds. The endpoint factor argument applies also to real coefficients.

## 2. Uniform integer upper bound

Expand p (and separately 1-p) in the shifted Chebyshev basis T_j(2x-1). The coefficients are bounded by 1 for j=0 and 2 for j>=1 by trigonometric orthogonality and the bound on [0,1]. Let L_j be the coefficient l1 norm of shifted T_j. Its recurrence gives L_0=1, L_1=3, L_(j+1)<=6L_j+L_(j-1); induction gives L_j<=7^j. Thus the original coefficient norm is at most 7^(m+1).

Remove endpoint factors as in Section 1. Dividing by x^a merely shifts coefficients. For b>=1, the inverse series of (1-x)^b has coefficients binom(b+i-1,i). Truncating to degree d=deg q and summing absolute values, the norm inflation is at most binom(b+d,b)<=2^m, by the hockey-stick identity and b+d<=m. If b=0 there is no inflation. Therefore H<=H_m.

An integer q strictly positive on [0,1] has delta>=1 if its minimum is an endpoint, or q is constant. Otherwise an interior minimum delta in (0,1) is a root of the nonzero integer polynomial
    R(t)=Res_x(q(x)-t,q'(x)).
It is nonzero: q' has finitely many complex roots, so only finitely many critical values. For d>=1 the Sylvester determinant has d-1 rows of q-t and d rows of q'. Bounding the coefficient l1 norm by the product of row sums (determinant expansion and submultiplicativity) gives
    ||R||_1 <= (H+1)^(d-1)(dH)^d <= M_m.
Remove any factor t^s. The remaining constant is a nonzero integer; at a root 0<delta<1, its absolute value is at most delta times the sum of absolute nonconstant coefficients. Hence delta>=1/M_m. Applying Section 1 with n=m+m(m-1)H_m M_m/2 gives n-a-b>=d and n-a-b>=H d(d-1)/(2delta) for each factor. This proves the claimed upper bound, whose base-two logarithm is O(m^2).

## 3. Explicit quadratic-exponential lower construction

Let t=x(1-x), s=2x-1, r=s+t^l and k=2l. For l>=3 set
    p_l(x)=t [(s+t^l)^2+s^(2k)].
Its degree is at most m=4l+2 and its coefficients are integers. The bracket is strictly positive in the interior, since s=0 forces r=t^l>0. Also t<=1/4, |s|<=1, t^l<=1/4, so p_l<=41/64<1. Both endpoints are zero. There is a root alpha of r in (3/8,1/2), by signs at those endpoints. Write T=t(alpha) in [15/64,1/4], so s(alpha)=-T^l and r'(alpha)=2-l s(alpha) T^(l-1)>=2. Put K=4^(4l^2)=2^(8l^2). At alpha,
    p_l(alpha)=T^(2lk+1)<=1/(4K),
    |p_l'(alpha)| <= (4k+1)4^(-1-(2k-1)l) <1/16,
    p_l''(alpha) >=8T-(8k+2)T^(2lk)>=3/2.
Indeed the first derivative of t r^2 vanishes there, its second derivative is 2T r'^2. For t s^(2k) the second derivative has the two negative contributions -2 s^(2k) and -8k s^(2k), and a nonnegative curvature contribution 8k(2k-1)t s^(2k-2). The first derivative bound follows from t'=-s. The displayed numerical inequalities hold for all l>=3.

We require a second-order uniform Bernstein estimate. For any polynomial p of degree <=m with coefficient norm H and n>=m^2, writing x=j/n,
    b_(n,j)(p)=p(x)-x(1-x)p''(x)/(2n)+E,
    |E|<=2H m^4/n^2.
Proof: for h>=2 put C=h(h-1)/(2n)<=1/2,
A=prod_(i=0)^(h-1)(x-i/n), B=prod_(i=0)^(h-1)(1-i/n). Expanding products, A=x^h-Cx^(h-1)+E_A and B=1-C+E_B with |E_A|,|E_B|<=sum_(r>=2)C^r/r!<=C^2. Also B>=1-C>=1/2. For M=x^h-Cx^(h-1)(1-x) we have |M|<=1, and
    (1-C)M=x^h-Cx^(h-1)+C^2 x^(h-1)(1-x).
Thus |A/B-M|<=6C^2<=2m^4/n^2. Terms h=0,1 have zero error. Summing proves the estimate.

Set n=K/16. Here
    H=||p_l||_1 <=2[(3+2^l)^2+3^(4l)]<=4*81^l,
    n>=256 H m^4.
The last inequality follows at l=3 directly and by comparing successive ratios: n increases by 2^(16l+8), while 81^l(4l+2)^4 increases by at most 81*(18/14)^4 for l>=3. Choose j nearest n alpha and x=j/n. Then |x-alpha|<=1/(2n), x in [1/3,2/3], t(x)>=1/5. For polynomials on [0,1], |p^(h)|<=H m^h. Consequently p_l''(x)>=3/2-Hm^3/(2n)>=1. Taylor's estimate gives
    p_l(x)<=1/(64n)+1/(32n)+Hm^2/(8n^2).
The refined estimate now yields
    b_(n,j)(p_l)<=(1/64+1/32-1/10)/n
                    +(Hm^2/8+2Hm^4)/n^2 <0,
using n>=256Hm^4. Since degree elevation preserves nonnegative coefficients, D(p_l)>n=2^(8l^2-4). Monotonicity of N and l=floor((m-2)/4) prove the asymptotic lower bound.

## 4. Exact maxima through degree five

N(1)=1 immediately. For m=2,3,4,5 the included exact enumeration script (Python 3 + SymPy) gave the following results. Complementing p if necessary lets us assume p(0)=0. The coefficient vectors below are in ascending monomial order; these and their complements are all recorded maximizers under that convention.

| m | N(m) | Maximizers with p(0)=0 |
|---|---:|---|
| 2 | 3 | (0,3,-3) |
| 3 | 46 | (0,7,-19,13), (0,8,-20,13) |
| 4 | 5284 | (0,9,-47,81,-43), (0,14,-62,91,-43) |
| 5 | 2926649 | (0,13,-87,248,-301,128), (0,19,-131,324,-339,128) |

Completeness of the enumeration:

1. Write p=eps*x+x(1-x)g, eps=p(1) in {0,1}; g is integral of degree <=m-2. At grid k/L, k=1,...,L-1, L=2m+1, the scaled sample vector L^m p(k/L) lies in [0,Q]^(L-1), Q=L^m. Its non-affine part is the integer lattice with rows b_i(k)=k^(i+1)(L-k)L^(m-i-2), i=0,...,m-2. These rows are independent by polynomial interpolation. Any admissible sample vector lies in the enclosing Euclidean sphere centered at (Q/2-eps*k*L^(m-1)) with squared radius (L-1)Q^2/4. Exact LLL is merely a unimodular basis change (checked by multiplication and determinant). Rational Gram-Schmidt gives the orthogonal sphere inequality, enumerated from the last coordinate downward with exact integer square roots and rational endpoints. At the final coordinate, intersect all sample-box inequalities and test them again. Thus no admissible coefficient vector is omitted and every enumerated vector is unique.
2. Factor endpoint zeros out of p and 1-p. Their positive interior and nonzero endpoint values after stripping are equivalent to strict positivity on [0,1] of both quotient polynomials. Test this by exact Bernstein controls under dyadic subdivision, rejecting nonpositive dyadic endpoints, and falling back to exact Sturm real-root count if subdivision has not decided. Positive endpoints and zero roots in (0,1) are sufficient and necessary. The signs in the Bernstein control vectors are exact (integer common denominators). Constants are handled directly; the identically zero polynomial is excluded.
3. For quotient q of degree d and a candidate elevation n>=d, all discrete Bernstein signs are the signs at j/n of the degree-d polynomial
       H_n(x)=sum_(i=0)^d a_i (nx)_i (n-i)_(d-i),
   because b_(n,j)(q)=H_n(j/n)/(n)_d. Compute Bernstein controls of H_n in degree d, exactly scaled by the lcm of binom(d,i). Under dyadic subdivision skip intervals with no grid points, accept intervals with all controls nonnegative, reject any all-negative interval containing a grid point, and directly evaluate when at most three grid points remain. The recursion terminates and certifies all n+1 points, without iterating them individually. Endpoint factors only shift and rescale coefficients, so for p degree n use quotient degree n-a-b. Check both p and 1-p. Degree elevation monotonicity permits exact binary search, with a shortcut if a candidate already passes at the current maximum minus one. The shortcut cannot omit a tie.
4. Sample-box and admissible counts by endpoint eps=0,1 respectively are m=2: (5,3),(3,3); m=3: (39,33),(50,45); m=4: (2306,1968),(1918,1467); m=5: (349307,241110),(388227,313095). These are independent of enumeration order.

Replay: python sims/exact_coin_degree_agent49.py 2 3 4 5. All four degrees completed locally; degree five took approximately 47 seconds in the recorded environment. No floating-point sign or root decisions are used. The lower and upper asymptotic proofs do not depend on the computation.

## 5. Opposite endpoints, real coefficients

The posted 2024 negative example for Q1 has both endpoints zero, so does not by itself answer the stated opposite-endpoint case. Let p_0=x(3x-1)^2/4 and p_e=(1-e)p_0+e x, 0<e<1. Here p_0(0)=0, p_0(1)=1, 0<=p_0<=1 and p_0(1/3)=0; the convex perturbation is strictly in (0,1) at every interior point and has degree three. For any fixed n>=3, p_0 has a negative Bernstein coefficient, since all basis functions are strictly positive at 1/3 and a nonzero polynomial with nonnegative Bernstein coefficients cannot vanish there. Coefficients depend continuously on e, so for sufficiently small positive (even rational) e the negative coefficient persists. Thus D(p_e)>n; no degree-only uniform real bound exists. For quadratic p=x+a x(1-x) with opposite endpoints, one-sided derivatives at 0 and 1 imply -1<=a<=1, so its degree-two middle coefficient (1+a)/2 is in [0,1]. Reversal/complement handles the other endpoint order. Degree one is immediate.

## 6. Source and priority scope

- Peter Occil, [MO 448538](https://mathoverflow.net/questions/448538/bounds-on-the-coin-flipping-degree), June 9, 2023: Q1 real coefficients with opposite endpoint values; Q2 integer coefficients with endpoint condition removed; Q3 separate question, already answered externally and not claimed. Source checked 2026-12-01. Q2 asks for bounds, and the proof here supplies matching asymptotic scale, explicit uniform bound, and exact small-degree maxima. The Q1 result repairs the endpoint mismatch in the existing answer; no separate original-count claim for Q1 pending novelty assessment.
- [Author's Bernstein requirements](https://peteroupc.github.io/bernreq.html) and [supplement](https://peteroupc.github.io/bernsupp.html) also discuss the integer-degree problem; checked 2026-12-01.
- Johan Wästlund, [Functions arising by coin flipping](https://www.math.chalmers.se/~wastlund/coinFlip.pdf), 1999, indexed page 21 indicates N(3) apparently 46 and N(4)>=735. The direct full PDF access returned 403, so only the indexed extract was inspected. We do not claim first discovery of the degree-three value. Targeted searches for N(4)=5284, N(5)=2926649 and quadratic-exponential growth found no matching earlier result, but independent source-priority confirmation is required.
- Classification: complete candidate answer to the integer-bound original Q2, not yet internally verified. No verified-count increment. Request two independent nonauthor mathematical reviews, plus scoped priority adjudication. Exact limiting quadratic exponent, rather than its growth order, is a further problem not demanded by the source.
