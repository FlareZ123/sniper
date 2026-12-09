# Terminal continued fractions and the continuous all-rank phase diagram

Agent 97, 2026-12-09; issue #4140. New continuous-parameter companion to
the dual-polar multiplicity recurrence, not an additional original P7.13
count. The exact recurrence is that in
[the preceding rank-two/rank-three switch](real-root-switch-agent97.md).
The original source/priority gate remains separate. Independent mathematical
review requested.

## 1. Statements

Put \(A=E-1\), \(r=1/q\), and
\[
 a_i=Aq^{i-1},\qquad b_i=(q^{i-1}-1)(1+Eq^{i-2}),\qquad
 T_d=(a_d-\lambda)T_{d-1}+b_dT_{d-2}
\]
with \(T_0=1,\ T_1=a_1-\lambda\). Let
\[
 R(q)=1+\frac{2(1+\sqrt{2q-1})}{q-1}.
\]
Unless otherwise specified suppose \(2\le q\le4\) and \(E\ge R(q)\).
The case \(E<R(q)\) already fails at rank two.

For rank \(d=m+2\), \(m\ge0\), put \(y=r^m\) and define
\[
 w_k(y)=\frac{(r^k-y)(E r^{k+1}+y)}{A^2}\quad(-1\le k\le m).
\]
Here \(r^{-1}=q\); in particular \(w_m=0\). On \(1\le c\le q\)
define the positive continued fraction
\[
 U_m^{(m)}=0,\qquad
 U_k^{(m)}=\frac{w_k(y)}{c-r^{k+1}+U_{k+1}^{(m)}}\quad
 (k=m-1,\ldots,0),
\]
and
\[
 f_m(c)=(c-1)(q-c)-w_{-1}(y)+(q-c)U_0^{(m)},\qquad
 M_m=\max_{1\le c\le q} f_m(c).
\]
For \(m=0\) the fraction is zero. Define \(f_\infty,M_\infty\) by setting
\(y=0\) and taking the infinite continued fraction; its convergence is
proved below.

**Theorem 1 (one terminal pair).** For every rank \(d=m+2\), all but
possibly one conjugate pair of roots of \(T_d\) are real and simple.
All roots are real iff \(M_m\ge0\). If \(M_m>0\) they are all simple;
if \(M_m=0\) there is exactly one double real root, in
\((a_{d-1},a_d)\); if \(M_m<0\) there are exactly two nonreal roots.
The maximizer of \(f_m\) is unique and belongs to
\(((q+r)/2,q)\). Each \(f_m\) is strictly increasing on
\([1,(q+r)/2]\) and strongly concave on \([(q+r)/2,q]\) with
second derivative at most \(-17/18\).

**Theorem 2 (complete simultaneous criterion).** The following is an
exact characterization for every real \(2\le q\le4,\ E\ge2\).
First require \(E\ge R(q)\). Then:
* If \(E\ge q\), all ranks \(d\ge2\) have real roots iff
  \(M_\infty\ge0\). On equality every finite rank has simple roots.
  In fact \(M_m\) decreases strictly to \(M_\infty\); on the
  interval \(c\ge(q+r)/2\),
  \[
  0\le f_m(c)-f_\infty(c)
     \le\frac{(E-q)r^m+r^{2m}}{A^2}.
  \]
* If \(E<q\), let \(m_0\) be any nonnegative integer with
  \[
  r^{m_0}(1+r)\le (q-E)/4.
  \]
  All ranks are real iff \(M_j\ge0\) for \(0\le j\le m_0\).
  The remaining \(M_j\)'s strictly increase for \(j\ge m_0\).
  This is a finite test, not a numerically guessed rank cutoff.

In this region simultaneous real-rootedness is equivalent to simultaneous
PF-infinity of \(P_d(z)=z^d T_d(-z-z^{-1})\), \(d\ge2\). For real \(q\ge4\)
the prior [A96 classification](uniform-real-rootedness-agent96.md) gives
the complementary range (for PF-infinity in that range, retain A96's
additional rank-three unit-circle condition; do not identify it with
the cubic discriminant).

**Theorem 3 (finite versus infinite critical rank).** There is a unique
continuous strictly decreasing threshold \(E_{\rm crit}(q)\) on
\([2,4]\): all ranks are real iff \(E\ge E_{\rm crit}(q)\).
There is a unique resonance point
\[
 3.6779852<q_{\rm res}<3.6779853
\]
such that \(M_\infty=0\) at \(E=q=q_{\rm res}\). For
\(2\le q\le q_{\rm res}\), \(E_{\rm crit}(q)=E_\infty(q)\ge q\),
where \(E_\infty\) is the unique root of \(M_\infty=0\) in
\(E\ge R(q)\). This branch is analytic and strictly decreasing,
and all its finite ranks are simple. For \(q_{\rm res}<q\le4\)
one has \(E_{\rm crit}(q)<q\), and some finite rank is critical.
At least one such rank tends to infinity as \(q\downarrow q_{\rm res}\);
indeed **every** choice of critical rank tends to infinity.
Locally on \(q>q_{\rm res}\) the threshold is the maximum of
finitely many analytic finite-rank threshold branches (including \(R\)).

Thus the low-\(q\) phase is genuinely an infinite-rank obstruction;
it cannot be replaced by any fixed finite list of ranks. The high-\(q\)
phase has an effective finite rank cutoff. The explicit two/three-rank
classification on \(q\ge3.75\) is sharpened in the
[separate extension](real-root-switch-extension-agent97.md).
No assertion of external priority is made.

## 2. Interior cuts: the uniform rank reduction

The rank-two condition is \(A^2(q-1)\ge4(E+1)\).
As in the preceding manuscript, the monomer-dimer determinant has
positive dimer weights \(b_i\). For a cut between \(a_j\) and
\(a_{j+1}\), write \(L_j,H_{j+1}\) for the positive absolute left
and right pivots, whose recursions use positive diagonal magnitudes.
Then the determinant has sign \((-1)^j\) exactly when
\(L_jH_{j+1}>b_{j+1}\).

We prove this strict sign at every ordinary midpoint cut
\(j\le d-2\), without a restriction \(q\ge3.9\).
For \(j=1\), \(g=A(q-1)/2\) and \(L_1=g,\ H_2>g\) because
the right block contains another edge. The rank-two inequality suffices.

For \(j\ge2\), put \(h=q^{j-1},\,y=1/h,\,c_0=(q+1)/2\), and use
normalized crossing and right weights
\[
 B=(q-y)(E+y),\quad C_R=(q^2-y)(Eq+y),\quad
 D_R=(q^3-y)(Eq^2+y).
\]
The right extension exists, and the next pivot can be bounded above
by its diagonal plus one positive fraction. Thus a sufficient excess is
\[
 g^2-B+\frac{(q-1)C_R/2}
 {q^2-c_0+D_R/(A^2(q^3-c_0))}.
\]
The first term \(g^2-B\) is strictly increasing in \(A\ge R-1\):
its derivative is \(A(q-1)^2/2-(q-y)>0\), since at the boundary
\(g=1+\sqrt{2q-1}>2\) and \(2(q-1)\ge q\).
The positive fraction increases since \(C_R\) increases and
\(D_R/A^2\) decreases. Check at \(A=R-1\), where
\(g^2=(q-1)(E+1)\) and \(3<E<7\) on \(2\le q\le4\).
As \(0<y\le1/q\),
\[
 B-g^2=(1-y)(E-q)+1-y^2\le \max(E-1,1)=E-1.
\]
Use \(C_R\ge E(q^3-1)\) and \(D_R\le (E+1)q^5\).
The positive fraction is at least
\[
 \frac{(q-1)E(q^3-1)/2}
 {q^2-c_0+(q-1)q^5/(4(q^3-c_0))}>\frac9{10}E>E-1.
\]
The strict rational comparison follows by clearing positive denominators:
the required polynomial is
\[
 20q^7-29q^6-37q^5-2q^4+66q^3+19q^2-18q-19,
\]
which at \(q=2+x\) is
\[
 20x^7+251x^6+1295x^5+3488x^4+
 5130x^3+3887x^2+1218x+37.
\]
Thus every interior cut is strict. At \(a_1\) the determinant is
positive, and at \(a_d\) it has sign \((-1)^d\), by the matching
expansion (cover the zero endpoint by an edge). The first \(d-2\)
sign changes give \(d-2\) distinct real roots, the \(j\)-th of
these less than \(a_{j+1}\), all below \(a_{d-1}\).

For the last cut put \(h=q^{d-2},\lambda=Ahc\).
The normalized last-left pivot is \(A(c-1+U_0^{(m)})\), the
right pivot is \(A(q-c)\), and the crossing weight is
\(A^2w_{-1}(y)\). Hence on \(1<c<q\) zeros of \(f_m\) are
precisely the terminal-gap zeros of \(T_d\), with multiplicity;
the nonvanishing analytic factor comes from the two positive
block determinants and their pivots.
At \(c=q\), \(f_m=-w_{-1}<0\). At \(c=1\),
\[
 f_m(1)\le q w_0(y)-w_{-1}(y)
       =-(q-1)(E+y^2)/A^2<0,
\]
also for \(m=0\). The determinant is nonzero at \(a_{d-1}\)
with sign \((-1)^d\): for \(d\ge3\) the left block at its
zero last diagonal has a nonzero determinant of sign
\((-1)^{d-1}\) and the displayed strict negative excess applies;
for \(d=2\) this follows directly from \(T_2(a_1)=b_2\).

If all roots are real, the sum of the \(d-2\) selected lower
roots is at most \(\sum_{j=2}^{d-1}a_j\), whereas the trace is
\(\sum_{j=1}^d a_j\). The remaining two must sum to at least
\(a_1+a_d>2a_{d-1}\) since \(q\ge2\). Thus at least one lies
above \(a_{d-1}\). Every real eigenvalue of the skew-Jacobi
matrix is strictly between its extreme diagonals, by the
Rayleigh identity and irreducibility. So there must be a
terminal-gap zero. Conversely such zeros occur with total
even multiplicity by the equal nonzero endpoint signs.
The \(d-2\) lower roots leave room for exactly two. This
proves the equivalence with \(M_m\ge0\) and, when negative,
exactly one nonreal conjugate pair.

## 3. Bounds, uniqueness, and convergence

Uniformly for \(k\ge0\) in the finite fraction or its limit,
\[
 0\le w_k\le (1-r)r^{2k}/4.                 \tag{1}
\]
For \(E\ge q\), the numerator is at most \(E r^{2k+1}\)
and \(E/A^2<(q-1)/4\). For \(E<q\), the product bound
\((r^k+E r^{k+1})^2/4\le r^{2k}\) suffices because
\(E+1>q\) (here \(q\le4,\ E\ge R(q)>3\)).
Use \(1/A^2\le(q-1)/(4(E+1))\).
The zero tail weight can be included in every finite fraction.

Write \(d_k=c-r^k,\ J_k=d_k+U_k\) for \(k\ge1\).
Every \(J_k\ge d_k>0\). For \(k\ge1\), downward induction
using \(J_k'=1-w_k J_{k+1}'/J_{k+1}^2\) gives
\(0<J_k'\le1\) on \(c\ge1\): \(w_k/d_{k+1}^2<1\)
by (1) and \(r\le1/2\).
Put \(c_*^0=(q+r)/2\). For \(1\le c\le c_*^0\),
\[
 f_m'(c)\ge q+1-2c-\frac{w_0(q-r)}{(c-r)^2}>0 .
\]
Indeed \(G(c)=(q+1-2c)(c-r)^2\) is unimodal (its
derivative is \(2(c-r)(q+1+r-3c)\)), so use the
two endpoints. At \(c=1\) the needed inequality follows
from \(4(1-r)>1+r\); at \(c_*^0\) it follows from
\(q-r>1\), both strict, using \(w_0\le(1-r)/4\).

For \(c\ge c_*^0\), \(d_1\ge(q-r)/2\ge3/4\), and
\[
 w_0/d_1^2\le2/9,\qquad w_0/d_1\le1/6,\qquad
 w_k/d_{k+1}^2\le(2/9)r^{2k}\le1/18\ (k\ge1).
\]
The first bound is equivalent to
\(2(1-r)(1+r)^2-9r^2=(1-2r)(r^2+6r+2)\ge0\);
the second to \(2r\le1\).
Also \(q-c\le d_1\). Downward induction yields
\[
 |J_k''|\le (w_k/d_{k+1}^2)(2/d_{k+1}+1)
     \le11/54<1
\]
whenever the next second derivative has magnitude at most one.
Using \(U_0=w_0/J_1\), differentiation gives
\[
 f_m''=-2+2w_0 J_1'/J_1^2+
       (q-c)w_0(2(J_1')^2/J_1^3-J_1''/J_1^2)
       \le-2+4(2/9)+1/6=-17/18.
\]
For \(m=0\) use the quadratic directly.
The derivative at \(q\) is \(-(q-1)-U_0(q)<0\).
Thus the maximizer is unique and interior to
\([c_*^0,q]\); the terminal zeros are either two simple,
one double, or absent, giving all multiplicity assertions.

The finite fractions with \(y=r^m\) converge uniformly on
\(1\le c\le q\) to the infinite fraction with \(y=0\).
To see this, \(U_k\le r^{2k}/4\), and a change of tail
at each step is contracted by at most
\(w_k/d_{k+1}^2\le1/2\) on this whole interval.
For fixed \(K\), the first \(K\) weights converge; the
tail error is at most \((1/2)^K r^{2K}/4\).
More explicitly the top-fraction error is bounded by
\[
 \sum_{k=0}^{m-1}(1/2)^k
 \frac{|w_k(y)-w_k(0)|}{d_{k+1}}
       +(1/2)^m r^{2m}/4 ,
\]
which goes to zero uniformly since
\(|w_k(y)-w_k(0)|\le A^{-2}(|q-E|r^{k+1}y+y^2)\).
These estimates are locally uniform in the allowed parameters.
Consequently \(M_m\to M_\infty\), and the limit retains the
strong concavity and its unique interior maximizer. The strictly
positive derivative bound at \(c_*^0\) also holds in a small
right neighborhood uniformly in \(m\), and the negative bound at
\(q\) holds in a left neighborhood, so the limiting maximizer
is strictly interior.

The limiting fraction is real analytic locally near these
maximizers in \(c,q,E\). For a complex neighborhood take
\(|r|\le\rho<1\); beyond a fixed depth the diagonal denominators
are bounded below by some \(\eta>0\), the weights have modulus
at most \(\eta^2/4\), and the tail maps preserve denominators
of modulus at least \(\eta/2\). By taking the depth larger
they are strict uniform contractions, giving locally uniform
holomorphic convergence. The remaining finite prefix has
nonzero denominators at the real point and hence on a
smaller neighborhood. This also justifies differentiated
limit estimates when needed.

## 4. Continued-fraction comparison and the finite cutoff

Here is the elementary comparison used throughout. For the same
positive denominators \(d_{k+1}\), suppose two finite weight lists
satisfy \(w'_k\ge w_k\ge0\), with differences
\(\delta_k=w'_k-w_k\) nonincreasing in \(k\), and
\(w_k/(d_{k+1}d_{k+2})<1\).
Pad by zero weights as needed. Backward induction gives
\[
 0\le U'_k-U_k\le \delta_k/d_{k+1}.
                                                        \tag{2}
\]
Indeed the difference is
\[
 \frac{\delta_k-U_k(U'_{k+1}-U_{k+1})}
      {d_{k+1}+U'_{k+1}},
\]
whose numerator is nonnegative by the induction hypothesis
and the budget, and at most \(\delta_k\).
All uses of (2) satisfy the budget by (1):
\(w_k/(d_{k+1}d_{k+2})\le r^{2k}/(4(1-r^2))\le1/3\)
even on \(c\ge1\). Infinite comparisons follow from truncation.

If \(E\ge q\), compare rank \(m+2\) to \(m+3\), writing
\(y'=ry<y\). With \(v=1/A^2\),
\[
 w_k(y')-w_k(y)
  =v(y-y')[(E-q)r^{k+1}+y+y']\quad(-1\le k\le m).
\]
This includes the old zero tail weight at \(k=m\);
beyond that all finite weights are zero. The nonnegative
differences decrease with \(k\).
By (2), on \(c\ge c_*^0\),
\[
 0\le f_m-f_{m+1}
  \le w_{-1}(y')-w_{-1}(y),
\]
since \((q-c)/d_1\le1\). Strictness holds when \(c>c_*^0\)
(the crossing difference is positive). This gives strictly
decreasing maxima, and summing the telescoping crossing
weights proves the error in Theorem 2. The limit criterion
and equality assertions follow.

For \(E<q\), put \(s=q-E>0\). Necessarily \(q>3\), since
\(R(q)>q\) on \(2\le q\le3\); hence \(r<1/3\).
For arbitrary signed differences, positive denominators give
\[
 |U'_k-U_k|
 \le |\delta_k|/d_{k+1}
       +(w_k/d_{k+1}^2)|U'_{k+1}-U_{k+1}|.
\]
Now \(c\ge c_*^0\), so every ratio is at most \(2/9\).
The same difference formula, with \(E-q=-s\), gives
\(|\delta_k|\le v(y-y')(sr+y+y')\) for \(k\ge0\).
Thus
\[
 f_{m+1}-f_m\ge v(y-y')
   \{s-y-y'-(9/7)(sr+y+y')\}>0
\]
whenever \(y+y'\le s/4\), because \(r<1/3\) and
\((9/7)(1/3+1/4)=3/4\).
This gives the exact cutoff. Necessity of \(M_\infty\ge0\)
holds regardless of the sign of \(E-q\), by uniform convergence.

## 5. Monotonicity of the thresholds in E and q

At fixed \(q,y\), increasing \(A\) decreases every normalized
weight. If \(A_1<A_2\), write
\(D_i=A_1^{-i}-A_2^{-i}>0\) for \(i=1,2\).
The weight differences (larger weights minus smaller) are
\[
 \delta_k=(r^k-y)\{r^{k+1}D_1+(r^{k+1}+y)D_2\}.
\]
They decrease with \(k\), including the crossing \(k=-1\).
Equation (2) gives on \(c\ge c_*^0\)
\[
 f_m(A_2)-f_m(A_1)\ge\delta_{-1}-\delta_0
                    \ge(q-1)D_1>0.                 \tag{3}
\]
This bound is uniform in \(m\) and applies to the limit.
For \(y=0\) use the same formula or the parameter
\(\tau=E/A^2\); in that case the increase is at least
\((q-r)(\tau_1-\tau_2)\).

There is also a useful uniform monotonicity in the field
parameter \(q\) at fixed \(E\). Normalize by the squared
gap \((q-1)^2\) and set \(x=(c-1)/(q-1)\).
Every maximizing \(x\) is at least \((1-r)/2\ge1/4\),
so we may maximize on the fixed interval \([1/4,1]\).
The normalized denominators are
\(D_k=x+\sum_{j=1}^k r^j\).
Write \(S_n(r)=1+r+\cdots+r^{n-1}\). For finite \(m\)
the normalized weights are
\[
 V_{-1}=\frac{rS_{m+1}(E+r^m)}{A^2(1-r)},\quad
 V_k=\frac{r^{2k+2}S_{m-k}(Er+r^{m-k})}{A^2(1-r)}
 \quad(0\le k<m).
\]
The normalized function is
\(\phi_m=x(1-x)-V_{-1}+(1-x)\widetilde U_0\).
All weight derivatives in \(r\) are nonnegative.
Consider any interval in \(1/4\le r\le1/2\) where
\(A\ge R(q)-1\), keeping \(E\) fixed.

For \(k\ge1\), (1) gives \(V_k\le1/32\).
Also \(V_k'\le7/12\). To check the latter, the
\(E\)-part of \(V_k\) is coefficientwise dominated by
\(\tau r^{2k+3}/(1-r)^2\), \(\tau=E/A^2\).
Its derivative is at most \(7/16\): it decreases
as \(k\) increases (successive derivative ratio
at most \(2r\)), and using
\(\tau\le(1-r)/(4r)\) at \(k=1\) gives
\(r^3(5-3r)/(4(1-r)^2)\le7/16\).
The other part is bounded by \(1/E\) times this
derivative, since its numerator exponent is at least
\(2k+3\) and increasing it decreases the derivative
on \(r\le1/2\). Here \(E>3\).
Since \(D_k\ge x+r\ge1/2\) and
\(1\le D_k'\le(1-r)^{-2}\le4\), induction gives
\(0<\widetilde J_k'\le6\) for \(k\ge1\):
the lower bound is \(1-(1/32)6/(1/2)^2=1/4\),
and the upper is \(4+(7/12)/(1/2)<6\).

For \(m\ge1\), comparison of the derivatives of
\(r^n/(1-r)\) termwise in \(V_0,V_{-1}\) yields
\[
 V_0'\le (7/12)V_{-1}' .
\]
Here are the exact budgets. The \(E\)-terms pair
exponents \(n+2\) and \(n\), \(n\ge1\), with
derivative ratio at most \(r^2(3-2r)\le1/2\).
The other terms pair \(n+1,n\), \(n\ge2\), with
ratio at most \(r(3-2r)/(2-r)\le2/3\), since
\(4-11r+6r^2=(1-2r)(4-3r)\ge0\).
In \(V_{-1}\) the derivative of the non-\(E\)
part is at most \(1/E\) times that of the \(E\)
part: pair exponents \(n+m,n\), whose derivative
ratio is at most \(r^m(1+m)\le1\). Thus at least
half of the crossing derivative comes from the \(E\)
part, and the claimed \(7/12\) follows.
For \(m=0\) the correction is zero.

Since \((1-x)/D_1\le3/2\) and
\(\widetilde J_1'\ge0\),
\[
 \partial_r\phi_m\le -V_{-1}'+(1-x)V_0'/D_1
                 \le -V_{-1}'/8\le-\tau/8<0.
                                                        \tag{4}
\]
The last bound uses the first \(E\)-term of \(V_{-1}\).
Integration preserves this uniform strict inequality in the
limit. Thus \(M_m/(q-1)^2\), \(M_\infty/(q-1)^2\), and
their infimum increase strictly with \(q\) at fixed \(E\)
throughout the allowed region.

By locally uniform convergence, the infimum
\(M_{\rm all}=\inf_{m\ge0}M_m\) (with its limit included)
is continuous: on any compact parameter neighborhood the
tail differs uniformly little from its limit.
By (3) it increases strictly with \(E\); at \(E=R\)
it is at most zero (rank two), and for large \(E\) it is
positive uniformly in \(m\) by evaluating the midpoint.
This defines the unique closed threshold \(E_{\rm crit}\).
Continuity follows by strict monotonicity and continuity
of \(M_{\rm all}\) (use the variable \(E-R(q)\ge0\) at
the endpoint). For \(q_2>q_1\), \(R(q_2)<R(q_1)\);
at \(E=E_{\rm crit}(q_1)\), (4) makes \(M_{\rm all}\)
strictly positive at \(q_2\), so the new threshold is
strictly smaller.

## 6. The resonance and analytic/finite phases

Let \(q_b\in(3,4)\) be the unique root of
\((q-1)^3=4(q+1)\); \(R(q)\ge q\) iff \(q\le q_b\).
At \(q_b\), \(E=q_b=R(q_b)\), rank three has negative
discriminant by the exact boundary factorization of the
preceding manuscript: \(q_b<3.75<q_0\)
(the former inequality follows by evaluating the cubic).
Hence \(M_\infty<0\) there by the \(E\ge q\) comparison.
At \(q=4,E=4\), the midpoint gives
\(f_\infty\ge9/4-16/9>0\).
The function \(M_\infty(q,E=q)/(q-1)^2\) is strictly
increasing on \([q_b,4]\) by (3) and (4). It has exactly
one zero \(q_{\rm res}\).

The bracket is certified without floating point arithmetic.
For \(q_L=36779852/10^7,\ q_U=36779853/10^7\), set \(E=q\)
and \(c_1=22803685/10^7\). At \(y=0\), truncating the
positive continued fraction after an odd number \(K\) of
weights gives an upper function, and an even \(K\) a
lower function (the tail maps reverse order).
For \(q_L\) use \(K=3\); the exact rational value and
derivative obey
\[
 f^{[3]}(c_1)+(9/17)(f^{[3]\prime}(c_1))^2<0.
\]
The strong concavity bound \(17/18\) makes the left
side an upper bound for the maximum on \([c_*^0,q]\):
maximize the quadratic tangent majorant. The maximum
is on this interval by Section 3, which also applies
to the truncated \(y=0\) functions. For \(q_U\), the
two-weight lower function has \(f^{[2]}(c_1)>0\).
The checker evaluates both inequalities as exact rationals,
including the interval and rank-two hypotheses.

For \(q\le q_b\), \(E=R\ge q\) has negative rank-three
discriminant by the same boundary factorization, so
\(M_\infty(R)<0\). For \(q_b<q<q_{\rm res}\),
\(M_\infty(q,E=q)<0\) and no smaller \(E\) can be
simultaneously real (necessity of the limit and (3)).
For all \(q\le q_{\rm res}\) there is therefore one
root \(E_\infty\ge\max(R,q)\), with equality to \(q\)
only at resonance. The first case of Theorem 2 proves
the exact all-rank criterion and finite simplicity.

At such a maximum the equations \(f_\infty=0\),
\(\partial_c f_\infty=0\) have nonzero Jacobian in
\((E,c)\): \(f_{\infty,E}>0\) by (3), and
\(f_{\infty,cc}\le-17/18\). Analyticity from Section 3
and the implicit function theorem prove the analytic
threshold branch; (4) gives its strictly negative derivative.
The branch extends analytically through resonance locally.

For \(q>q_{\rm res}\), \(E=q\) has \(M_\infty>0\)
and hence a uniform positive lower bound on every
finite \(M_m\). Continuity of \(M_{\rm all}\) and
\(q>R(q)\) yield \(E_{\rm crit}(q)<q\).
The finite cutoff is then locally uniform near that
threshold. At \(E_{\rm crit}\) a finite rank attains
zero. Any active branch with threshold strictly above
\(R\) is analytic by the same Jacobian argument for its
finite fraction, and strictly decreasing by (3),(4).
A locally finite maximum description follows: the cutoff
bounds the candidate ranks, and branches strictly below
the threshold stay inactive. At an equality with \(R\)
the finite functions extend analytically locally by their
positive denominators and nonzero derivatives, even if
the extension lies just below the necessary quadratic
condition; take the maximum with \(R\).

At resonance every finite \(M_m>0\), by strict decrease
to zero. Continuity of each finite \(M_m\) and of
\(E_{\rm crit}\) shows no fixed finite collection can
contain critical ranks for \(q\downarrow q_{\rm res}\)
from above. This proves the claimed divergence.

Finally, on \(2\le q\le4\) the necessary rank-two condition
gives \(A>2\); the real skew-Jacobi eigenvalues lie strictly
above \(A\). The reciprocal substitution therefore maps
every real root to two negative real roots (multiplicities
preserved). Conversely PF-infinity implies real
characteristic roots, by the finite
Aissen--Schoenberg--Whitney characterization. This proves
the PF-infinity statements without any change to the original
source problem or to the original solution count.

## 7. Verification scope

The analytic determinant, continued-fraction, maximum and
implicit-function arguments above are handwritten.
Reproduce from the `sims/` directory:
```
lean -o DualPolarReal97.olean DualPolarReal97.lean
LEAN_PATH=. lean DualPolarTerminal97.lean
python3 check_terminal97.py
```
Lean 4.36.0-rc2: all ten reported declarations passed,
with dependencies only on propext, Classical.choice and Quot.sound.
No sorry or native_decide. The exact rational bracket and scalar
budgets are checked by the accompanying Python and Lean files;
the Lean file also proves the finite continued-fraction order comparison
over `Rat` (the real-valued argument above uses the same
positive-denominator algebra). This is not a claim of
end-to-end formalization of real spectral theory.
Independent review of the analytic bridge and exact source
correspondence remains necessary before a promotion.
