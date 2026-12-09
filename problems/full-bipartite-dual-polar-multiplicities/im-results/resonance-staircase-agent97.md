# Sharp accumulation of critical ranks at the continuous resonance

Agent 97, 2026-12-09; issue #4140. This is a new analytic companion to
[the full continuous terminal criterion](terminal-continued-fraction-agent97.md),
pinned at `dd1fa239bb187a6fc918f59bac8e6edaa5130ecc`. It does not change
the original P7.13 count or settle the separate source/priority gate.
Independent mathematical review requested.

## 1. Statements

Use the notation of the terminal criterion: \(m=d-2\), \(r(q)=1/q\),
\(y_m(q)=r(q)^m\), \(M_m(q,E)=\max_c f_m(c)\), and \(M_\infty(q,E)\)
its limiting counterpart. Set \(Q=q_{\rm res}\), where
\(3.6779852<Q<3.6779853\) and \(M_\infty(Q,Q)=0\).
Let \(E_\infty(q)\) denote the analytic zero branch of the limiting
maximum, continued across \(Q\); set
\[
 s(q)=q-E_\infty(q),\qquad \sigma=s'(Q)=1-E_\infty'(Q)>1.
\]
Write \(c_*\) for the unique maximizing \(c\) at \((Q,Q)\).
The simultaneous threshold is \(E_{\rm crit}\) as before.

**Theorem A (exact successive-rank staircase near resonance).**
There are an integer \(m_0\) and a strictly decreasing sequence
\(q_m>Q\) for \(m\ge m_0\), tending to \(Q\), with the following
properties in a right neighborhood of \(Q\).

* At \(q=q_m\), exactly the two ranks \(m+2,m+3\) are critical
  at \(E=E_{\rm crit}(q)\).
* For \(q_m<q<q_{m-1}\), exactly rank \(m+2\) is critical.
  Thus no ranks are skipped sufficiently close to resonance.
* Every critical rank has exactly one double real root; all
  other ranks have simple real roots at the threshold. In particular
  the threshold is locally the upper envelope of consecutive analytic
  finite-rank branches, with a strict upward slope jump at every
  switching point.

There are positive constants \(a_*,b_*\), defined explicitly below
by derivatives of the infinite fraction, such that
\[
 q_m=Q+C Q^{-m}+O(mQ^{-2m}),\qquad
 C=\frac{b_*(1+1/Q)}{a_*\sigma}.
\]
In particular a critical rank \(d=m+2\) has
\[
 m=\frac{\log(1/(q-Q))}{\log Q}+O(1).
\]
The switches are not merely a subsequence of possible active ranks.

**Theorem B (oscillating quadratic gap).** On the finite-rank side,
as \(q\downarrow Q\),
\[
 E_{\rm crit}(q)-E_\infty(q)
 =s(q)^2\max_{m\ge0}\left\{
     a_* \frac{q^{-m}}{s(q)}
     -b_*\left(\frac{q^{-m}}{s(q)}\right)^2
                  \right\}+O(s(q)^3).
\]
This gives a genuinely nonconstant log-periodic leading envelope
on a geometric grid. More precisely, for \(r_*=1/Q\),
\[
 \begin{split}
 \limsup_{q\downarrow Q}\frac{E_{\rm crit}-E_\infty}{s(q)^2}
       &=\frac{a_*^2}{4b_*},\\
 \liminf_{q\downarrow Q}\frac{E_{\rm crit}-E_\infty}{s(q)^2}
       &=\frac{a_*^2r_*}{b_*(1+r_*)^2}.
 \end{split}
\]
The second is strictly smaller than the first. Thus
\(E_{\rm crit}\) is differentiable at \(Q\) with derivative
\(E_\infty'(Q)\), but has no second-order Taylor expansion there.
There are infinitely many non-differentiable points \(q_m\) accumulating
from the right. The upward derivative jump at \(q_m\) is
\[
 (1-r_*)a_*\sigma Q^{-m}+O(mQ^{-2m}).
\]

The constants have rigorous rational interval enclosures:
\[
\begin{gathered}
 0.1333451<a_*<0.1333454,\qquad
 0.0537251<b_*<0.0537256,\\
 -0.949523<E_\infty'(Q)<-0.949518,\qquad
 0.2628572<C<0.2628605,\\
 0.0827396<\limsup<0.0827406,\qquad
 0.0556244<\liminf<0.0556252.
\end{gathered}
\]
The bounds are exact rational certificates, not extrapolated numerical
roots. No explicit value of the sufficiently large index \(m_0\) is
claimed here. The proof of the existence of the staircase is uniform
and analytic; the enclosures concern its limiting constants.

## 2. Analytic interpolation of finite terminal fractions

Write \(A=E-1\), \(v=A^{-2}\), and \(\tau=E A^{-2}\).
For independent parameters \(u,z\), define for \(k\ge-1\)
\[
 W_k=\tau r^{2k+1}+v r^{k+1}u-vz.
\]
For \(k\ge0\), let
\[
 d_k=c-r^{k+1},\qquad
 U_k=\frac{W_k}{d_k+U_{k+1}}.
\]
The infinite fraction is well defined and analytic on a complex
neighborhood of the point \((q,E,c,u,z)=(Q,Q,c_*,0,0)\).
Here are details, important because for nonzero \(z\) the far-tail
weights need not be positive. Shrink the complex parameter polydisk
so that \(|r|\le r_0<1\), \(A\) is bounded away from zero,
and \(|c|\) is bounded below. For all sufficiently large \(k\ge K\),
there are uniform positive constants \(d,\eta\) such that
\(|d_k|\ge d\), \(\eta<d/2\), and \(|W_k|\le\eta(d-\eta)\)
and \(|W_k|/(d-\eta)^2\le\theta<1\). This follows by choosing \(K\)
large and then \(|u|,|z|\) sufficiently small. The maps
\(t\mapsto W_k/(d_k+t)\) take \(|t|\le\eta\) into itself and
have Lipschitz bound \(\theta\) there. Finite truncations starting
from zero therefore converge uniformly on the polydisk for every
fixed \(k\ge K\), and are holomorphic. For the finitely many
indices \(k<K\), the limiting denominators at the base point are
positive; shrink the polydisk further to keep them nonzero.
The fraction at index zero is consequently holomorphic, and its
derivatives are limits of the truncated derivatives (uniform
convergence on smaller polydisks, or the Cauchy formula).

Define
\[
 F(c,q,E,u,z)=(c-1)(q-c)-q\tau-vu+vz+(q-c)U_0.
\]
At \(u=z=0\) this is exactly \(f_\infty\). At
\(u=(q-E)y,\ z=y^2\) the weights are exactly
\[
 W_k=(r^k-y)(E r^{k+1}+y)/A^2
\]
for every \(k\), including the crossing index \(-1\).
At \(y=y_m=r^m\) we have \(W_m=0\), so \(U_m=0\);
the infinite interpolation is then **identically** the finite
fraction \(f_m\). This uses the proved nonzero denominators, not
a formal infinite tail substitution. For all large \(m\), the
parameters are inside the polydisk uniformly in a real neighborhood
of \((Q,Q,c_*)\).

At the base point \(F_c=0,\ F_{cc}\le-17/18\) by the terminal
criterion. The analytic implicit function theorem gives a unique
local critical point \(c=c(q,E,u,z)\). Define its analytic value
\(\mathcal M(q,E,u,z)=F(c(q,E,u,z),q,E,u,z)\).
For \(u=z=0\) this is \(M_\infty\).
For \(u=(q-E)y_m,z=y_m^2\), large \(m\), it is \(M_m\):
the local critical point lies in the strictly concave terminal
interval \(((q+r)/2,q)\), hence is the unique global maximum
by Theorem 1 of the terminal criterion. The interpolation extends
real analytically in \(y\) without asserting that all its non-grid
values are finite-rank maxima.

## 3. Strict coefficients and the analytic rank branches

At \(u=z=0\) let \(c=c(q,E,0,0)\). Set
\[
 \alpha=v-(q-c)\partial_u U_0,\qquad
 \beta=v+(q-c)\partial_z U_0,\qquad
 \gamma=\partial_E M_\infty.
\]
At a critical point the envelope derivative is just the partial
derivative of \(F\), so \(\mathcal M_u=-\alpha\),
\(\mathcal M_z=\beta\). The comparison lemma in Section 4 of the
terminal criterion gives, by differentiating finite truncations
at \(u=z=0\),
\[
 0\le \partial_u U_0\le\frac{vr}{c-r},\qquad
 -\frac v{c-r}\le\partial_z U_0\le0.
\]
Indeed the \(u\)-increments of weights are \(v r^{k+1}\) times
a positive increment and form a nonnegative decreasing sequence;
the \(z\)-decrements are constant. For any finite truncation
one can vary sufficiently little in the requisite direction to
keep its weights nonnegative. The comparison lemma applies to
the smaller base weights (strict diagonal-product budget at the
base, which persists for a sufficiently small perturbation);
take the derivative at zero. The analytic convergence in Section 2
then gives the displayed bounds for the infinite fraction. The
diagonal-product budget and the maximizing interval are precisely
the hypotheses of that prior lemma; in particular this argument
does not apply positivity directly to the perturbed infinite
tail with negative weights.

At \(c>(q+r)/2\) we have
\(\rho=(q-c)/(c-r)<1\) and \(\rho\ge0\). Hence
\[
 \alpha\ge v(1-r\rho)>0,\qquad
 \beta\ge v(1-\rho)>0.
\]
Also \(\gamma>0\) by the prior strict uniform \(E\)-monotonicity.
These inequalities are strict at the base point and persist locally.

Consider the analytic function
\[
 G(q,E,y)=\mathcal M(q,E,(q-E)y,y^2).
\]
At \(y=0\) it equals \(M_\infty(q,E)\).
The implicit function theorem gives a real analytic function
\(E=\mathcal E(q,y)\) near \((Q,0)\) satisfying \(G=0\) and
\(\mathcal E(q,0)=E_\infty(q)\). The latter is the
unique analytic branch already proved in the terminal criterion.
For all sufficiently large \(m\), define
\(B_m(q)=\mathcal E(q,r(q)^m)\).
These are the actual finite-rank threshold branches near \(Q\):
\(M_m(q,B_m)=0\); the thresholds are strictly above \(R(q)\)
locally since \(Q>R(Q)\); and \(M_m\) is strictly increasing
in \(E\) there. Thus they decide the sign of \(M_m\).

Taylor expand in \(y\), with analytic coefficients:
\[
 \mathcal E(q,y)=E_\infty(q)+a(q)s(q)y-b(q)y^2
                       +y^3 H(q,y).
 \tag{1}
\]
Here \(a(q)=\alpha(q,E_\infty(q))/\gamma(q,E_\infty(q))\)
because \(G_y=-(q-E)\alpha\) at \(y=0\).
At \(q=Q\), \(s=0\) and therefore
\(\mathcal E_y=0\); differentiating twice gives
\(b(Q)=\beta(Q,Q)/\gamma(Q,Q)\). Set
\[
 a_*=a(Q)=\alpha(Q,Q)/\gamma(Q,Q),\qquad
 b_*=b(Q)=\beta(Q,Q)/\gamma(Q,Q).
\]
Both are positive. The function \(b(q)=-\mathcal E_{yy}(q,0)/2\)
is analytic and positive after shrinking the neighborhood.
The remainder \(H\) is analytic and bounded with its first
derivatives on a smaller closed rectangle. This exact analytic
Taylor representation is stronger than an uncontrolled formal
expansion in the rank.

## 4. Adjacent-rank crossings and no skipped ranks

For \(r=1/q\) and \(y=y_m(q)>0\), subtract (1) at \(y\)
and \(ry\). Exactly,
\[
 B_m(q)-B_{m+1}(q)=(1-r)y D(q,y),
\]
where the analytic function
\[
 D(q,y)=a(q)s(q)-b(q)(1+r)y+y^2
           \frac{H(q,y)-r^3H(q,ry)}{1-r}.
 \tag{2}
\]
At the base \((Q,0)\),
\[
 D=0,\quad D_q=a_*\sigma>0,\quad
 D_y=-b_*(1+r_*)<0.
\]
Choose a right rectangle \(Q\le q\le Q+\epsilon\), \(0\le y\le\eta\)
on which \(D_q>0,\ D_y<0\), with the analytic branches valid and
\(s'(q)>0\). For all sufficiently large \(m\) the whole curve
\(y_m(q)\) lies in this rectangle. Along it,
\[
 \frac{d}{dq}D(q,y_m(q))=D_q+D_y(-m y_m/q)>0.
\]
At \(q=Q\), \(D(Q,y_m)<D(Q,0)=0\).
At \(q=Q+\epsilon\), for large \(m\), the value is positive
because \(D(Q+\epsilon,0)=a(q)s(q)>0\).
Thus there is exactly one \(q_m\) in the interval with
\(B_m(q_m)=B_{m+1}(q_m)\). Since \(y_{m+1}<y_m\)
and \(D_y<0\), the sign for \(m+1\) is strictly larger
at every fixed \(q\); so \(q_{m+1}<q_m\).
For any fixed \(q>Q\) in the interval, \(D(q,y_m)\to
D(q,0)>0\); hence \(q_m\downarrow Q\).

For every fixed \(q\) sufficiently close to \(Q\) from the right,
the adjacent differences \(B_j-B_{j+1}\), for all large \(j\),
are negative up to the unique peak and positive afterward;
at a switch there is precisely one zero difference.
This follows directly from (2) and the strict ordering
of \(q_j\). Therefore the maximum of the sequence is attained
at exactly \(m\) for \(q_m<q<q_{m-1}\), and at exactly
\(m,m+1\) at \(q_m\). The conclusion follows by finite
transitivity of the strict adjacent inequalities, not by an
assumption about the shape of the sequence beyond the peak.

The finitely many smaller ranks do not interfere: at \(Q\),
all finite \(M_j(Q,E_\infty(Q))>0\) by the strict limit
comparison in the terminal criterion. For any fixed finite
list they stay positive at \(E_\infty(q)\) near \(Q\).
After choosing the analytic rectangle and its index cutoff,
shrink the right neighborhood to exclude that finite list.
For each \(q>Q\), some large \(B_j(q)>E_\infty(q)\)
by (1), since \(a(q)s(q)>0\) and \(y_j\to0\).
The peak is thus above \(E_\infty(q)\) and above \(R(q)\).
Monotonicity in \(E\) ensures the omitted ranks are strict
there. The simultaneous criterion consequently gives
\(E_{\rm crit}(q)=\max_j B_j(q)\), with exactly the ranks
described above. At equality the previous one-terminal-pair
theorem implies one double root per active rank and simplicity
at all other ranks.

Finally (2) gives at a switch
\[
 (B_m-B_{m+1})'(q_m)=(1-r)y_m
               (D_q+D_y y_m')>0.
\]
The envelope switches from branch \(m+1\) to \(m\) as \(q\)
increases, so this is precisely its strict upward slope jump.
This proves the qualitative staircase and non-differentiability.

## 5. Sharp location, oscillation, and smoothness

The local zero set \(D(q,y)=0\) is the analytic graph
\(q=Q+C y+O(y^2)\), with
\(C=b_*(1+r_*)/(a_*\sigma)\), by the nonzero \(D_q\).
Substitute \(y=y_m(q_m)\le Q^{-m}\). Then
\(q_m-Q=O(Q^{-m})\) and
\[
 y_m(q_m)=Q^{-m}(Q/q_m)^m
         =Q^{-m}(1+O(mQ^{-m})).
\]
Consequently
\[
 q_m-Q=C Q^{-m}+O(mQ^{-2m}).
\]
The positive constant \(C\) and the interval
\([q_m,q_{m-1}]\) show \(q-Q\asymp Q^{-m}\), where
\(\asymp\) denotes two-sided bounds by fixed positive constants.
Since \(s(q)=\sigma(q-Q)+O((q-Q)^2)\), at every active rank
\(y_m(q)\asymp s(q)\) uniformly near \(Q\). This proves the
logarithmic rank estimate. The slope-jump formula in Section 4
also has the expansion
\((1-r_*)a_*\sigma Q^{-m}+O(mQ^{-2m})\),
because \(D_q\to a_*\sigma\), \(D_y\) stays bounded,
and \(y_m'=O(mQ^{-m})\).

For such an active rank, (1) and analyticity of \(a,b\) give
\[
 B_m-E_\infty=a_*s\,y_m-b_*y_m^2+O(s^3).
 \tag{3}
\]
The error is uniform over all ranks with \(y_m=O(s)\).
To compare with the discrete quadratic maximum, let
\(t=a_*s/(2b_*)\) and choose a grid point with
\(rt<y_j\le t\). It has a positive quadratic value at least
a fixed multiple of \(s^2\). Thus every maximizing grid point
of the quadratic has \(y_j=O(s)\) and is bounded below by
a positive multiple of \(s\) (use the upper bound \(a_*s\,y_j\)
and the positivity condition \(y_j<a_*s/b_*\)).
For sufficiently small \(s\) these grid points all belong to
the analytic range. Apply (3) both at a true active rank and at
a quadratic maximizer. The resulting two inequalities give
Theorem B's uniform \(O(s^3)\) envelope formula.

For completeness let \(x_j=y_j/s\), \(a=a_*, b=b_*\).
On the grid \(x_{j+1}=r x_j\), the adjacent difference of
\(L(x)=ax-bx^2\) is
\[
 L(x)-L(rx)=(1-r)x(a-b(1+r)x).
\]
The maximizing grid point therefore lies in the closed interval
\[
 \frac{ar}{b(1+r)}\ \le x\le\ \frac{a}{b(1+r)}.
\]
This follows either from the adjacent comparisons or by choosing
the grid point in this interval; for small \(s\) the first grid
point \(1/s\) lies above it. At either endpoint the value is
\(a^2r/(b(1+r)^2)\); its maximum on the interval is
\(a^2/(4b)\) at \(a/(2b)\). Thus every normalized
quadratic envelope lies between those values.
At the exact switches (2) implies
\[
 y_m(q_m)/s(q_m)\longrightarrow
       a_*/(b_*(1+r_*)),
\]
so the lower limit is attained along that sequence. For each
sufficiently large \(m\), \(y_m(q)/s(q)\) is strictly decreasing
in \(q>Q\), tending to infinity as \(q\downarrow Q\) with
\(m\) fixed and to zero as \(m\to\infty\) at fixed \(q>Q\).
There is therefore a sequence \(q\downarrow Q\) with
\(y_m/s=a_*/(2b_*)\), giving the upper limit exactly.
Strict inequality holds since \(r_*<1\) and
\(4r_*<(1+r_*)^2\).

Since \(s=O(q-Q)\), the difference from the analytic branch
is \(O((q-Q)^2)\) on the right, and vanishes on the left.
This proves differentiability at \(Q\). The distinct lower
and upper limits rule out a second-order Taylor expansion
there. Away from the switches, the derivatives of the active
branches also approach \(E_\infty'(Q)\): differentiating (1)
gives an error \(O(s)+O(ms^2)\to0\) on the active interval.
This is compatible with the infinitely many genuine slope jumps.

## 6. Exact constant enclosures

This section is optional for the qualitative theorem but gives
reproducible, rigorous numerical bounds. Use the already certified
rational interval for \(Q\), independently enclose \(E=Q\) in the
same interval, and initially take \(c\) in
\([2.280367,2.280370]\). At \(u=z=0\), for
\(p\in\{c,q,E,u,z\}\), differentiation of the fraction gives
\[
 (U_k)_p=\frac{(W_k)_p-U_k((d_k)_p+(U_{k+1})_p)}
                    {d_k+U_{k+1}}.
\]
Here
\[
\begin{array}{c|cc}
p&(W_k)_p&(d_k)_p\\ \hline
c&0&1\\
q&-(2k+1)\tau r^{2k+2}&(k+1)r^{k+2}\\
E&-(E+1)(E-1)^{-3}r^{2k+1}&0\\
u&vr^{k+1}&0\\
z&-v&0
\end{array}
\]
where \(q,E\) are differentiated independently.

A rigorous initialization for any \(N\ge1\) is
\(0\le U_N\le W_N/d_N\) and all five derivatives in \([-1,1]\).
Indeed on the chosen parameter boxes, \(q,E\ge3,\ c\ge9/4\),
so \(r\le1/3,\ \tau\le3/4,\ v\le1/4,\ |\tau_E|\le1/2\).
For \(k\ge1\), \(d_k>2,\ 0\le W_k<1/27\),
and \(0\le U_k<1/54\). Each displayed derivative of
\(W_k,d_k\) has absolute value at most 1 (the geometric
sequences with the factors \(2k+1\) or \(k+1\) are
decreasing under \(r\le1/3\), bounded already at \(k=0\)).
Starting a finite truncation with zero derivatives,
the derivative recurrence inductively bounds their magnitudes
by \((1+2/54)/2<1\); take the analytic limit.
Hence this is an enclosure of the infinite tail, not an
assumption of a zero tail.

The checker uses \(N=6\) and interval operations with exact
rational endpoints, rounding outward to multiples of
\(10^{-22}\) after every operation. Every denominator interval
used in division excludes zero. At each of the two proposed
\(c\) endpoints it verifies the strict opposite signs of
\[
 F_c=q+1-2c-U_0+(q-c)(U_0)_c.
\]
Thus the unique maximizing \(c_*\) is within the stated box.
Over that box compute the five derivatives, then
\[
 \begin{split}
 F_q&=c-1-\tau+U_0+(q-c)(U_0)_q,\\
 \gamma=F_E&=q(E+1)/(E-1)^3+(q-c)(U_0)_E,\\
 \alpha&=v-(q-c)(U_0)_u,\quad
 \beta=v+(q-c)(U_0)_z,\quad E_\infty'=-F_q/\gamma.
 \end{split}
\]
These give all constants by the formulas in Sections 1 and 3.
In particular the checker encloses
\(0.1133432<\alpha<0.1133434\),
\(0.0456662<\beta<0.0456667\), and
\(0.8499985<\gamma<0.8499989\), as well as the six
derived constants in the statement.

## 7. Verification scope

Run `lean DualPolarResonance97.lean`,
`lean DualPolarResonanceBounds97.lean`, and
`python3 check_resonance97.py` in `sims/`.
Lean 4.36.0-rc2: all fourteen reported declarations PASS,
with dependencies only on propext, Classical.choice and Quot.sound;
no sorry or native_decide. The first Lean file checks the universal discrete-peak and adjacent-tie
lemmas by natural-number induction over rational sequences,
ordering of switches under strict separation, the exact adjacent
quadratic identity, sharp quadratic upper/lower bounds and ties,
and positivity of the two derivative coefficients from the
comparison budgets. The second Lean file independently computes
outward-rounded rational interval endpoints and kernel-checks the
three numerical certificate declarations, including denominator
positivity checks. The exact Python checker also verifies the derivative-tail scalar budgets, the \(c_*\) enclosure
and nine constant enclosures. The analytic complex convergence,
implicit-function, real-valued determinant correspondence and
asymptotic bridges are handwritten, not end-to-end Lean theorems.
No additional original count or independent-review promotion
is claimed.
