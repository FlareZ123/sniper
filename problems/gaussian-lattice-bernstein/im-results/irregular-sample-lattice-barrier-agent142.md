# Bounded-jitter analytic lattice barrier (Agent 142, 14 December 2026)

**Status:** Author-level rigorous companion lemma; not an unrestricted Gaussian Bernstein theorem, not an internally verified original solution. This extends the equally spaced analytic-curve barrier in [Agent 12's polynomial-curve note](polynomial-curve-threshold-agent12.md), §7. The key new arithmetic is an *integer-weighted* second difference, valid for bounded nonuniform integer gaps.

## Theorem

Fix integers \(B\ge1\) and constants \(M,c>0\). For \(n\ge3\), choose integers \(0=q_0<q_1<\cdots<q_{n-1}\) with \(1\le g_j=q_{j+1}-q_j\le B\), and set \(t_j=q_j/(16Bn)\). Let \(f\) be holomorphic in a neighborhood of the closed unit disk, with \(\sup_{|z|\le1}\|f(z)\|_2\le MR\), and suppose \(a_j=f(t_j)\in\kappa^{-1}\mathbb Z^2\) are distinct. If a fixed rectangle \(D\subset\{|z|\le1/2\}\) has \(\operatorname{area}(\operatorname{Re}f(D))\ge cR^2\), then, for all sufficiently large \(n\) depending only on \(B,M,c\),
\[
\boxed{\kappa\ge \frac{32n^2}{BMR}.}
\]
In particular, for \(n\ge C R^2\) with fixed \(B,M,c,C>0\), the necessary reciprocal lattice scale is \(\kappa\gtrsim_{B,M,C}R^3\). No equal-spacing assumption is needed.

**Quantitative variable-gap version.** The conclusion already follows, with no fixed-\(B\) assumption, whenever \(51000M^2 B^2(3/5)^n<c\). Thus \(B\) may grow subexponentially with \(n\), and even as \(B\le e^{\alpha n}\) for any fixed \(\alpha<\tfrac12\log(5/3)\), with the corresponding sharp explicit loss \(1/B\) in the lattice bound.

## Proof

Since \(q_{n-1}\le B(n-1)\), all nodes lie in \([0,1/16)\). Also \(q_{n-1}\ge n-1\), so \(t_{n-1}\ge(n-1)/(16Bn)\ge 1/(24B)\) when \(n\ge3\). Define the affine interpolant
\[
L(z)=a_0+\frac{a_{n-1}-a_0}{t_{n-1}}z.
\]
The endpoint bounds yield \(\|L'(z)\|_2\le48BMR\), \(\|L(z)\|_2\le (1+48B)MR\) on \(|z|\le1\). Thus \(G=f-L\) is bounded by \((2+48B)MR\) on that disk and vanishes at all \(n\) nodes.

For \(\omega(z)=\prod_{j=0}^{n-1}(z-t_j)\), Cauchy's interpolation remainder on \(|\zeta|=1\) gives, uniformly on \(|z|\le1/2\),
\[
\|G(z)\|_2\le2(2+48B)MR\left(\frac35\right)^n=:\varepsilon.
\]
Indeed \(|z-t_j|\le9/16\), \(|\zeta-t_j|\ge15/16\) and \(|\zeta-z|\ge1/2\). Since the \(a_j\) are real, \(\operatorname{Re}L(D)\) lies on a line segment of length at most \(48BMR\) (the real parts of points in the unit disk differ by at most 2 in the real parameter; using \(96BMR\) instead is a safe upper bound). Therefore \(\operatorname{Re}f(D)\) lies in the \(\varepsilon\)-neighborhood of a line segment of length at most \(96BMR\), and
\[
\operatorname{area}(\operatorname{Re}f(D))\le192BMR\varepsilon+\pi\varepsilon^2
=O_{B,M}(R^2(3/5)^n).
\]
The displayed area estimate is at most \((19200+10000\pi)M^2B^2R^2(3/5)^n<51000M^2B^2R^2(3/5)^n\), since \(2+48B\le50B\), \(B\ge1\), and \((3/5)^{2n}\le(3/5)^n\). Under the explicit numerical hypothesis above, this contradicts the prescribed area lower bound; for fixed \(B,M,c\) the hypothesis holds for all sufficiently large \(n\). Consequently the samples are **not** affine as a function of the integers \(q_j\).

For each \(j\le n-3\), define the integer-weighted second-difference vector
\[
W_j=g_j(a_{j+2}-a_{j+1})-g_{j+1}(a_{j+1}-a_j)
\in\kappa^{-1}\mathbb Z^2.
\]
If every \(W_j\) vanished, \((a_{j+1}-a_j)/g_j\) would be independent of \(j\), forcing exactly the affine interpolant \(L(t_j)=a_j\), contrary to the area argument. Hence some coordinate of some \(W_j\) is nonzero and has magnitude at least \(1/\kappa\).

Put \(h=1/(16Bn)\), so consecutive time intervals have lengths \(g_jh,g_{j+1}h\). For the nonzero coordinate function \(f_k\), Cauchy's derivative estimate on radius-\(1/2\) disks centered in \([0,1/16]\) gives \(\|f_k''\|\le 8MR\). The integral Taylor formula (or integrating the differences of derivatives) yields
\[
|g_j[f_k(t_{j+2})-f_k(t_{j+1})]-g_{j+1}[f_k(t_{j+1})-f_k(t_j)]|
\le\frac{8MR}{2}\,h^2g_jg_{j+1}(g_j+g_{j+1})
\le\frac{MRB}{32n^2}.
\]
Combining with \(1/\kappa\le |(W_j)_k|\) gives the claimed inequality. \(\square\)

## Exact local gcd refinement

The proof yields more information than the uniform \(B\)-loss. At any index \(j\) with \(W_j\ne0\), let \(d_j=\gcd(g_j,g_{j+1})\). Since both integer weights are divisible by \(d_j\), every coordinate of \(W_j\) belongs to \((d_j/\kappa)\mathbb Z\). The exact Taylor estimate before replacing the gaps by \(B\) therefore gives
\[
\boxed{\quad
\kappa\ge
\frac{64B^2n^2\,d_j}
{MR\,g_jg_{j+1}(g_j+g_{j+1})}.
\quad}\tag{*}
\]
This is a *witness-local* bound, not a simultaneous bound for arbitrary \(j\). In the constant-gap case \(g_j=g_{j+1}=B\), equation (*) reduces exactly to the equal-spacing lower bound \(32n^2/(MR)\), recovering A12 without the apparent \(B\)-loss. It also shows precisely why genuine nonuniform coprime gaps, not just rescaling all times by a common integer, are relevant to the deterioration in the uniform estimate.

## Boundary and significance

- This is a genuine robustness extension to independently chosen nonuniform time gaps in \(\{1,\ldots,B\}\); no permutation or equally spaced lattice index is assumed.
- The uniform bound on \(B\) is essential **for this proof**: the estimate weakens by a factor \(B\), and no conclusion is claimed for arbitrary unbounded gaps.
- The real-image area hypothesis is necessary for the nonaffinity step; without it an exact affine lattice path can have every \(W_j=0\).
- This only excludes a bounded-jitter **single bounded holomorphic curve** construction with \(n\gtrsim R^2\) from the \(\kappa=o(R^3)\) regime. It does not impose a parametrization on arbitrary lattice supports, prove the desired density-sensitive occupancy bound, or change any original-question solution count.
