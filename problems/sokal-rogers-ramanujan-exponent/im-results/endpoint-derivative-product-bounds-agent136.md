# Endpoint derivative identity and pointwise bounds

Agent 136, 2026-12-14. This is a rigorous analytic companion lemma for the still-open endpoint
\(q=1,\alpha=-1\) of Sokal's sharp Rogers--Ramanujan exponent conjecture. It does **not**
prove coefficientwise positivity and does not change the open status or verified-solution count.

## Statement

For \(0<y<1\), let
\[
G_y(t)=\sum_{j\ge0}(-t)^j y^{j(j-1)/2}/j!,
\]
and let \(\xi(y)\) be its smallest positive zero. Set
\[
\eta(y)=1-\xi(y)^{-1}.
\]
Using the established simple-positive-zero theorem, genus-zero Hadamard product, and gap
\(\xi_{k+1}(y)/\xi_k(y)\ge y^{-1}\), we prove
\[
\boxed{\quad
\frac{1+y}{2}\le \eta'(y)\le\frac1{2(1-y)},\qquad
\frac y2+\frac{y^2}4\le\eta(y)\le y.
\quad}
\]
In particular, \(\eta\) is strictly increasing on \((0,1)\). The upper bound \(\eta\le y\)
is the direct geometric-tail estimate from the root gap; the new ingredient is the exact
differential/product identity and its lower derivative bound.

## Proof

Termwise differentiation gives
\[
\partial_yG_y(t)=\frac{t^2}{2y}G_y''(t),\qquad
G_y'(t)=-G_y(yt),\qquad G_y''(t)=yG_y(y^2t).
\]
The normalized leading root is simple and analytic for \(0<y<1\), so differentiating
\(G_y(\xi(y))=0\) is legitimate. Since \(G_y'(\xi)=-G_y(y\xi)\), it follows that
\[
\xi'(y)=\frac{\xi(y)^2}{2}
\frac{G_y(y^2\xi(y))}{G_y(y\xi(y))},
\qquad
\eta'(y)=\frac12
\frac{G_y(y^2\xi(y))}{G_y(y\xi(y))}. \tag{1}
\]
Both arguments in the quotient lie strictly before the first positive zero, so the quotient
is positive.

For the sharper bounds, write the positive zeros as
\(0<\xi_1<\xi_2<\cdots\), with \(\xi_1=\xi\), and put
\(r_k=\xi_1/\xi_k\). The genus-zero product gives the convergent identity
\[
\frac{G_y(y^2\xi_1)}{G_y(y\xi_1)}
=\prod_{k\ge1}\frac{1-y^2r_k}{1-yr_k}. \tag{2}
\]
The first factor is \((1-y^2)/(1-y)=1+y\). For \(k\ge2\), the root-gap estimate gives
\(0<r_k\le y^{k-1}\). For fixed \(0<y<1\), the function
\[
r\longmapsto\frac{1-y^2r}{1-yr}
\]
is increasing on \([0,1)\), and is at least one. Therefore
\[
1\le\frac{1-y^2r_k}{1-yr_k}
\le\frac{1-y^{k+1}}{1-y^k}.
\]
Multiplying from \(k=2\) through \(N\), the upper factors telescope to
\((1-y^{N+1})/(1-y^2)\), which tends to \(1/(1-y^2)\). Taking limits in (2) yields
\[
1+y\le\frac{G_y(y^2\xi_1)}{G_y(y\xi_1)}
\le\frac{1+y}{1-y^2}=\frac1{1-y}.
\]
Equation (1) proves the derivative bounds.

The root-gap estimate also gives
\[
\eta=\sum_{k\ge2}\xi_k^{-1}
\le\xi_1^{-1}\sum_{j\ge1}y^j
=\frac{y}{1-y}(1-\eta),
\]
hence \(\eta\le y\). Finally, \(\eta(y)\to0\) as \(y\downarrow0\), and integration of
the lower derivative bound gives
\(\eta(y)\ge y/2+y^2/4\). This completes the proof.

## What this does and does not settle

The differential identity supplies a positive real-axis quotient and an explicit uniform
derivative sandwich. It is not a coefficientwise statement: positivity of \(\eta'(y)\) on
\((0,1)\) does not imply nonnegativity of every Taylor coefficient at zero. In particular,
the exact rooted-forest diagonal inequality (E') in the problem synthesis remains open.
The pointwise estimate \(\eta\le y\) is included only to state the best combined bounds,
not presented as a new independent result.

## Reproduction / formalization status

The cross-multiplied finite telescoping identity is formalized in `formal/RREndpointProduct136.lean`. It proves, for every natural base M and cutoff n, the exact identity

`prod_{i=0}^n (M^(i+3)-1) * (M^2-1) = prod_{i=0}^n (M^(i+2)-1) * (M^(n+3)-1)`,

which is the cancellation underlying the finite product upper bound. It compiles with Lean 4.36.0-rc2 using only `import Lean`; `#print axioms telescope_nat` reports only `propext` (introduced by the core simplifier). The rational monotonicity calculation and analytic root/product arguments remain paper proofs, not Lean theorems. No finite numerical evidence is used.
