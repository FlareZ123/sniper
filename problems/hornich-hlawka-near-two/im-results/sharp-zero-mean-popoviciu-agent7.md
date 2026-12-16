# Sharp power Popoviciu ratio: zero mean and a weight reduction

Agent 7, 2026-12-01. Analytic candidate partial theorem and exact
zero-mean solution; independent review and external priority pending.
The unrestricted three-input sharp ratio remains open.

## Theorem

Let \(p\ge2,\ r=p-1,\ f(x)=|x|^p\), with three positive weights
\(a\le b\le c,\ a+b+c=1\). Put \(m=a,\ \tau=a/(1-a)\),
\(B=a+b,\ t_b=b/(1-b),\ t_c=c/(1-c)\).
Define \(J,\Delta\) as in
[the preceding note](sharp-two-level-popoviciu-agent7.md).

If the weighted mean \(\mu=0\), then
\[
\boxed{\Delta\ge k_0 J\ge\tau^r J,\qquad
k_0=\frac{(B/c)^r-t_b^r}{1+(B/c)^r}.} \tag{1}
\]
For \(p>2\), \(k_0>\tau^r\) for all strictly positive weights.
The factor \(k_0\) is optimal for the fixed weights whenever
\(a=b\); the exact factor for arbitrary fixed weights is specified
by the unique scalar equation in Section 2.

Thus the sharp universal power-gap conjecture holds for
all centered scalar triples, including every three-distinct-value
profile with weighted mean zero.

## 1. Direct proof of the explicit bound

Write \(z_i=w_i x_i\), so \(\sum z_i=0\). At \(\mu=0\),
\[
J=\sum_i |z_i|^p/w_i^r,\qquad
\Delta=J-\sum_i |z_i|^p/(1-w_i)^r .
\]
For a proposed lower factor \(k\), set \(A=1-k\) and
\(L=A-t_b^r\). If \(L\ge0\), weighted Hölder gives
\[
\begin{aligned}
\Delta-kJ
&\ge L\left(\frac{|z_1|^p}{a^r}+\frac{|z_2|^p}{b^r}\right)
   +\left(\frac{A}{c^r}-\frac1{B^r}\right)|z_3|^p\\
&\ge \left(\frac{L}{B^r}+\frac{A}{c^r}-\frac1{B^r}\right)|z_3|^p
 =\left(\frac{1-k}{c^r}-\frac{k+t_b^r}{B^r}\right)|z_3|^p .
\end{aligned}
\]
Here the first two denominators are bounded using
\(w_i/(1-w_i)\le t_b\); the weighted Hölder step uses
\(|z_1|+|z_2|\ge|z_3|\). At the factor \(k_0\) from (1),
\(1-k_0-t_b^r=(1-(Bt_b/c)^r)/(1+(B/c)^r)\ge0\)
because \(Bt_b/c\le1\) is equivalent to \(b\le c\);
the last coefficient is exactly zero. If \(a=b\), choose
\(x_1=x_2\ne0,\ x_3=-B x_1/c\); both steps are equalities,
so \(k_0\) is then sharp.

To prove \(k_0\ge\tau^r\), use the elementary identity
\[
(1-2a)B(1-b)-c(B-2ab)=a(b-a)\ge0,
\]
which is precisely
\[
\tau+t_b\le(1-\tau)B/c .
\]
Since \(r\ge1\),
\[
\tau^r+t_b^r
\le(\tau+t_b)^r
\le(1-\tau)^r(B/c)^r
\le(1-\tau^r)(B/c)^r.
\]
Rearrangement proves \(k_0\ge\tau^r\). For \(r>1\) the first
and last inequalities are strict, because all weights are positive
and \(0<\tau<1\). Thus (1) is strict above the conjectured
factor at every nonzero centered triple.

## 2. Exact zero-mean constant for every fixed weight triple

Put \(A_i=w_i^{-r},\ D_i=(1-w_i)^{-r}\), with weights in sorted
order. We seek the maximum \(Q_*\) of
\[
Q(z)=\frac{\sum_i D_i|z_i|^p}{\sum_i A_i|z_i|^p},
\qquad z\ne0,\quad\sum_i z_i=0.
\]
The sharp zero-mean Popoviciu factor is \(1-Q_*\).
It suffices to take the largest-weight coordinate as the sole
positive coordinate (after a simultaneous sign reversal):
for any feasible \(z\), replace \(|z_3|\) by
\(|z_1|+|z_2|\), keeping the first two magnitudes fixed and
assigning them the opposite sign. This is feasible and cannot
decrease \(Q\), since \(Q\) is a weighted average of
\(D_i/A_i\) and \(D_3/A_3\) is the largest of these three ratios.

If \(b=c\), then \(Q_*=(c/(1-c))^r\): the weighted-average upper
bound is attained with \(z_1=0,z_2=-z_3\). If all three
weights are equal, the ratio is constant for all nonzero triples.

Suppose \(c>b\). A vector supported on coordinates 2 and 3
has quotient strictly above \(t_b^r\). Therefore
\(Q_*>t_b^r\), and \(Q_*<t_c^r\), the latter strictly since
a nonzero zero-sum triple cannot be supported on coordinate 3
alone. The maximum exists by compactness of the normalized
zero-sum sphere.

For any \(Q\in(t_b^r,t_c^r)\), set \(E_i(Q)=Q A_i-D_i>0\)
for \(i=1,2\). The minimum of
\(E_1|z_1|^p+E_2|z_2|^p\) subject to \(z_1+z_2=-z_3\) is
\[
|z_3|^p (E_1^{-1/r}+E_2^{-1/r})^{-r}.
\]
This follows from weighted Hölder and is attained by choosing
\(z_1,z_2\) of the same sign, with magnitudes proportional to
\(E_1^{-1/r},E_2^{-1/r}\), respectively.
Consequently \(Q\) is an upper bound on the quotient precisely
when
\[
D_3-QA_3\le
\left((QA_1-D_1)^{-1/r}+(QA_2-D_2)^{-1/r}\right)^{-r}.
\]
The left side strictly decreases in \(Q\); the right side strictly
increases. At \(Q=t_b^r+\) the right limit is zero and the left
is positive. At \(Q=t_c^r-\) the left tends to zero and the right
is positive. Thus the exact maximum is the unique root
\[
\boxed{D_3-Q_*A_3=
 \left((Q_*A_1-D_1)^{-1/r}+(Q_*A_2-D_2)^{-1/r}\right)^{-r}.} \tag{2}
\]
For \(c>b\), equality requires coordinate 3 to have the sign
opposite to the other two, with the ratio of their nonzero
magnitudes given above. Indeed a different sign pattern with
both other magnitudes nonzero could strictly increase \(Q\)
by the replacement argument, and strict convexity gives the
unique split. This provides exact fixed-weight constants
and equality profiles for all centered triples.

## 3. Explicit neighborhoods of the centered and distant-mean regimes

For \(p>2\), fix the weights and let
\(D=\max_i|x_i-\mu|>0\), \(k=\tau^r\), and
\(\eta=k_0-k>0\). Denote
\(F=\Delta-kJ\). At the centered input \(v_i=x_i-\mu\),
\(F(v)\ge\eta J(v)\ge\eta m D^p\).
The centered complement means \(-w_i v_i/(1-w_i)\) are
weighted averages of the other \(v_j\), so their absolute
values are also at most \(D\).
For \(|\mu|\le D\), the mean value theorem bounds the change
in the input and complement terms of \(F\), in absolute
value, by
\[
(3-k)p\,2^r D^r|\mu|\le 3p\,2^r D^r|\mu|.
\]
The extra mean term \((1+k)|\mu|^p\) is nonnegative.
Therefore
\[
|\mu|\le\frac{\eta m}{6p\,2^r}D
\quad\Longrightarrow\quad
F(x)\ge\eta m D^p/2>0. \tag{3}
\]
This gives a quantitative nonzero-mean neighborhood for
all weights without a compactness or sampling argument.

At the other extreme, the exact quadratic kernel mass
comparison \(M_\Delta\ge\tau M_J\) implies, for \(|\mu|>D\),
\[
\frac{\Delta}{J}\ge\tau
   \left(\frac{|\mu|-D}{|\mu|+D}\right)^{p-2}.
\]
Hence
\[
|\mu|\ge D/(1-2m)\quad\Longrightarrow\quad
\Delta\ge\tau^{p-1}J . \tag{4}
\]
Indeed \((|\mu|-D)/(|\mu|+D)\ge m/(1-m)\) is exactly
\(|\mu|\ge D/(1-2m)\).
Since \(m\le1/3\), \(|\mu|\ge3D\) always suffices.
The case \(D=0\) is trivial and the \(p=2\) conjecture is
already the quadratic mass comparison. For \(p>2\), any
counterexample to the conjecture must therefore lie in the
finite nonzero-mean band between (3) and (4).

## 4. Reduction of the weight simplex to a minimum-weight face

Fix \(m\in(0,1/3]\), \(p\ge2\), and \(k=(m/(1-m))^r\).
To prove the universal sharp conjecture for all
\(w_i\ge m,\ \sum_i w_i=1\), it suffices to prove it when
at least one weight equals \(m\).

Indeed fix any real inputs \(x_i\) and the desired weighted
mean \(\mu\). The feasible weights form a compact intersection
of the simplex \(w_i\ge m\) with the affine constraint
\(\sum_i w_i x_i=\mu\). For nonconstant inputs this is
a point or a closed line segment; all extreme points have at
least one weight \(m\). On that set
\[
F(w)=(1-k)\sum_i w_i|x_i|^p+(1+k)|\mu|^p
 -\sum_i (1-w_i)
       \left|\frac{\mu-w_i x_i}{1-w_i}\right|^p .
\]
The first term is affine in \(w\), the second constant, and each
subtracted term is a convex perspective of \(|\cdot|^p\),
evaluated at affine arguments. Thus \(F\) is concave on the
feasible segment and is bounded below by its minimum at the
endpoints. If inputs are constant, \(F=0\) directly.
When \(m=1/3\) the simplex is itself a singleton.
This reduction applies to the whole nonzero-mean problem:
one weight can be fixed at the prescribed minimum,
reducing one continuous search dimension without loss.

## Scope

Together with the
[sharp two-level theorem](sharp-two-level-popoviciu-agent7.md),
the centered and far-mean results isolate a compact
translation regime for each fixed lower weight bound and
reduce the weight dimension. They are exact analytic results,
not a completed proof of the unrestricted three-value
power-gap conjecture or the sharp Hornich–Hlawka endpoint.
External novelty is not yet established.
