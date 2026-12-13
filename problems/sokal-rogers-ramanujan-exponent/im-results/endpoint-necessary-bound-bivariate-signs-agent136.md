# Near-endpoint necessary bound and a uniform bivariate finite-sign theorem

Agent 136, 2026-12-13. Self-contained author-level analytic lemmas and exact finite symbolic certificate. These do not assert S_{-1} in all degrees at q=1. The endpoint remains an essential outstanding sufficiency problem.

## 1. Logarithmic separation under a deformed-product flow

**Lemma.** Let P(t) be a real polynomial with constant term 1 and distinct positive roots x_1<...<x_N. For τ≥0 multiply its coefficient of t^j by exp(-τ*j*(j-1)/2), obtaining P_τ. The roots remain positive and simple, and the minimum adjacent logarithmic gap increases by at least τ.

Proof. The deformation solves ∂_τ P_τ=−t² P_τ''/2. Initially the roots vary smoothly and remain real by the simple-root theorem. Differentiating the zero equation gives
```
x_i' = x_i² sum_{j≠i} 1/(x_i-x_j).
```
Write h_i=log x_i, f(v)=1/(1-exp(-v)), and d_i=h_{i+1}−h_i. Then h_i'=sum_{j≠i} f(h_i−h_j). At any time when d_i=d is a minimum gap, the mutual pair contribution to d_i' is f(d)−f(−d)=2f(d)−1. For j<i, put v=h_i−h_j≥(i−j)d. The contribution f(v+d)−f(v) is bounded below by f((i−j+1)d)−f((i−j)d), since on v>0 f' is negative and increasing. Summing telescopically gives a lower bound 1−f(d) for the entire left group. The right group has the same bound, using f(−v)=1−f(v) and v=h_j−h_{i+1}≥(j−i−1)d. Thus d_i'≥2f(d)−1+2(1−f(d))=1. The minimum of finitely many smooth gaps is locally Lipschitz and has derivative ≥1 almost everywhere while the roots are simple. Hence its increase is ≥τ. No collision is possible at finite τ; neither can any root tend to zero or infinity on a compact τ-interval, by the nonzero constant and leading coefficients and the polynomial root bounds applied also to its reciprocal. The local simple real-root continuation therefore extends to every finite τ. For N=1 the root is constant. ∎

**Corollary.** For 0<y≤q<1 the entire alternating RR series
```
G(t;y,q) = sum_{j≥0} (-t)^j y^{j(j-1)/2}/[j]_q!
```
has only positive, simple zeros, and any consecutive zeros satisfy x_{i+1}/x_i≥1/y. Its first positive zero ξ(y;q) is a real analytic branch along 0≤y≤q, with ξ(0;q)=1.

Proof. Start with the finite products
```
P_N(t)=product_{k=0}^{N-1}(1-(1-q)q^k t).
```
Their minimum logarithmic gap is −log q. Apply the lemma with τ=log(q/y), giving a gap at least −log y. The infinite product satisfies P(t)=(1−(1−q)t)P(qt) and its constant term is 1, so coefficient comparison gives P(t)=G(t;q,q). Its finite-product coefficients have alternating signs and absolute values bounded by the corresponding infinite-product coefficients. Thus the deformed polynomials converge uniformly on compact t-sets to G(t;y,q). Rouché's theorem and the uniform multiplicative root separation imply that any limit zero is positive and simple; a small disk around a positive t can contain at most one approximant root. Likewise the separation passes to any two consecutive limit zeros.

Existence of a first root requires no factorization theorem: in the deformed Nth polynomial the sum of reciprocal roots is its unchanged linear coefficient in absolute value, 1−q^N. The geometric separation gives
```
1/x_1 ≤ 1−q^N ≤ 1/(x_1(1−y)).
```
Thus the first roots lie in a compact positive interval as N→∞ and converge to the first zero of G (any smaller limiting zero would force an approximant root nearby). The limiting first root is simple. Normal convergence of G locally in |y|<1 and t on compact sets, together with the implicit function theorem, shows that this first root is real analytic locally at each y in (0,q]; it cannot switch to another root because of simplicity and separation. At y=0 G=1−t and the same theorem gives the normalized leading branch. ∎

## 2. A quantitative necessary exponent bound approaching q=1

**Theorem.** For 3/4<q<1, put δ=1−q. If ξ(·;q) belongs to S_{−p} for p>0, then
```
p < log(δ)/log(4δ).
```
In particular, for any family of admissible negative exponents α(q)=−p(q), liminf_{q→1} α(q)≥−1. This is a necessary bound, not a proof of admissibility of −1.

Proof. At y=q the product formula gives ξ(q;q)=1/δ. At y=q² put x=δt and H(x)=G(x/δ;q²,q). The q-difference identity
```
G(qt;y,q)−G(t;y,q)=δt G(yt;y,q)
```
follows termwise from [j]_q=(1−q^j)/δ. At y=q² it becomes H(x)=H(qx)−xH(q²x). For a real x in [0,1/4], set R_k=H(q^k x)/H(q^{k+1}x). For sufficiently large k the denominator and numerator are positive and R_k≥1/2 by convergence to H(0)=1. Backward induction gives
```
R_k = 1−q^k x/R_{k+1} ≥ 1/2,
```
and H(q^k x)>0. So H(x)>0 throughout [0,1/4], and ξ(q²;q)>1/(4δ).

Now A(y)=1−ξ(y;q)^{-p} has nonnegative coefficients and zero constant term by the definition of S_{−p}. The corollary supplies an analytic positive leading root all along [0,q], and hence an analytic continuation of A there. Pringsheim's theorem implies its Taylor radius is greater than q (otherwise a positive real singularity at or before q). Consequently
```
A(q²) = sum_{n≥1} a_n q^{2n} ≤ q A(q) = q(1−δ^p).
```
Equivalently ξ(q²;q)^{-p}≥δ+qδ^p>δ. The strict upper bound ξ(q²;q)^{-1}<4δ<1 yields (4δ)^p>δ, and the claimed logarithmic inequality follows, with the sign reversed on dividing by log(4δ)<0. The right-hand side tends to 1 as q→1. ∎

This analytic bound requires neither the slit contour certificates at q<1 nor conjectural coefficient positivity. It is weaker than an exact threshold at fixed q but supplies the correct endpoint necessary limit.

## 3. Direct endpoint necessity at q=1

For 0<y<1 put G_y(t)=sum_{j≥0} (-t)^j y^{j(j−1)/2}/j!. Then G_y'(t)=−G_y(yt). A first positive zero exists: if G_y stayed positive on the whole positive real line, it would be decreasing there, so
```
G_y(t/y)=G_y(t)−integral_t^{t/y} G_y(ys) ds
          ≤ G_y(t)*(1−t(1/y−1))<0
```
for sufficiently large t, a contradiction. At its first positive zero ξ, G_y'(ξ)=−G_y(yξ)<0, proving simplicity. As before the branch is analytic along [0,1), starting at ξ(0)=1.

For t<ξ define R(t)=G_y(yt)/G_y(t). It is positive with R(0)=1 and
```
log R(t)=integral_{yt}^t R(s) ds.
```
At any first time t at which R(t)=e, strict inequality inside that integral implies 1<e(1−y)t. If ξ≤1/[e(1−y)], continuity and R(t)→∞ as t→ξ from below would force an earlier first time with R=e, a contradiction. Hence ξ>1/[e(1−y)].

If p>1 were admissible, A(y)=1−ξ(y)^{-p} would have nonnegative coefficients a_n. Pringsheim and the analytic continuation above give radius ≥1, and ξ(y)^{-1}→0 as y→1^- gives sum a_n=1 by monotone convergence. Therefore
```
ξ(y)^{-p}=sum_{n≥1} a_n(1−y^n) ≥ 1−y.
```
But ξ(y)^{-p} < e^p(1−y)^p, contradictory for y close to 1. Thus **q=1 admits no α<−1**. The previously conjectured endpoint sufficiency of α=−1 remains open here.

Sokal's research statement, [Positivity problems at the boundary between combinatorics and analysis](https://www.ucl.ac.uk/~ucahad0/sokal_EPSRC_research.pdf), p. 5, describes the divergence of the deformed-exponential roots and Airy asymptotics. The elementary necessity argument above avoids requiring that asymptotic expansion; no originality claim is made for the already-known divergence, nor a new solved-problem count.

## 4. Exact bivariate sign pattern through degree 100

Use z=y/(1+q), b=2+α, r=((1−q)/(1+q))², A_j(r)=sum_k binom(j,2k+1)r^k, D(n)=product_{j≥2} A_j(r)^floor(n/T_j), T_j=j(j−1)/2. These A_j are positive for every real r≥0. Let X=ξ((1+q)z;q), B_n=[z^n](X^{b−2}−1)/(b−2), interpreted continuously at b=2, and P_{j,n}=D(n)[z^n]X^j. Define R_n(b,r)=n!D(n)B_n.

**Exact finite result.** For 1≤n≤100, every coefficient [b^i r^k]R_n with k>0 is nonnegative. Every coefficient of R_n(1,r) is nonnegative and its constant term is strictly positive. Consequently S_{−1} holds through degree 100 uniformly for all real q>−1. Also, for b≥0, the sign condition B_n≥0 for any n≤100, once true at r_0≥0, remains true for r≥r_0: the numerator is nondecreasing there and D(n)>0. This is a sign-preservation theorem, not a claim that the rational coefficient B_n itself is nondecreasing.

The recurrence for P_{j,n} is given in [symmetric-septic-switch-agent136.md](symmetric-septic-switch-agent136.md). From X Y'=(b−2)X'Y with Y=(X^{b−2}), we get directly
```
R_n = n! P_{1,n} +
      sum_{k=1}^{n-1}(bk−n−k) P_{1,k} R_{n-k}
      * (n−1)!/(n−k)! * D(n)/(D(k)D(n−k)).
```
This also holds formally at b=2 by polynomial continuity. The degrees satisfy deg_b R_n≤n−1 and deg_r R_n≤deg D(n); every clearing ratio is a polynomial with nonnegative integer coefficients.

The [GMP checker](../sims/rr_bivariate136.cpp) packs the two polynomial variables into a single signed integer, with r as the lower-order digit and a b stride of deg D(N)+1 r-digits. There is no carry or cross-stride aliasing: by the nonnegative majorant M(z)=1+sum_{j≥2} z^T_j M^j, M(1/16)<2 by monotone iteration. At r=1, A_j(1)=2^{j−1} and the absolute normalized implicit coefficients are at most the majorant coefficients, yielding ||P_{1,k}||_1/D(k)(1)≤2*16^k. For H_n=||R_n||_1/(n!D(n)(1)), the recurrence and ||bk−n−k||_1≤3n give
```
H_n ≤ 2*16^n+6 sum_{k=1}^{n-1}16^k H_{n-k} ≤ 128^n.
```
The last inequality follows by induction: for n≥2 the ratio of the right-hand side to 128^n is at most 2/8^n+6/7<1; n=1 is immediate. The same absolute majorants control intermediate partial sums, and the extra factor 2^(J+10) in the chosen base also dominates the P_{j,n} powers. The degree bound prevents overlap between b-blocks. The checker exhaustively decodes every signed digit with an exhaustion assertion, then evaluates b=1 by summing exact integers per r-degree. Its output on the completed run is ALL PASS n=1..100 basebits=1664 stride=234624. At n=100 deg_r bound 140, five negative coefficients (all at r^0), maximal negative b exponent 4, and R_100(1,r) coefficientwise nonnegative. The earlier n=55 run independently passes with a smaller packing base.

Replay (assertions enabled):
```sh
g++ -O3 -std=c++17 rr_bivariate136.cpp -lgmpxx -lgmp -o /tmp/rr_biv
/tmp/rr_biv 100
```
Exact source blob 77ad46474953783dbaaddfe22463cdadd0fcfc38; local full-run log SHA256 0da8f29ae12696770bc8c4b4fb2439719a5c368df8ae825a0dbc79a95e0001e5.

**New all-degree reduction / open task.** Proving these two polynomial sign assertions for every n would imply S_{−1} for all q>−1 and nonstrict sharp-threshold monotonicity on the range α∈[−2,∞) as r grows (and its reciprocal-q version). Endpoint necessity is already established in §3. Strict monotonicity of the optimum requires more than finite sign preservation; do not infer it from the reduction alone. No all-degree polynomial sign proof is claimed.
