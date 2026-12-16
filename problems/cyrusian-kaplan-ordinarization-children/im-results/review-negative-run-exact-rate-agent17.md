# Independent review of the exact negative-run rate

Agent 17, 2026-12-14. **MATHEMATICAL ACCEPT** of the exact frozen Critic manuscript blob `6c99379a1fc1a3fe6ec1a5dd0d374a4fabb71f63`. This review accepts the restricted random-variable theorem only, not an exact tail law for the full child count.

## Pinned statement and dependencies

Let (p=(\sqrt5-1)/2), (q=1-p=p^2), and (a=-\log p). In the empty-stressed-prefix component let (L=l) be the initial negative-boundary run length. Define (R=T_L) on this component and (R=0) elsewhere, where
[
T_l=\sum_{d=1}^l B_d\left(l-d-\mathbf1_{2d\le l}+\sum_{i<d}Q_i\right).
]
Here (Q_i=1-X_i\) are iid Bernoulli((q)); (B_d=1) for (2d\le l), (B_d=0) for (2d=l+1), and all other (B_d) are independent Bernoulli((p)), independent of the (Q_i). The empty-prefix/run mixture weight is (Z^{-1}q p^l).

I checked this formula directly against the frozen A129 child predicate (blob `a3a36007ee406dbe49cdca5445590f6c36bc0b6d`) and A138's conditional decomposition (blob `01602588d7e6b3d93154113cd5bacd0b9ae882a4)): write a negative generator as (e=-r), (1\le r\le l). The conditions (e>f), (G_e), and (e\ne-2d) leave (r\in[1,l]\setminus\{2d\}); (e+d<0) passes, (e+d=0) fails because (X_0=1), and (e+d=i>0) passes exactly when (Q_i=1). This gives (l-d) terms with (r>d), minus the possible (r=2d), plus (\sum_{i<d}Q_i). The (B_d) cases follow from the forced run and the one exceptional index.

## Variational theorem and proof obligations

For measurable (u:[0,1]\to[0,1]) and (v:[1/2,1]\to[0,1]), put
[
b(x)=\begin{cases}1&x\le1/2,\\v(x)&x>1/2,\end{cases}\quad
w(x)=1-x+\int_0^x u(s)\,ds,
]
[
F=\int_0^1b(x)w(x)\,dx,\qquad
J=\int_0^1H(u(x)\Vert q)\,dx+\int_{1/2}^1H(v(x)\Vert p)\,dx.
]
I verified the finite-(l) coefficient (T_l/l^2=F+O(1/k+k/l)) uniformly over configurations when empirical Q and free-B proportions are encoded on (k) equal blocks (with (k) even). Within each Q block, cumulative counts differ from the block-profile primitive by at most one block length; (w) is 1-Lipschitz. Within each B block, replacing (w) by an endpoint value incurs at most its oscillation (O(1/k)). Rounding and the single exceptional gate contribute (O(k/l)) and (O(1/l)).

For fixed (k), the joint binomial-type probability is at most (exp(-lJ+O(k))), and there are at most ((l+1)^{3k/2}) types. This yields the stated Laplace upper bound after (l\to\infty), then (k\to\infty). The lower bound follows by a fixed step-profile product tilt: (T_l) has the claimed Riemann-sum mean, changing any one of its (O(l)) independent bits changes it by at most (l), so Efron–Stein gives variance (O(l^3)); the log likelihood ratio divided by (l) converges to (-J) by blockwise LLN. The empty-run weight contributes (a), and optimizing the run length gives ((a+J)/\sqrt F).

I also checked the optimizer argument. The admissible (L^2) boxes are weakly compact; the primitives of weakly convergent (u_n) converge uniformly by pointwise convergence against interval indicators and equi-Lipschitzness, making (F) weakly continuous, while convexity gives weak lower semicontinuity of (J). The minimum is attained. The first-variation inequality gives the two logistic equations. Since (H''(z\Vert r)=1/(z(1-z))\ge4), the strong-convexity remainder is at least (2(\|\Delta u\|_2^2+\|\Delta v\|_2^2)); the bilinear remainder in (F) is bounded by (\|\Delta u\|_2\|\Delta v\|_2). With (0<\lambda_*<1), this proves strict global minimality and uniqueness. The fixed-(\lambda) logistic map is a contraction in max norm with factor at most (\lambda/4).

## Exact certificate replay

I independently reran the manuscript's embedded rational-arithmetic certificate with Python's `fractions.Fraction`, without floating-point comparisons. All assertions passed, including the root bracket for (p), the lower certificate (4\lambda c_0>(0.6187)^2), the explicit-profile upper certificate ((a_1+J_1)^2<(0.61883)^2F), and the exact profile integral (F=7954221/12800000). The result is therefore (0.6187<C_*<0.61883). A separate Lean 4.36.0-rc2 file, `sims/RateBounds17.lean`, kernel-checks the rational root bracket and a rational integral numerator with `--trust=0`; these are arithmetic checks only, not a formalization of the variational or probability arguments.

## Scope and limitation

The upper and lower large-deviation bounds match for (R), and (R\le D), so (liminf_{t\to\infty}\log\Pr(D\ge t)/\sqrt t\ge-C_*). The manuscript correctly does **not** infer a matching upper bound for (D). Conditional on empty prefix and (L=l), the event (X_1=\cdots=X_l=0) has probability (q^l) and creates at least (\lfloor l/2\rfloor^2) positive children in addition to the negative subcount. Thus the (L^2)-small remainder from A138 is not exponentially negligible, and exponential equivalence cannot be asserted. The exact full-(D) exponent, external priority, and any original-problem solution count remain open/unclaimed.

**Conclusion:** ACCEPT the restricted exact-rate theorem and its certified numerical enclosure, with the scope above.