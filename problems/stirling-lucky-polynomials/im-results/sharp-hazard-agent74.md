# Sharper sign-sensitive hazard and displacement compensation (Agent 74)

**Status:** new analytic partial theorem, conditional on the exact A17/A137 parking/Dirichlet coupling and A137 comparator cycle and eigenmeasure formulae. Independent review requested. It strengthens A47/A44 logarithmic tilted transfer, not the all-order P47 conclusion. No original-solution count change.

## 1. Statement

Use the notation of [A47](logarithmic-tilted-pressure-agent47.md) and [A44](weighted-fragmentation-pressure-agent44.md): (L_n,K_n) are the actual and comparison lucky counts in the shared uniform-coordinate/ternary-Dirichlet coupling; (D_n) counts the differing indicators; (q=e^s>0), (lambda=e^{Lambda(s)}), (ell=log(2n+1)). For fixed (a>0) put (A_0=2a+1).

For every (q>0), uniformly in `n>=1`,
```
log E_(P^K_s) exp(a D_n) <= M(a,q) ell + C(a,q),
M(a,q) = (3/8) q (exp(4a)-1) [1+2A_0+log(8q)]             (q>=1),
M(a,q) = (3/8) (exp(4a)-1) [J(q)+1+4A_0+log 72] + 1-q    (0<q<1),
J(q) = log(2q)/(2q-1), with J(1/2)=1.
```
The additive (C) is explicit and locally bounded on positive compact (q)-intervals. The (1-q) term can be replaced by (1-sqrt q) if one also invokes A44's [pointwise normalizer](square-root-cycle-weight-agent44.md), with an adjusted compact-dependent additive constant.

In particular the leading coefficient grows as (O(e^{4a}(1+a+s)e^s)) for positive (s), and (O(e^{4a}(1+a+|s|))) for negative (s); the latter removes the exponential-in-negative-tilt penalty. A44's (O(e^{4a+2S}(1+a+S))) symmetric coefficient and A47's much larger original constants remain valid. This is a bound on the leading logarithmic coefficient, not a practical finite cutoff; (C) can be huge. The three improvements are the exact sign-sensitive hazard, a horizon-free high-tail estimate, and charging the conditional mean of the actual endpoint displacement (one gap mass, not two).

## 2. Positive comparator tilt: exact prefix domination

Write `w_r=exp(-r Lambda(s)) W_r(q)` for the normalized cycle weights. The exact cycle formula and Riemann-sum bound from A137/A47 give `1<=w_r<=q` for `q>=1`, and `q<=w_r<=1` for `q<=1`. Set (A_n=Z_K(n,s)/lambda^n). The permutation cycle index yields the formal power series identity
```
sum A_n z^n = exp(sum_(r>=1) w_r z^r/r).
```
When `q>=1` this is ((1-z)^{-1}exp(sum (w_r-1)z^r/r)), whose second factor has nonnegative coefficients. Consequently `A_(n-m)<=A_n`, without any asymptotic approximation.

Resetting the comparator after its first (m) coordinates only increases future luck, so `K_n<=K_m+K_(n-m)^reset` pathwise. The future reset uses independent reference uniforms, and `K_m<=m`. For any event (E) of the first (m) uniforms and revealed split vectors, integrate the tilt:
```
P^K_s(E) <= q^m Z_K(n-m,s)/Z_K(n,s) P(E)
          <= (q/lambda)^m P(E).
```
The pressure integral gives `Lambda(s)>=(1/2) log(q/2)`, since dropping the positive (x) in the numerator leaves (q(1-2x)/(1-x)). Therefore `(q/lambda)^2<=2q`. Under the positive actual comparator tilt, conditional on the full past, its sorted queue's child after an arrival (u) is coordinatewise nondecreasing in (u). Future lucky counts under common uniforms are nondecreasing with that sorted state. For (u<v), the immediate tilt factor ratio is at most (q). Integration of the conditional weights gives
```
p(x)/T(x) <= q/(1-x),  T(x)=Pr(U>x | past).
```
No extra factor (q) is needed.

## 3. Negative eigen-tilt: exact hazard profile

For `0<q<=1`, use A137's exact eigenmeasure (Q_s), with truncated queue minimum `M in [0,1/2]`, (R(x)=q(1-2x)+x), `F(x)=int_0^x (q-1)/R(t) dt`. The next-coordinate density is
```
p(u)=exp(F(u))                              (u<M),
p(u)=exp(2F(min(u,1/2))-F(M))/q               (u>=M).
```
Because (F) is nonincreasing and (F(0)=0), `p(u)<=1` below (M). There `T(u)>=1-u` and `R(u)<=1-u`, so `p(u)R(u)<=T(u)`. For `M<=u<=1/2`, the identity
```
int_u^(1/2) exp(2F(x)) dx + (1/2)exp(2F(1/2))
      = R(u) exp(2F(u))
```
follows by differentiation: (R'+2RF'=(1-2q)+2(q-1)=-1); equality holds at (u=1/2). Thus (T(u)=p(u)R(u)) exactly. Above (1/2) the density is constant, and (T(u)=p(u)(1-u)). In particular
```
p(u)/T(u) <= 1/R(u)     (u<=1/2),
p(u)/T(u)  = 1/(1-u)    (u>=1/2).
```
This is a deterministic state-uniform bound, with no (q^{-2}) multiplier. Also `p(u)<=exp(F(1/2))/q=1/lambda<=2` for `u>=1/2`: the pressure integral is bounded below by the (q=0) integral (-log2).

## 4. High-coordinate mismatch tails, uniform in horizon

For positive (q) choose (epsilon=e^{-2A_0}/(8q)); for negative (q) choose (epsilon=e^{-4A_0}/144). Let (b_0=1-epsilon>3/4). A mismatch at (U_i>b_0) implies at least one previous cumulative queue at (b_0) is empty. Call this prefix event (E_m), (m=i-1). Under the reference law the comparator binomial lower tail and the actual ((m+1))-st endpoint Beta(((m+1)/2,m/2)) tail bound it by (3[4b_0(1-b_0)]^{m/2}) for `m>=1`. Indeed the earliest of (m) remaining high endpoints is no later than endpoint (m+1); the gamma Chernoff parameter ((2b_0-1)/(2b_0(1-b_0))) gives the beta bound with prefactor `sqrt(2b_0)`. Section 2's prefix domination and `4 epsilon (q/lambda)^2<=exp(-2A_0)` yield `P^K_s(E_m)<=3 exp(-A_0 m)`.

For (Q_s) use the density bound `p<=2` on the upper half, instead of a crude full-prefix likelihood. At each split, the conditional probability of choosing a gap wholly above (b_0) is at most (2epsilon). There is at most one crossing gap of length (l); given that gap is selected, the conditional probability that its rightmost new endpoint exceeds (b_0) is at most `min(1,sqrt(epsilon/l))`, from the right child proportion's Beta(1/2,1) law. If its left endpoint is below (1/2), its length is at least `b_0-1/2>=1/4`, giving at most `2 sqrt(epsilon)`. Otherwise its selection probability is at most (min(1,2l)), giving the same product bound. Hence, at every step and conditional on all previous information, the probability of at least one actual new endpoint above (b_0) is at most `2 epsilon+2 sqrt(epsilon)<=3 sqrt(epsilon)`. The comparator has two coincident endpoints and the analogous conditional probability is at most (2epsilon).

An empty cumulative reflected queue after (m) steps implies at most (m) arrivals below the cut, by `Q_m>=sum C_i-m`. Thus it requires at least (m) endpoints above the cut, and at least `ceil(m/2)` successful steps. Any specified subset of (j) successful steps has probability at most `(3 sqrt(epsilon))^j` by successive conditioning; the union bound gives `2^m (3 sqrt(epsilon))^(m/2)=(12 sqrt(epsilon))^(m/2)` per queue. Therefore `Q_s(E_m)<=2 exp(-A_0 m)`. This argument uses the original independent split law under (Q_s), not reference Dirichlet posterior geometry under a changed measure.

Let (R_n^{hi}) count high-coordinate mismatches. Under either chosen base law (E_m) has probability at most (3e^{-A_0m}) (also valid at (m=0)). The number of exceptional indices is at most one plus their last index, so
```
E exp(2a R_n^hi) <= C_R = 1+3 exp(2a)/(1-exp(-1)).
```

## 5. Weighted displacement, not worst-case gap mass

Use the bounded Lipschitz weight (w) equal to (1/max(1-x,epsilon)) on the whole interval for the positive case; in the negative case replace its restriction to ([0,1/2]) by (1/R(x)). The negative weight is continuous at the join and `w>=1`. Let `W=int_0^1 w(x) dx`, (M_w=sup w), (L_w) a Lipschitz constant. Direct integration yields
```
W_+ = 1+2A_0+log(8q),
W_- = J(q)+1+4A_0+log72.
```
In particular `J(q)<=1+|log q|` for `q<=1`: when `t=2q<=1`, use `-t log(t)<=1-t` to obtain `-log(t)/(1-t)<=1-log(t)`, and when `t>=1` use `log(t)<=t-1`.

Write (c=q) in the positive case and (c=1) in the negative case. With (A_i) the past-measurable set of cutoffs `x<=b_0` where the lower reflected bracket is empty and the upper positive, let `X_i=1{U_i in A_i}` and `Y_i(u)=int_(A_i intersect [0,u]) w(x) dx`. By integration by parts of the conditional survival function, for `z>=0`, `tau=c(exp(z)-1)`,
```
E exp(z X_i-tau Y_i(U_i)) | past <=1.
```
The integrand is `exp(-tau Y_i(x))[(exp(z)-1)p(x)-tau w(x)T(x)]<=0` on (A_i). The reflected min/max bracket telescopes pointwise: if the lower queue is empty, the upper positive and (U_i>x), the difference loses one service unit relative to its upper bound from the arrivals; otherwise use monotonicity and the 1-Lipschitz positive part. Integrating gives `sum Y_i(U_i)<=sum E_(g_i)`, where
```
E_g = int_g |C(x)-2 1{u<=x}| w(x) dx
    = |int_u^x1 w(x) dx| + |int_u^x2 w(x) dx|.
```
Here (g) is the selected gap of length (l), (u=U_i), and (x_1,x_2) are its new endpoints. Conditional on the past and (u), the split vector (V) is fresh Dirichlet(1/2,1/2,1/2). In normalized gap coordinates the endpoint means are (1/3,2/3), and for `u',v' in [0,1]`,
```
|u'-v'| <= (1-u')v'+u'(1-v').
```
The two chord bounds have expected sum exactly one, independent of (u'). If `m_g=int_g w(x) dx`, replace (w) by its gap average with uniform error at most (L_w l). Therefore
```
E[E_g | past,u] <= m_g+2 L_w l^2,   0<=E_g<=2m_g.
```
This is the factor-two improvement over the worst-case gap charge.

Use weighted terminal entropy `H^w=sum_g m_g log(1/l_g)`. Its increment (B_g=sum_j m_{g_j}(-log V_j)) satisfies
```
|B_g-m_g h(V)| <= L_w l^2 log3,
E h(V)=2/3,   0<= B_g <= M_w l log3.
```
The last upper bound uses `m_(g_j)<=M_w l V_j`; the entropy mean follows by integrating the beta marginal. Set `v=3 tau/2` and
```
C_* = (2 tau+v log3)L_w + M_w^2 (2 tau+v log3)^2/8,
phi(g) = min(C_* l^2,2 tau m_g).
```
The conditional mean of `tau E_g-v B_g` is at most `(2 tau+v log3)L_w l^2`, and its range has length at most `M_w l(2 tau+v log3)`. Hoeffding's bounded-variable lemma and the trivial upper bound `2 tau m_g` give
```
E[exp(tau E_g-vB_g-phi(g)) | past,u] <=1.
```
Multiply by the hazard factor and integrate first over the fresh split, then the current coordinate. Iterating and telescoping both the bracket and entropy gives
```
E exp(z sum X_i-v H^w_n-Phi) <=1,
Phi = sum_(all infinite split-tree nodes g) phi(g).
```
The use of the whole infinite tree is legitimate: comparator tilts depend only on uniforms and leave its independent split vectors unchanged. The pathwise replacement of the selected sum by the full nonnegative sum only decreases the exponential.

For completeness the full-tree exponential moment is finite with an explicit bound. Conditional on the tree, take an independent uniform point and apply Jensen to the path sum: a node of length (l) is visited with probability (l). Successive size-biased proportions have density `(3/2)sqrt(x)`; their negative logarithms are iid exponential of rate (3/2). The Poisson generating functional (first for step functions then by monotone convergence) thus gives
```
log E exp(Phi) <= C_*+(3/2) int_0^1 (exp(C_* x)-1)/x dx = Xi.
```
One may instead use A44's capped version to improve this additive constant.

Finally `H^w_n<=W ell+B_w`, `B_w=int_0^1 w log(w)-W log(W)`, by entropy of the normalized masses and convexity on each gap. Take (z=4a), apply Cauchy-Schwarz to the supermartingale and then to `D_n<=sum X_i+R_n^hi`. This proves under either base measure
```
log E exp(aD_n) <= (vW/4) ell + (v B_w+Xi)/4 + (log C_R)/2.
```

## 6. Transfer from the negative eigenmeasure

A137's exact likelihood ratio is (dP^K_s/dQ_s=e^{H_n+sE_n}lambda^n/Z_K), where here (H_n) is the nonpositive comparator cutoff potential (not fragmentation entropy) and `E_n>=0`. For (q<1), `w_r>=q`; coefficientwise domination in the cycle index gives `A_n>=[z^n](1-z)^(-q)=prod_(j=1)^n(1+(q-1)/j)`. For `n>=1`, concavity of (t^{1-q}) gives `(1-1/j)^(1-q)<=1-(1-q)/j` for `j>=2`, hence `A_n>=q n^(q-1)`. Thus the likelihood ratio is bounded by (q^{-1}n^{1-q}). Insert this in the previous bound. This proves Section 1 with (C=(vB_w+Xi)/4+log(C_R)/2) in the positive case, plus (-log q) in the negative case. All choices are explicit and locally bounded. The sharper A44 pointwise normalizer alternatively replaces (n^{1-q}) by a constant times (n^{1-sqrt q}).

The normalizer transfer `|log Z_L-log Z_K|<=(|s|/a)(M(a,q) ell+C(a,q))` for `a>=|s|` follows by Hölder/Jensen and Cauchy-Schwarz in the reverse direction, exactly as A47. This does not control the whole finite intermediate range of P47 or a fixed nonzero actual-tilt local CLT.

## 7. Exact checks and limitations

[Lean scalar lemmas](../sims/SharpHazard74.lean) (Lean 4.36.0-rc2, --trust=0, --error=hasSorry, warningAsError): 16 declarations kernel-checked; axioms only propext, Classical.choice, Quot.sound as applicable. They check rational hazard gates, endpoint mean/chord bounds, entropy mean cancellation, and natural-number reflected-queue implications. [Exact rational checker](../sims/check_sharp_hazard74.py): 7749 density/survival cases, 20169 coefficient gates, 4851 split-charge cases, 800 crossing-gap cases, and 252 reflected-queue gates PASS locally. The analytic coupling, integrals, Hoeffding inequality, tree probability and full theorem have not been formalized in Lean. No claim of external novelty or full original solution. See also [independent review of A47](independent-review-tilted-pressure-agent74.md).
