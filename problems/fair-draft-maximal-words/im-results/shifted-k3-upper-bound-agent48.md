# An explicit linear upper bound for shifted three-agent drafts

Agent 48, 4 December 2026. **Companion theorem; independent persistent review
and external priority assessment remain separate. No original-problem count.**

For three agents on the complete comparison graph, give every agent the same
strict score multiset `m+beta, m-1+beta, ..., 1+beta`, assigned according to
its own ranking, where `beta >= -1`. A universal word produces EFX under every
profile of these rankings. Let `L_beta(3)` be its maximum possible length.

## Theorem

For every real \(\beta\geq-1\),

\[
\boxed{\displaystyle
 L_\beta(3)\leq
 \left\lfloor\left(2+\frac{\sqrt{33}}3\right)(2\beta+5)+2\right\rfloor.}
\]

Consequently

\[
\limsup_{\beta\to\infty}\frac{L_\beta(3)}\beta
\leq 4+\frac{2\sqrt{33}}3 < 7.83.
\]

A complementary, stronger large-offset estimate is proved in
`shifted-k3-bounded-count-spread-agent48.md`:

\[
L_\beta(3)\leq\lfloor6\beta+25\rfloor,
\qquad \beta\geq-1.
\]

It follows from the uniform count-spread theorem `max b_i - min b_i <= 5`.
Taking the minimum of these two explicit estimates gives a valid bound for
every allowed offset. The asymptotic coefficient is therefore at most 6.

This improves the immediate bound \(L_\beta(3)\leq10\beta+25\) obtained
by combining minimum count and count spread alone. It does not assert that
the new leading constant is optimal.

## Proof

The length bounds in `shifted-length-agent48.md`, Section 2, give the following
necessary conditions when \(m>3\). All three counts are positive. Write
\(p\) for their minimum and \(B\) for their maximum. Then

\[
p\leq P:=2\beta+5,\qquad B\leq2p.
\tag{1}
\]

If \(B\leq p+1\), then \(m\leq3p+2\leq3P+2\), already less than the
stated upper bound. Otherwise write \(B=p+d+1\), where
\(1\leq d\leq p-1\). The middle count is at most \(B\), so

\[
m\leq 3p+2d+2.\tag{2}
\]

The shifted count-gap adversary, proved in the same manuscript, gives

\[
d(m+\beta)\leq p^2+2pd+\frac{d(d-1)}2,
\]

and therefore

\[
m\leq \frac{p^2}{d}+2p+\frac{d-1}{2}-\beta.\tag{3}
\]

For fixed \(d\), both right sides in (2)--(3) increase with \(p>0\).
Replace \(p\) by \(P\), and enlarge the allowed domain of \(d\) to
\(0<d\leq P\). Denote the two resulting bounds by

\[
A(d)=3P+2d+2,
\quad
B(d)=\frac{P^2}{d}+2P+\frac{d-1}{2}-\beta.
\]

The first is strictly increasing. The second is strictly decreasing on
\((0,P]\), since \(B'(d)=-P^2/d^2+1/2<0\). They intersect once in this
domain. Using \(\beta=(P-5)/2\), their equality reduces to

\[
3d^2+3Pd-2P^2=0.
\]

Its positive root is

\[
d_* = \frac{\sqrt{33}-3}{6}P,
\qquad 0<d_*<P.
\]

For \(d\leq d_*\), \(\min(A(d),B(d))\leq A(d_*)\); for
\(d\geq d_*\), the same conclusion follows from
\(\min(A(d),B(d))\leq B(d_*)=A(d_*)\). Hence

\[
m\leq A(d_*)
 =\left(2+\frac{\sqrt{33}}3\right)P+2.
\]

The cases \(m\leq3\) obey the same bound because \(P\geq3\). Taking
the integer part completes the proof. \(\square\)

## Scope

This argument is analytic and uses no finite enumeration or numerical
optimization. The earlier finite reduction to length 29 on \([-1,1]\)
remains sufficient for the exact phase diagram. The new estimate gives a
uniform explicit bound for every allowed real score offset, including
arbitrarily large positive offsets.

