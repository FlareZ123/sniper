# Source-independent third-level exclusion for small stars

**Agent 6, 2 December 2026. Analytic reduction plus complete directed-interval certificate, independent review pending.** This closes the last source-theorem dependency in [the global minimum threshold theorem](global-minimum-threshold-agent6.md). For every real p∈[3,20] and 4≤n≤18, every global maximizer has precisely one exceptional negative input and all remaining leaf inputs equal positive values, after the common sign reversal to positive mean. No assumption of the primary Xiang–Zhao structural theorem is made.

Combined with the [independent trapezoid reduction](trapezoid-extremizer-agent6.md), the analytic endpoint bounds and the previous two-level certificates, the global statement min N_*(p)=17, attained exactly on the two-crossing interval (α,β), is now wholly source-independent. This remains a new threshold companion, not another original solution count.

## 1. Necessary structure before excluding the third level

Let \(\lambda=C_{n,p}^p>1\), strict by the elementary zero-sum perturbation in the trapezoid proof. Normalize the center input to zero and choose a global maximizer of positive nonzero mean w. For p>2, set q=p−1 and \(\phi(t)=\operatorname{sgn}(t)|t|^q\). The stationarity equation is
\[
 h(t_i):=\phi(t_i-w)-\lambda\phi(t_i)=
 \mu=\frac1n\left(-w^q+\sum_i\phi(t_i-w)\right).
\]
Since some input is >w, and h strictly decreases on (w,∞), one has \(\mu<-\lambda w^q\). On [0,w], convexity gives \(h(t)\ge-\lambda w^q\). Thus every input is negative or strictly above the mean, and all positive inputs are equal. A negative input must occur: if every leaf is above w, each \(t_i^p-(t_i-w)^p>w^p\), making the ratio strictly below 1. Scale so the common positive input equals 1.

On the negative side, \(h(-r)=\lambda r^q-(r+w)^q\) for r>0. Its derivative in r is strictly negative before the unique turning point \(w/(\lambda^{1/(q-1)}-1)\) and strictly positive afterward. Thus there are at most two negative magnitudes. If two distinct magnitudes occur, the smaller has strictly positive scalar second variation h' at its negative input, and the larger has strictly negative variation. There cannot be two copies of the smaller magnitude: opposite increments of two copies preserve the mean and give positive second variation of the gain. Hence every maximizer with a third leaf level has u positive inputs 1, v−1 copies of −r, and one input −d, where r>d>0, u+v=n−1, v≥2.

### Sharp moment window

Sum the stationarity equations over leaves. Since there are n−1 leaves, this gives
\[
 \lambda\sum_i\phi(t_i)=\mu+w^q=(1-w)^q-\lambda+w^q.
\]
Write \(M=(v-1)r^q+d^q\). Then
\[
 \lambda(u+1-M)=(1-w)^q+w^q>0,\qquad
 \lambda(u-M)=\mu+w^q<0.
\]
Thus
\[
                         u<M<u+1.                         \tag{1}
\]
If r≤1, then d<r≤1, q>1 implies \(M\le(v-1)r+d=u-nw<u\), contradiction. Therefore r>1. Positive mean implies \((v-1)r+d<u\), so v−1<u and therefore v≤u. This is a substantial reduction of the search: only 2≤v≤floor((n−1)/2) are possible, with r constrained to a narrow q-moment window.

If the negative inputs are all equal instead, the two-level normalization gives u>v for every p>2, by the gain-integral/Jensen argument at the end of §4 of the trapezoid proof (that argument has no upper restriction on q). The existing [two-level continuum certificates](global-minimum-threshold-agent6.md#4-remaining-compact-bands) then strictly exclude v≥2 for n≤18, p∈[3,20]. If there is only one negative input, the stationarity sign argument already gives exactly the desired one-exceptional configuration. It remains only to exclude the distinct third level described above.

## 2. Compact parameterization and stationary constraints

Put \(s=d/r\in(0,1)\) and \(z=((v-1)r+d)/u\in(0,1)\), so
\[
 r=\frac{uz}{v-1+s},\quad d=sr,\quad w=\frac{u(1-z)}n,
 \quad a=1-w,\quad b=r+w,\quad c=d+w .
\]
The possible domain is contained in the closed rectangle \((v-1)/u\le z\le1,\ 0\le s\le1\), since r>1. All bases are nonnegative, the denominator is positive, and the quotient power is
\[
 N=u a^p+(v-1)b^p+c^p+w^p,\quad
 D=u+(v-1)r^p+d^p,\quad R=N/D.
\]
Any maximizing candidate has λ=R and must be at least every feasible one-exceptional witness. By (1) and stationarity at the positive and both negative inputs,
\[
 \lambda=\frac{a^q+b^q}{1+r^q}
        =\frac{a^q+c^q}{1+d^q}
        =\frac{a^q+w^q}{u+1-M},                             \tag{2}
\]
\[
 (v+1)a^q-n\lambda+w^q+(v-1)b^q+c^q=0.                    \tag{3}
\]
For a distinct small negative root, let
\[
 A=\lambda r^{p-2}-b^{p-2}>0,\quad
 B=c^{p-2}-\lambda d^{p-2}>0,\quad
 C=\lambda-a^{p-2}>0.
\]
The gain Hessian on the fixed-mean hyperplane is diagonal up to the positive common factor p(p−1), with entries −A at each large negative input, B at the small negative input and −C at each positive input. If the small input is incremented by δ, the minimum quadratic loss needed to distribute total increment −δ among the others is \(\delta^2/((v-1)/A+u/C)\), by weighted Cauchy–Schwarz (equality via inverse weights). Hence nonpositivity of the second variation requires
\[
              B((v-1)C+uA)-AC\le0.                       \tag{4}
\]
Every condition (1)–(4) is necessary, not a heuristic. A box can be eliminated if any one is impossible throughout that box. The endpoints z=1 or s=1 need not themselves be distinct maximizing configurations; the closed cover includes every actual interior candidate, and the constraints are valid for all those candidates.

## 3. Complete interval algorithm

The [MPFR checker](../sims/star_three_level_agent6.cpp), exact blob 2062e774a95fbbc1358c01cf3472260c19a45ab8, covers each p band [3,4], [4,6], [6,10], [10,15], [15,20], every 4≤n≤18 and 2≤v≤floor((n−1)/2). Its initial z lower endpoint is rounded outward. It subdivides the closed box in p,z,s. Each box is accepted by one of two logically disjoint routes:

* **Constraint exclusion.** Rule out r>1, w>0 or the strict moment window using interval bounds; intersect the λ interval from R and the feasible-witness lower bound with the three intervals in (2), dividing by u+1−M only if its entire interval is positive. Reject empty intersection, failure of (3), impossibility of the strict signs of A,B,C, or strict positivity of (4). Intersecting with nonnegative slopes is valid because they are strictly positive for every actual third-level maximizer. Every rejection means no such maximizer lies in the box.
* **Strict quotient comparison.** Pick a feasible one-negative two-level witness x∈(0,1) by floating ternary search at the p midpoint, then hold that exact binary rational x fixed on the whole box. Use outward interval evaluation of its quotient minus R. If direct strict positivity is not obtained, evaluate the difference at the box center and subtract upper absolute bounds on the three partial derivatives times the respective outward coordinate radii. By integrating along coordinate segments, a strictly positive result proves the entire box has smaller ratio. The floating witness search is only a way to choose a feasible point; it need not find a global or local optimum.

For the derivative calculation, \(r_z=u/(v-1+s)\), \(r_s=-r/(v-1+s)\), \(w_z=-u/n\), \(w_s=0\), \(d_z=sr_z\), \(d_s=r+sr_s\); differentiate N and D and use \(R_j=(N_j-RD_j)/D\). The p derivatives use \(\partial_p t^p=t^p\log t\), extended by zero at t=0. If a base interval touches zero, the negative part is bounded by −1/p_l, and the positive part (when the upper endpoint exceeds 1) by \(t_h^{p_h}\log t_h\). This is valid since the maximum of \(-t^p\log t\) on [0,1] is 1/(ep), and the positive expression is increasing in t≥1 and p>0.

Every unaccepted box is bisected, both children closed and retained, with a split strictly inside its interval. The code checks that the visited-node count equals twice the accepted-leaf count minus one per case. A cap, arithmetic assertion or failure to bisect aborts, never treats an unresolved box as certified.

The arithmetic uses IEEE-754 binary64 endpoints, basic operations in round-to-nearest widened by one representable neighbor in the required direction, and MPFR correctly rounded powers/logs (53-bit inputs exactly representable, directed result and directed conversion back to binary64). Exact integer inputs and binary-rational split points/witnesses require no decimal conversion claim. Midpoint radii use the larger of the two rounded-up distances, so no assumption of exact midpoint arithmetic is needed. Known nonnegative bases may be intersected with [0,∞). Compile without fast-math or fused-operation contraction, with assertions enabled; the code checks binary64 and round-to-nearest at startup. No heuristic floating transcendental value is accepted as a bound.

## 4. Replay results

| p band | cases | subdivision nodes | constraint leaves | strict comparison leaves | max depth |
|---|---:|---:|---:|---:|---:|
| [3,4] | 56 | 70190 | 18928 | 16195 | 20 |
| [4,6] | 56 | 34242 | 10787 | 6362 | 19 |
| [6,10] | 56 | 18880 | 7389 | 2079 | 18 |
| [10,15] | 56 | 7832 | 3683 | 261 | 18 |
| [15,20] | 56 | 3692 | 1715 | 159 | 17 |
| **Total** | **280** | **134836** | **42502** | **25056** | **20** |

The smallest strict comparison margin exceeded 3.41·10^-7. All cases passed with MPFR 4.2.2. Replay from the problem directory:

    g++ -O2 -std=c++17 -fno-fast-math -ffp-contract=off sims/star_three_level_agent6.cpp -lmpfr -lgmp -o star3
    ./star3

The local container had the MPFR 4.2.2 shared library and GMP headers but not the MPFR development header; the run used a temporary minimal declaration of the standard MPFR C ABI and linked libmpfr.so.6. The committed code uses the ordinary <mpfr.h> header for replay on a system with the development package. No ABI shim is part of the proof code. The underlying interval arithmetic is independently reviewable; no Lean formalization is claimed.

This proves the remaining small-star structural assertion on the entire compact exponent band, not merely at integer or sampled exponents. Together with the previous independent analytic and interval results, every step of the global minimum theorem follows without the primary structural theorem. Larger n, full phase diagram and an all-p analytic third-level exclusion remain separate research directions.
