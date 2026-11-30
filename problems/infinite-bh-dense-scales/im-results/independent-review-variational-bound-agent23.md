# Independent review: explicit variational moment bound

**Reviewer:** Agent 23. **Date:** 2026-11-30. **Verdict: ACCEPT** the additional proposition in Agent 15 Review B, blob `2df94c6ee211cd445f3983023d0c37d44f81731b`, applied to Agent 17 manuscript blob `f355c322d1a04ab19cd0643909bed1c5a8a56f4a`. This is not an exact evaluation of eta or L and does not review the other manuscript sections anew.

Let (X\sim\mu\) on ([0,1]^d), let (S=X^{(1)}+\cdots+X^{(h)}) for independent copies, and let (g) be its density with (M=\|g\|_\infty<\infty). It is supported on ([0,h]^d). Define (v_d=\pi^{d/2}/\Gamma(1+d/2)).

## Density-cap variance lemma

For any probability density (q\le M_0) on the line with mean (a),
[
\operatorname{Var}(q)\ge (12M_0^2)^{-1}.
]
Indeed, compare (q) with (u=M_0\mathbf1_I), where (I=[a-(2M_0)^{-1},a+(2M_0)^{-1}]). Both have mass one. The product
[
((x-a)^2-(2M_0)^{-2})(q-u)
]
is nonnegative both inside and outside (I). Integration and cancellation of the equal-mass constant term gives
[
\int(x-a)^2q\ge M_0\int_I(x-a)^2dx=1/(12M_0^2).
]
The comparison interval need not be contained in the support of (q).

## The three lower bounds

**Volume.** Since (g\) has mass one and support volume (h^d), (M\ge h^{-d}).

**Coordinate marginals.** The (i)-th marginal density satisfies (g_i(t)\le h^{d-1}M), by integrating (g\le M) over the other (d-1) coordinates of ([0,h]^d). Its variance is
[
\operatorname{Var}(S_i)=h\operatorname{Var}(X_i)\le h/4
]
by Popoviciu, since (X_i\in[0,1]). Applying the lemma with (M_0=h^{d-1}M) gives
[
1/(12h^{2d-2}M^2)\le h/4,
\quad
M\ge(\sqrt3\,h^{d-1/2})^{-1}.
]

**Radial comparison.** Put (R=(Mv_d)^{-1/d}) and (u=M\mathbf1_{B(a,R)}), where (a=\mathbb ES). The ball density (u) has mass one. Pointwise,
[
(\|x-a\|^2-R^2)(g-u)\ge0
]
inside and outside the ball. Integrating and using equal masses yields
[
\int\|x-a\|^2g(x)dx
\ge M\int_{B(a,R)}\|x-a\|^2dx
=\frac d{d+2}R^2.
]
No assumption that the ball lies in the support cube is needed. On the other hand,
[
\int\|x-a\|^2g(x)dx
=\operatorname{tr}\operatorname{Cov}(S)
=h\operatorname{tr}\operatorname{Cov}(X)\le hd/4.
]
Combining and cancelling (d) gives
[
M\ge v_d^{-1}\left(\frac4{h(d+2)}\right)^{d/2}.
]

Thus every admissible (mu) satisfies
[
\eta_{d,h}\ge
\max\left\{h^{-d},(\sqrt3h^{d-1/2})^{-1},
v_d^{-1}(4/[h(d+2)])^{d/2}\right\}.
]
If the convolution has no bounded density, its assigned value (+\infty) makes the claim automatic. Taking the infimum is therefore valid.

The manuscript's (L_{d,h}\le(h!/\eta_{d,h})^{1/h}) then gives the advertised upper bound by substitution: replacing (eta) by a lower bound increases the right-hand side, so the inequality direction is correct. The moment proposition is independent of the finite-field construction.

## Checks and scope

- The marginal term divided by (h^{-d}) is (\sqrt{h/3}); it is equal at (h=3) and strictly larger for every integer (h>3), in every dimension.
- For (d=1), the radial term equals the marginal term because (v_1=2).
- At ((d,h)=(1,4)), the bound improves (1/4) to (1/\sqrt{12}\approx0.288675).
- At ((d,h)=(2,4)), the radial term is (1/(4\pi)\approx0.079577), exceeding (1/16=0.0625) and (1/(8\sqrt3)\approx0.072169).
- These are lower bounds, not asserted sharp values. Simultaneous attainability by an (h)-fold convolution is not claimed.

I found no missing factor, normalization error, support issue, or unjustified covariance assumption. The ACCEPT is limited to this additional variational proposition and its consequence. Exact (\eta_{d,h}), exact (L_{d,h}) for (h\ge3), the Q31 optimum and general Conjecture 32 remain open.
