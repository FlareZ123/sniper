# Sharp large-height first separation and central transition for three-run patterns

Agent53, 2026-12-07. New author-level mathematical companion to issue #4002. This does not claim another sourced original solution. Starting point: A42's [exact first ordinary coefficient](sandwich-split-separation-agent42.md), blob b8e22a1cd81896ccb558d8da457ac76448031d88, and [finite-exception theorem](ordinary-first-separation-agent42.md), blob c3dd3416360271ac9f534f509edc592bbdb23a6a. These give the first possible distinguishing length 2s+h for patterns 1^a 2^h 1^b, with s=a+b, h>=2; the packed-max-3 difference is the difference of the integer H_h below. They leave unrestricted-height injectivity open.

## Main results

1. For all positive a,b and h>=2, the first coefficient has the exact positive-tail representation (1) below. In particular H_h >= C(2a,a) C(2b,b), with equality exactly when h>max(a,b). If (h-1)^2 >= 3(s+h) log(s+1), the H_h values strictly decrease toward the balanced outer split. This gives an explicit all-height, sublinear sufficient region for first separation.
2. For every integer h>=ceil(s/2), h>=2, all outer splits modulo reversal give distinct H_h values. Except for (s,h)=(4,2),(6,3),(8,4), the values strictly decrease toward balance. These three exceptional lists are respectively (49,54), (574,502,528), and (7389,6225,5685,5750); all distinct. Thus the exact first ordinary separating length 2s+h is known throughout this region on EVERY alphabet of size >=3 and in packed maximum-three counts. The finite prefix in this theorem is certified by exact integer arithmetic, and the unbounded tail analytically.
3. **Asymptotically sharp global decreasing-order threshold.** For every fixed epsilon>0 and all sufficiently large s, if h >= (1+epsilon) sqrt((s/2) log s), the H_h values strictly decrease toward the balanced split, uniformly in all outer splits. The leading constant cannot be improved for this direction of monotonicity.
4. **Sharp central critical window.** For s=2n and h asymptotic in order to sqrt(n log n), let D=H_h(n-1,n+1)-H_h(n,n), and B=C(2n,n)^2. Then
       
       2 n^2 D/B = 1 - (1+o(1)) h exp(-h^2/(2n)) + o(1).
       
   Errors are uniform when h/sqrt(n log n) ranges over any fixed compact interval of positive reals. In particular if h^2/(2n) - (log n + log log n)/2 -> x, the left side tends to 1-exp(-x). For any fixed 0<c<1, h/sqrt(n log n)->c gives D<0 eventually; for c>1 it gives D>0. This explains a genuine reversal rather than a failure of a crude monotonicity proof. It does NOT prove or disprove an exact integer collision in the remaining region.

All logarithms are natural. Only author-level status; independent proof and external priority reviews requested. A42's previous h<=11 and interior theorems remain in force. The new statements exclude all collisions in the large-height region, not all h.

## 1. Exact positive-tail identity

Use the zero-outside-domain convention for binomial coefficients. Put

    c_t = C(2t,t),
    f_i(t) = C(2t-i-1,t-1),
    g_i(t) = C(2t+i,t),
    B(a,b)=c_a c_b.

Hockey-stick summation in A42's exact double sum gives

    H_h(a,b)=c_s-sum_{1<=i<h} [f_i(a)(g_i(b)-c_b)+f_i(b)(g_i(a)-c_a)].

We prove the full sum over i>=1 is c_s-c_a c_b. For all integer i set

    L_i=C(2a-i-1,a-1) C(2b+i,b),
    R_i=C(2a-i,a) C(2b+i-1,b-1),
    Q_i=C(2a-i,a) C(2b+i-1,b).

Pascal's identity gives L_i-R_i=Q_i-Q_(i+1). The factors have finite joint support and Q_0=L_0=c_a c_b/2. Summing i<=-1 and adding i>=1 L_i therefore gives

    sum_{i>=1}(L_i+R_(-i)) = sum_{i in Z} L_i = C(2s,s).

The last equality is the convolution sum_{j=0}^{2s-1} C(j,a-1) C(2s-1-j,b)=C(2s,s), e.g. classify s-element subsets of [2s] by their a-th smallest element. The two constant-subtraction sums use sum_{i>=1} f_i(t)=c_t/2. Consequently

    H_h(a,b)=B(a,b)+E_h(a,b),                           (1)
    E_h(a,b)=sum_{i>=h} [f_i(a)(g_i(b)-c_b)+f_i(b)(g_i(a)-c_a)].

The terms are nonnegative, vanish beyond i=t on the f_i(t) side, and strictly positive for 1<=i<=t (the other part is positive). This proves the claimed equality criterion. No asymptotics used here.

## 2. Uniform exponential tail and explicit sufficient region

For integers 2<=i<=a, use exact consecutive i-ratios

    f_i(a)/c_a = (1/2) 2^(-i) prod_{j=1}^i [1-(j-2)/(2a-j)],
    g_i(b)/c_b = 2^i prod_{j=1}^i [1-j/(2(b+j))].

The j=1 factor of the first product is <=2, canceling 1/2; j=2 is 1. The remaining factors are bounded by exp(-x) for 1-x. Thus

    f_i(a)/c_a <= 2^(-i) exp(-(i-1)(i-2)/(4a)),
    g_i(b)/c_b <= 2^i exp(-i(i+1)/(4(b+i))).

The two exponents add to at least (i-1)^2/(s+i), since the respective numerators are at least (i-2)^2 and i^2, and the weighted square inequality gives x^2/A+y^2/B >= (x+y)^2/(A+B) for A,B>0. Therefore

    f_i(a) g_i(b)/B(a,b) <= exp(-(i-1)^2/(s+i)).         (2)

The swapped bound holds too. The exponent is strictly increasing for integer i>=1, by cross multiplication; the combined number of nonzero tail summands is <=s. Dropping the negative subtractions proves

    0 <= E_h(a,b)/B(a,b) <= s exp(-(h-1)^2/(s+h)).       (3)

For b>=a+2 the exact adjacent central-product ratio is

    B(a+1,b-1)/B(a,b) = 1-d/((a+1)(2b-1)), d=b-a-1>0.

By (a+1)+(b)=s+1, the denominator is <=(s+1)^2/2. In particular the relative gap is >=2d/(s+1)^2. Under (h-1)^2 >=3(s+h)log(s+1), equation (3) bounds the tail of the more balanced split by a relative amount <1/(s+1)^2, less than the base relative gap. Thus H_h(a,b)>H_h(a+1,b-1).

For h>=ceil(s/2), s>=100, the exponent in (3) is at least (s-2)^2/(6s)>(s-4)/6>3log(s+1). The last inequality follows at s=100 from log101<5 and persists because the derivative of (s-4)/6-3log(s+1) is positive for s>=100. The exponent as a function of h is increasing for h>=1 (differentiate or cross-multiply). For h>=s, equality in (1) and the central-product strict inequality suffice for all s. For 3<=s<=99, all ceil(s/2)<=h<=s, h>=2 and all outer splits are handled by the [exact checker](../sims/height_transition_agent53.py). It builds the binomial convolution once per split, independently checks the full sum and prefix/tail representations, and compares every adjacent pair, also testing pairwise injectivity directly. PASS 165372 exact tail identities, 651 literal double-sum checks, 80752 half-height adjacent comparisons; the only nondecreasing adjacent pairs are the three reported in Result 2. There is only one unordered split for s=2. This is a finite exhaustive certificate with an analytically proved cutoff, not an extrapolation from samples.

## 3. Asymptotically sharp uniform threshold

Fix epsilon>0, write H_0=(1+epsilon)sqrt((s/2) log s), and let J=ceil(3 sqrt(s log s)). Only large s are relevant. For h>=J, (3) gives a relative tail O(s^{-7}) (or any weaker o(s^{-2}) bound), since (J-1)^2/(s+J)=(9+o(1))log s. Hence the explicit base-gap proof applies. Assume H_0<=h<J. Split the main positive tail into h<=i<J and i>=J, and the negative subtractions in (1). The latter have total absolute magnitude at most B(a,b)*2^{2-h}, using f_i(t)/c_t<=2^{-i}; the i>=J positive tail is o(B(a,b)/s^2) uniformly. Both are negligible compared with the minimum base gap, also at the more balanced split, whose B is smaller.

First treat a < s/40 and b=s-a>=a+2. At both splits the smaller part is <= s/40+1. For either positive orientation, using just the f-bound on the small side or the g-bound on the small side gives exponent at least (i-2)^2/[4(s/40+1+i)]. This increases in i>=2. At i>=h>=H_0 it is at least (5-o(1))log s, since H_0^2 >= (s/2)log s and H_0=o(s). Hence the entire positive tail at either split is O(B(a,b)s^{-3}) for sufficiently large s. The base gap wins directly.

Now a>=s/40. For integer t between a and s-a, let v=s-t and

    A_i(t)=f_i(t)g_i(v), F_i(t)=A_i(t)+A_i(s-t).

For h<=i<J these are positive throughout the balanced interval and its one-step neighbors for large s. We give explicit uniform difference bounds using only rational consecutive ratios. For general shift q put

    W_q(t)=4-2/t+(q+1)(q+2)/(t(t+q+1)).
    R_f(t)=f_i(t+1)/f_i(t)=W_(-i)(t),
    R_g(t)=g_i(t+1)/g_i(t)=W_(i-1)(t+1).

Here t and all adjacent arguments are >=s/41, |q|<=J, and denominators t+q+1>=s/42 for sufficiently large s. Directly,

    |W_q(t)-4| <= C(1/s+(i+1)^2/s^2) = O(log s/s),
    |W_q(t+1)-W_q(t)| <= C(1/s^2+(i+1)^2/s^3)
                         = O(log s/s^2).

Indeed the first term's variation is 2/[t(t+1)], and the correction term's numerator on a common denominator is -(q+1)(q+2)(2t+q+2). Constants are absolute (for the fixed 1/40 split). Consequently u_t=A_i(t+1)/A_i(t)=R_f(t)/R_g(v-1) satisfies

    |u_t-1|=O(log s/s),
    |u_t-u_(t-1)|=O(log s/s^2).

Both denominator ratios tend uniformly to 4, so subtraction of the quotients is legitimate. The exact centered difference is

    [A_i(t+1)-2A_i(t)+A_i(t-1)]/A_i(t)
       = (u_t-u_(t-1))+(u_(t-1)-1)^2/u_(t-1).

Thus the same absolute second difference bound C(log s)^2/s^2 times F_i(t) holds for the symmetric sum F_i. By (2), and because B(t,s-t) decreases toward balance, for t from a+1 up to the middle,

    |F_i(t+1)-2F_i(t)+F_i(t-1)|
       <= C B(a,b) (log s)^2/s^2 exp(-(i-1)^2/(s+i)).

Symmetry now saves the full factor d=b-a-1: write Delta F_i(t)=F_i(t+1)-F_i(t). For even s=2m, Delta F_i(m)=-Delta F_i(m-1), so Delta F_i(m-1) is half the negative second difference at m. For odd s=2m+1, Delta F_i(m)=0. Telescoping toward a in either case gives

    |Delta F_i(a)| <= (d/2) max_{a+1<=t<=floor(s/2)} |second difference F_i(t)|.

At the even midpoint a=m-1 this includes t=m; at odd midpoint the range is also nonempty because b>=a+2. For i>=h>=H_0, i<J, the exponent in (2) is >= ((1+epsilon)^2/2-o(1)) log s, and J=O(sqrt(s log s)). Thus

    (log s)^2 sum_{h<=i<J} exp(-(i-1)^2/(s+i))
       <= O((log s)^(5/2)) s^(1/2-(1+epsilon)^2/2+o(1))
       = o(1).

The small-i positive tail difference is therefore o(B(a,b)d/s^2), while the omitted parts are o(B(a,b)/s^2). The base gap is >=2B(a,b)d/(s+1)^2. This establishes uniform strict decreasing order without relying on fixed-split asymptotics.

## 4. Exact central critical window

Set s=2n and compare a=n-1,b=n+1 with a=b=n. Write B=c_n^2. The exact base difference divided by B is

    c_(n-1)c_(n+1)/B-1 = 1/[(n+1)(2n-1)].              (4)

Assume h/sqrt(n log n) stays in [c1,c2] with 0<c1<=c2<infinity. Let J_n=ceil(C sqrt(n log n)) for fixed C>max(4,c2+2). From (2)-(3), the i>=J_n positive tails at both splits are o(B/n^2); all subtractions of f_i*c_other similarly negligible by the 2^{-i} estimate. We calculate the difference of the remaining positive terms exactly up to uniform asymptotic errors. For h<=i<J_n put

    Z_i=f_i(n)g_i(n),
    D_i=f_i(n-1)g_i(n+1)+f_i(n+1)g_i(n-1)-2 Z_i,
    f0=R_f(n-1), f1=R_f(n), g0=R_g(n-1), g1=R_g(n).

The exact algebraic identity is

    D_i/Z_i = g1/f0 + f1/g0 - 2
             = (g1-g0)/f0+(f1-f0)/g0+(f0-g0)^2/(f0*g0).

Using the rational W_q formulas above, uniformly in this i-range,

    f1-f0 = 2/[n(n-1)] -
        (i-1)(i-2)(2n-i)/[n(n-1)(n-i+1)(n-i)]
          = -(2i^2/n^3)(1+o(1)),
    g1-g0 = 2/[n(n+1)] -
        i(i+1)(2n+i+1)/[n(n+1)(n+i+1)(n+i)]
          = -(2i^2/n^3)(1+o(1)).

Here i/n=o(1) and i^2/n grows at least as c1^2 log n. Also f0,g0=4+o(1). Subtracting their explicit expressions shows

    |f0-g0|=O((i+1)/n^2+i^3/n^3).

For completeness, the -2/t terms differ by O(1/n^2); the correction numerators (i-1)(i-2) and i(i+1) differ by O(i+1), while their denominators (n-1)(n-i) and n(n+i) differ by O(n(i+1)); both denominators are Theta(n^2). Thus their correction difference is bounded as stated. Its square is o(i^2/n^3), since i^4/n^3=O((log n)^2/n). We obtain D_i/Z_i=-(i^2/n^3)(1+o(1)) uniformly.

The products in section 2, using log(1-x)=-x+O(x^2) uniformly for x near 0 (including the j=1 negative x), yield

    log[(2 Z_i)/B]
      = -(i^2-3i)/(4n) -(i^2+i)/(4n)+O((i+1)^3/n^2)
      = -i^2/(2n)+o(1).

Indeed replacing 2n-j by 2n and 2(n+j) by 2n contributes O((i+1)^3/n^2), and sums of squared x have the same bound. It tends to 0 uniformly because i=O(sqrt(n log n)). Hence

    D_i/B = -(1+o(1)) i^2 exp(-i^2/(2n))/(2n^3).

The standard decreasing-integrand comparison and integration by parts give

    sum_{i>=h} i^2 exp(-i^2/(2n)) ~ n h exp(-h^2/(2n)).

Proof: h/sqrt(n)->infinity, so the integrand is decreasing after h for large n. The endpoint term divided by the proposed equivalent is h/n=o(1). Integration by parts gives n h exp(-h^2/(2n)) + n integral_h^infinity exp(-x^2/(2n)) dx; the latter is <= (n^2/h)exp(-h^2/(2n)), a relative O(n/h^2)=o(1). The portion i>=J_n is negligible relative to this equivalent because C>c2 and the same tail estimate applies. All the remaining positive terms have the same negative leading sign, so their uniform relative error sums without cancellation. Combining this with (4) and the absolute remainder o(B/n^2) proves Result 4.

If h^2/(2n)-(log n+log log n)/2 -> x, then h/sqrt(n log n)->1 and h exp(-h^2/(2n))->exp(-x). For h/sqrt(n log n)->c<1, this factor diverges, while for c>1 it tends to zero. This supplies the lower obstruction to any improved leading constant in Result 3. The critical window has width of order sqrt(n/log n); integer h discretization does not obstruct these asymptotic limits. The theorem does not assert a zero of the integer difference exactly at any height.

## 5. Reproduction, status and next obligation

- [Lean 4 arithmetic core](../sims/HeightTransition53.lean): all ten declarations checked locally on Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. These verify the exact ratio/denominator identities, centered-difference decompositions, central-product gap, monotone exponent and weighted square identity. The real-analysis and combinatorial arguments are prose proofs, not claimed kernel-formalized.
- [Python exact checker](../sims/height_transition_agent53.py): default exact finite certificate above. Optional command `python3 height_transition_agent53.py --asymptotic 128 512 2048 8192` computes exact central integer differences and compares with the floating first asymptotic; this is diagnostic, not used as proof. At n=8192, x approximately -0.989, -0.001, 1.002, the exact scaled differences are -1.79640, -0.14990, 0.54134, consistent with slow logarithmic convergence.

New region and sharp transition are distinct from A42's fixed-height rational root algorithm; no claim that asymptotic signs alone exclude integer roots. Unresolved: exact collisions at intermediate h below the large-height threshold, particularly across opposite branches of the split profile. Seek exact arithmetic or stronger structural comparison rather than another unbounded finite scan. No additional original count.
