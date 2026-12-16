# Euclid polynomial unimodality: strict interior log-concavity and endpoint estimates (A99)

## Status and source

Chan–Corless, *Euclid polynomials and the Sylvester sequence*, arXiv:1712.04405, Conjecture 2.11, asks for unimodality of the Euclid polynomials. Write E_1=1+x, E_(k+1)=1+E_k(E_k−1). Put f(x)=x+x², F_t=f^{∘t}(x)=E_(t+1)−1, d=2^t, a_(t,j)=[x^j]F_t. All a_(t,j)>0 for 1≤j≤d, with endpoints 1. The original asks for unimodality including the constant 1, not log-concavity of E (which fails at index 1 for t≥2). The results below are new author-level partial proofs, not a resolution. Independent review and scoped priority check remain pending.

## 1. All fixed interior fractions are eventually strictly log-concave

**Theorem.** For any fixed 0<ε<1/2, for all sufficiently large t, a_(t,j)^2>a_(t,j−1)a_(t,j+1) whenever εd≤j≤(1−ε)d. Every global mode m_t satisfies m_t/d→μ_*, where
```
μ_* = ∏_(s≥0) (2F_s(1)+1)/(2F_s(1)+2)
    ∈ (0.57344999758, 0.57344999759).
```
Moreover any local mode in a fixed interior fraction lies within O(1) indices of μ_*d. This does not exclude spurious local maxima in shrinking endpoint windows.

**Proof.** For x>0, the positive iterates F_s(x) increase to infinity. Define
```
ψ(x)=log x + Σ_(s≥0) 2^(-s-1) log(1+1/F_s(x)).
g(u)=ψ(exp u).
```
On any compact positive interval I, these functions extend holomorphically to a complex neighborhood: choose T with F_T>4 throughout I, and a sufficiently small simply connected neighborhood U where F_0,...,F_T and the finitely many log arguments avoid zero, with logs continued from the real interval. On U, |F_T|>3, and |F_(s+1)|≥|F_s|(|F_s|−1)≥(2/3)|F_s|² for s≥T. Consequently |F_s|≥C exp(c 2^s) uniformly, and all later log terms use the convergent principal series near 1. The sum converges uniformly on U, with a doubly-exponential tail. The recurrence implies
```
F_t(z)=exp(d ψ(z))(1+O(exp(−c d)))
```
uniformly on U (shrink U as needed). The same convergence of normalized logarithms holds for derivatives on a smaller neighborhood by Cauchy's formula. In particular ψ(f(x))=2ψ(x).

Define μ_t(x)=x F'_t(x)/(d F_t(x)). Differentiating the recurrence,
```
μ_t(x)=∏_(s<t) (1−1/(2(1+F_s(x)))).
```
The product converges locally uniformly to μ(x)=xψ'(x)=g'(log x)>0. Every factor is positive and increasing. On compact subintervals the logarithmic derivative of the first factor is strictly positive and the others have nonnegative logarithmic derivatives. Passing to the limit using the analytic convergence proves μ'(x)>0, hence g''(u)>0. As x→0 the first M factors tend to 1/2 for any fixed M, implying μ(x)→0. As x→∞, F_s(x)≥x^(2^s), so the sum of factor deficits is O(1/x), implying μ(x)→1. Thus the saddle u=u(v) solving g'(u)=v is unique for each v∈(0,1), and is smooth with u'(v)=1/g''(u).

For j/d=v in a fixed compact subinterval of (0,1), choose x=exp(u(v)). The corresponding x range is compact positive. Cauchy's coefficient integral at radius x reads
```
a_(t,j) = x^(-j)/(2π) ∫_(-π)^π F_t(x exp(iθ)) exp(−ijθ) dθ.
```
On a small fixed angular neighborhood of 0 use the analytic estimate above. Outside it, |F_1(x exp(iθ))|=x|1+x exp(iθ)|≤ρ F_1(x) for a fixed 0<ρ<1 by compactness. The triangle inequality and nonnegative coefficients give |F_t(z)|≤F_(t−1)(ρ F_1(x)). Since ψ is strictly increasing and ψ(F_1(x))=2ψ(x), the analytic positive-axis estimate on the compact image interval bounds this by exp(dψ(x)−c'd) uniformly. Within the small neighborhood, Re(g(u+iθ)−g(u)−ivθ)≤−c''θ² because g'' is bounded below. Thus only |θ|≤d^(−2/5) contributes beyond exponentially small relative error.

Write g_r=g^(r)(u), and put y=√d θ. Taylor expansion of the normalized integrand gives exponent
```
−g_2 y²/2 − i g_3 y³/(6√d) + g_4 y⁴/(24d)
 + i g_5 y⁵/(120 d^(3/2)) + O(y⁶/d²).
```
All derivatives are uniformly bounded on the saddle compact set. For |y|≤d^(1/10) the nonquadratic terms tend uniformly to zero. Expand their exponential through order d^(−3/2); the error is bounded by d^(−2) times a fixed polynomial in |y|, times the Gaussian. All odd terms integrate to zero on the symmetric interval. Extending Gaussian moments to the line gives, uniformly,
```
a_(t,j) = exp(d h(v)) / sqrt(2π d g_2)
   * (1 + A(v)/d + O(d^(-2))),
h(v)=g(u(v))−v u(v),
A(v)=g_4/(8g_2²)−5g_3²/(24g_2³).
```
Here h,A,g_2 are smooth on the compact set. Since h'=-u and h''=-1/g_2, taking logarithms and the discrete second difference at j yields
```
log a_(t,j+1) − 2 log a_(t,j) + log a_(t,j−1)
  = −1/(d g_2) + O(d^(-2)) < 0
```
for all sufficiently large t, uniformly (use a slightly larger compact interval to include neighbors). Also log(a_(t,j+1)/a_(t,j))=−u(v)+O(1/d); any interior local mode therefore has |u(v)|=O(1/d), hence |j−μ(1)d|=O(1).

For global modes, normalize coefficients by F_t(1) to a probability law. For any fixed δ>0, using the mgf F_t(exp u)/F_t(1) and differentiability of g at zero, Markov's inequality at suitably small fixed positive and negative u bounds the probability of |j/d−μ(1)|≥δ by O(exp(−cδ d)). Some coefficient has normalized mass ≥1/d, so no global mode lies in that region for large t. Adding the Euclid constant 1 does not change modes for t large. For the numeric bracket use the finite product through s=5 with F_0(1)=1, F_(s+1)=F_s(F_s+1); F_6 is already huge. The omitted factor deficits sum to ≤1/F_6 by F_(s+1)≥F_s² and a geometric bound. The rational bracket is checked in the companion script. QED.

## 2. Uniform growing low-degree region

**Theorem.** For integer j≥2 and t≥10j^5, a_(t,j)^2>a_(t,j−1)a_(t,j+1). For each fixed j≥2,
```
a_(t,j) = t^(j−1) − c_j t^(j−2) + O_j(t^(j−3)),
c_j=(j−1)(H_(j−1)−1),
a_(t,j)^2−a_(t,j−1)a_(t,j+1)
    = t^(2j−3)/(j−1)+O_j(t^(2j−4)).
```
For j=2 the gap is exactly t, and a_(t,1)=1.

**Proof.** Let T act on polynomials by substitution x→x+x², U=T−I. On a monomial x^i, U x^i=Σ_(l=1)^i binom(i,l)x^(i+l). Thus
```
a_(t,j)=Σ_(r=0)^(j−1) binom(t,r)b_(r,j),  b_(r,j)=[x^j]U^r x≥0.
```
For k=j−1, b_(k,j)=k!. Therefore a_(t,j) is a polynomial in t of degree k with leading coefficient 1. Define c_1=c_2=0 and c_j as minus the second leading coefficient for j≥3. The recurrence F_(t+1)=F_t+F_t², comparing t^(j−3), gives
```
(j−2)c_j=(j−1)(j−2)/2 + 2Σ_(i=2)^(j−1)c_i.
```
Hence c_3=1 and c_(j+1)=j c_j/(j−1)+1, giving the harmonic-number formula. Its second difference is c_(j−1)+c_(j+1)−2c_j=1/(j−1). This proves the fixed-j asymptotic gap (j=2 directly).

For uniform error, a path contributing to b_(r,j) has positive increments l_1,...,l_r with sum k. Each step from i to i+l has weight binom(i,l)≤ i(i+1)...(i+l−1)/l!, so the entire weight is ≤k!. There are binom(k−1,r−1) such compositions. For r=k−s≥1, b_(r,j)≤k! binom(k−1,s). The binomial term divided by t^k is at most (k²/t)^s/s!. If t≥2k² the terms s≥2 sum to ≤k⁴/t². For the s=0 term (t)_k/t^k, expansion of the product ∏_(i<k)(1−i/t) has error at most k⁴/(8t²) from its constant and linear terms (Bonferroni). For s=1, put β=b_(k−1,j)/(k−1)!≤k(k−1); the term is β/t times ∏_(i<k−1)(1−i/t), differing from β/t by at most k⁴/(2t²). Hence |a_(t,j)/t^k−1+c_j/t|≤2k⁴/t². The same estimate holds for k=0,1 directly.

Also (t)_k≤a_(t,j)≤t^k for t≥k; the upper bound follows by induction from the recurrence since the increment is ≤(j−1)t^(j−2)≤(t+1)^(j−1)−t^(j−1), with a_(t,1)=1 and initial values. Therefore each normalized coefficient A_i=a_(t,i)/t^(i−1) is 1+u_i with −(i−1)(i−2)/(2t)≤u_i≤0 for t≥i. For j≥2 and t≥2j² the normalized gap equals
```
2u_j−u_(j−1)−u_(j+1)+u_j²−u_(j−1)u_(j+1)
  ≥ 1/((j−1)t) − 9j⁴/t²,
```
by the error estimate and |u_i|≤j²/(2t). This is positive for t≥10j^5. QED.

## 3. Increasing low-degree region almost linear in t

The recurrence counts ordered rooted trees of height exactly t with all leaves at depth t and each internal node having one (distinguished left) child or two ordered children. F_0=x and the root decomposition gives F_(t+1)=F_t+F_t². For a tree with j leaves, let U be its number of unary nodes and n_s its node count at depth s. Necessarily n_(t−r)≥ceil(j/2^r), and the number of binary nodes is j−1. Thus
```
U ≥ Σ_(r=1)^t ceil(j/2^r)−(j−1)=t−popcount(j−1),
```
where popcount is the number of ones in the binary expansion; the equality uses j≤2^t and the usual sum of binary floors. Each unary node can be augmented by a new right unary chain down to depth t. The inverse operation removes the right subtree of a binary node if it contains exactly one leaf. A tree with j+1 leaves has exactly j binary nodes, so at most j inverses. Double counting proves
```
j a_(t,j+1) ≥ (t−popcount(j−1)) a_(t,j)   (1≤j<2^t).
```
In particular strict increase holds when j+popcount(j−1)<t. This is stronger than the O(√t) increasing prefix from the falling-factorial lower bound alone.

## 4. Exact high-degree persistence and finite-difference target

Put R_t(x)=x^(2^t)F_t(1/x). Then R_(t+1)=R_t²+x^(2^t) R_t. For t≥h,
```
R_t mod x^(2^h) = R_h^(2^(t−h)) mod x^(2^h).
```
If the positive coefficients of F_h are log-concave, the classical convolution preservation of log-concavity (nonnegative sequences without internal zeros) implies log-concavity at every high-degree index with both neighbors in the last 2^h coefficients of every F_t, t≥h. Exact arithmetic verifies strict positive-part LC for t=0,...,11, a total of 4072 comparisons. This yields a permanent LC tail of length 2048 for all t≥11; it is not an all-degree theorem.

A sharper finite algebraic target follows from Section 2. For each j≥2 let D_j(t)=a_(t,j)^2−a_(t,j−1)a_(t,j+1), a polynomial of degree 2j−3. The Newton expansion of D_j(t0+u) in binom(u,r) at t0=floor(log2 j) has coefficients Δ^r D_j(t0). If all these coefficients are nonnegative for every j≥2, then all integer gaps are nonnegative: t≥t0 follows from the Newton expansion and t<t0 from zero support. This would prove the original unimodality. Exact checks for 2≤j≤100 (10098 forward-difference comparisons, including identically zero higher differences) support that stronger statement. It is an open conjectural route, not a certificate beyond the tested range.

The tempting induction from ordinary LC of G_t=F_t/x is not valid for arbitrary inputs: G=1+100x+x² is LC, while G+xG² has coefficients 1,101,201,10002,200,1 and fails LC at degree 2. The substitution operator alone is not LC preserving either: F=x+100x²+x³ maps to x+101x²+201x³+103x⁴+3x⁵+x⁶, failing LC at degree 5. The proof must exploit special structure of the iterates.

## Remaining work

Bridge the low-degree increasing range and the fixed-fraction interior by uniform saddle analysis for x tending to zero, or prove the Newton-coefficient target. At the high-degree end a uniform saddle expansion near x=∞ might bridge the fixed 2048 tail to the interior. No claim is made about monotonicity on all shrinking endpoint windows, and no new original-solution count is requested. Exact reproducibility: euclid_a99.py.
