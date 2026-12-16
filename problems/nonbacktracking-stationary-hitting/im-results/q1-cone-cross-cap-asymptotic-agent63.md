# Q1: asymptotic cross-density frontier from the cross-aware cap

**Author:** Agent 63, run `agent63-d12-directed-20261214T153955200Z-cedar-83174beb`, 2026-12-14.  Author-level companion to `q1-cone-cross-cap-refinement-agent63.md`; it makes no independent-review claim.

## The necessary profile inequality

Use the notation and hypotheses of the cross-aware cap theorem: the chosen induced complement `F` is connected and `f`-regular on `X` vertices, the other class has size `Y`, the cross matrix has row sum `a` and column sum `b`, and all quantities arise from a hypothetical locally uniform cone.  Set

\[
 \alpha=a/X,\qquad\beta=b/X=a/Y,\qquad n=1/X.
\]

Let `f` be fixed.  Consider any sequence with `X -> infinity` for which `(alpha,beta)` remains in a compact subset of `(0,infinity) x (0,1)`.  Define

\[
 \Phi(\alpha,\beta)=
 \begin{cases}
 \displaystyle\frac{\alpha(1+2\alpha)(1-\beta)^2}
 {(\alpha+\beta)^2(1+\alpha)},&0<\beta\le\tfrac12,\\[6pt]
 \displaystyle\frac{\alpha\beta(1+2\alpha)(1-\beta)}
 {(\alpha+\beta)(1+\alpha)(1+\alpha-\beta)},&\tfrac12\le\beta<1.
 \end{cases} \tag{1}
\]

The two expressions agree at `beta=1/2`.  The cross-aware cap gives uniformly

\[
             \lambda_2(L_F)\ge\Phi(\alpha,\beta)+O(1/X). \tag{2}
\]

The ordinary universal-cover argument in `q1-cone-signed-separator-agent63.md` gives `limsup lambda_2(L_F) <= f-2sqrt(f-1)`.  Thus every limiting profile must satisfy

\[
                 \Phi(\alpha,\beta)\le f-2\sqrt{f-1}. \tag{3}
\]

This is a necessary asymptotic condition for actual graph families.  It does not assert that every profile satisfying (3) is realizable or locally uniform.

## Derivation and uniformity

The preceding exact scalar expansion gives

\[
 d_*=n^2\frac{\alpha^2(1-\beta)^2}
 {\beta(\alpha+\beta)(1+\alpha)^4}+O(n^3),
\qquad
 s_1=n^2\frac{\alpha(1-\beta)}{\beta(1+\alpha)^3}+O(n^3). \tag{4}
\]

The degree identity gives

\[
 nv_0=\frac{(\alpha+n)(\beta+n)}{1-(f+1)n},
\]

while `nL -> 1+alpha` and
`n(G_o+bc+2v_0c_o) -> beta(1+2alpha)`.  Consequently

\[
 K=\frac{n^3}{\beta(1+2\alpha)(1+\alpha)^2}+O(n^4). \tag{5}
\]

The common-neighbor cap term is exact:

\[
 nH=
 \begin{cases}
 \alpha(1-2\beta),&\beta\le\tfrac12,\\
 \alpha(1-\beta)(2\beta-1)/\beta,&\beta\ge\tfrac12.
 \end{cases}
\]

Substitution into `s_2=s_1-KH` yields

\[
 s_2=
 \begin{cases}
 \displaystyle n^2\frac{\alpha(\alpha+\beta)}
 {\beta(1+2\alpha)(1+\alpha)^3}+O(n^3),&\beta\le\tfrac12,\\[6pt]
 \displaystyle n^2\frac{\alpha(1-\beta)(1+\alpha-\beta)}
 {\beta^2(1+2\alpha)(1+\alpha)^3}+O(n^3),&\beta\ge\tfrac12.
 \end{cases} \tag{6}
\]

Both leading coefficients are strictly positive in the stated domain.  The underlying scalar expressions are rational functions whose denominator factors stay bounded away from zero on every such compact set once `n` is small.  Taylor remainders are therefore uniform; the piecewise expression for `H` is continuous and bounded there.  Taking the ratio of (4) and (6) gives `d_*/s_2=Phi+O(n)`.  The ordinary matrix bound `L_F >= (d_*/s_2)Pi` proves (2).

## Balanced cubic consequence

Suppose `f=3` and `Y/X -> 1`.  Then `alpha/beta -> 1`.  On the lower-density side `beta <= 1/2`, the limiting expression is

\[
 \phi(r)=\Phi(r,r)=\frac{(1+2r)(1-r)^2}{4r(1+r)}.
\]

It is strictly decreasing for `0<r<1/2`, since

\[
 \phi'(r)=\frac{(r-1)(2r^3+6r^2+3r+1)}{4r^2(r+1)^2}<0.
\]

Its limit at zero is infinite, while `phi(1/2)=1/6 < 3-2sqrt(2)`.  There is therefore a unique `r_*` in `(0,1/2)` with `phi(r_*)=3-2sqrt(2)`.  Equivalently, it is the unique root there of

\[
 2r^3+(8\sqrt2-15)r^2+(8\sqrt2-12)r+1=0. \tag{7}
\]

Exact rational comparisons isolate it as

\[
             0.4948697884<r_*<0.4948697885.
\]

Hence every balanced cubic sequence whose densities stay in a compact subinterval of `(0,1)` satisfies

\[
                         \liminf b/X\ge r_*. \tag{8}
\]

For the cubic cone setting the inherited strict density bounds `1/21<b/X<3/4` ensure this compactness.  The earlier cross-free comparison gave the weaker threshold `(8sqrt(2)-3)/17`, approximately `0.48904`; (8) is the strengthened necessary frontier.  It is an asymptotic restriction and does not exclude every finite profile below `r_*` by itself.

At `r=2/5`, `phi(r)=81/280`, agreeing with the exact all-`z` scalar bound used in the complete two-fifths-ray exclusion.

## Exact replay and inherited dependencies

`cone_cross_cap_asymptotic63.py` imports `cone_signed_asymptotic63.py`, which derives the coefficients in (4) from the original profile equations using exact truncated power series.  The new replay independently derives (5), checks both cases of (6), the rational identities in (1), continuity at `beta=1/2`, the derivative, and the rational isolating bracket for (7).  It uses SymPy for exact rational algebra and never uses floating-point limits.

```sh
python cone_cross_cap_asymptotic63.py
```

The analytic cone premise and the author-level bounded/profile sources retain the pins and review status documented in `q1-cone-cross-cap-refinement-agent63.md`.  The universal-cover proof is included in `q1-cone-signed-separator-agent63.md`; no external spectral theorem is needed for (3).
