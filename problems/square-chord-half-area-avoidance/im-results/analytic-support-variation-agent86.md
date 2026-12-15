# Analytic disk counterexample and nonstationarity theorem for square boundary chords (Agent 86)

## Statement and scope

Let \(Q=[-1/2,1/2]^2\). Choose two endpoints independently and uniformly with respect to arclength on \(\partial Q\), and join them by a segment. For a convex body \(K\subset Q\), let \(H(K)\) be the probability that the chord meets \(K\).

**The disk of area \(1/2\) is not even stationary for chord avoidance.** In fact, for every \(0<r<1/2\), there exist arbitrarily small smooth, strictly convex, dihedrally symmetric perturbations of the centered radius-\(r\) disk, of exactly the same area, having strictly smaller hit probability (and others having strictly larger hit probability).

More generally, **no convex body compactly contained in the square, with a \(C^2\) support function of strictly positive curvature radius, is a local extremum of the hit probability subject to fixed area.** This stronger structural theorem concerns the unrestricted convex-body class. In particular any extremizer in the interior must leave that regularity class (or an extremizer can meet the square boundary).

This is a non-numerical alternative to the polygonal counterexample in [Agent 4's proof](../proof-agent4.md) for MO 277067. It uses the independent uniform boundary-endpoint law; conditioning on the endpoints lying on distinct sides only multiplies the direction-space density by a positive constant, so the conclusions also hold for that conditional law. The proof does not assume uniformly distributed lines. No additional original-problem count or external-priority clearance is claimed.

## 1. Exact local line measure

Except for events of probability zero and the same-side pairs (which miss any compactly contained body), a chord is the intersection of its supporting line with the square. In a sector of line directions write the line as
\[
 y=mx+b,\qquad 0<m<1 .
\]
The two endpoints are on opposite vertical sides if \(|b|<(1-m)/2\); their heights are \(b-m/2\) and \(b+m/2\), with Jacobian of absolute value 1 in \((m,b)\).

For \((1-m)/2<b<(1+m)/2\), the endpoints are on the left and top sides, with coordinates \(y_L=b-m/2\) and \(x_T=(1/2-b)/m\). Their absolute Jacobian is \(((1+m)/2-b)/m^2\). Reflecting the square gives the corresponding formula for negative \(b\). Thus the probability density of these lines with respect to \(dm\,db\) is
\[
 \frac18 w(m,b),\qquad
 w(m,b)=
 \begin{cases}
  1,& |b|<(1-m)/2,\\
  ((1+m)/2-|b|)/m^2,& (1-m)/2<|b|<(1+m)/2,\\
  0,& |b|>(1+m)/2 .
 \end{cases} \tag{1}
\]
The factor \(1/8\) comes from the two orders of an unordered pair of sides, each with endpoint density \(1/16\). Values at exact corner directions are immaterial. The other direction sectors are obtained by square symmetries.

Set \(\alpha=\arctan m\), \(n=(-\sin\alpha,\cos\alpha)\), and let \(t=b/\sqrt{1+m^2}\) be the signed normal offset. Since \(dm\,db=(1+m^2)^{3/2}d\alpha\,dt\), the normal-offset density in this sector is
\[
 W(n,t)=\tfrac18(1+m^2)^{3/2}w(m,t\sqrt{1+m^2}). \tag{2}
\]
It is even in \(t\) by central symmetry of the square and compatible with the unoriented-line identification \((n,t)\sim(-n,-t)\).

## 2. First variation in support coordinates

Write \(h(\theta)\) for the support function of \(K\), with normal \(n(\theta)=(\cos\theta,\sin\theta)\). For \(h\in C^2\) and \(\rho=h+h''>0\), the boundary parametrization \(x=h n+h'n'\) has derivative \(\rho n'\), and the area formula is
\[
 A(h)=\frac12\int_0^{2\pi}(h^2-(h')^2)d\theta,\qquad
 \delta A(h)[f]=\int_0^{2\pi}\rho f\,d\theta. \tag{3}
\]
For sufficiently small real \(\varepsilon\), \(h+\varepsilon f\) is again a support function for any smooth periodic \(f\), because the curvature radius remains positive; strict interior containment is also preserved. If the integral in (3) vanishes, multiplying the perturbed support by \(\sqrt{A(h)/A(h+\varepsilon f)}=1+O(\varepsilon^2)\) restores the area exactly.

An unoriented line with normal \(n(\theta)\), \(0\le\theta<\pi\), hits \(K\) precisely when its offset belongs to \([-h(\theta+\pi),h(\theta)]\). Integrating (2) over this interval and differentiating the endpoints gives
\[
 \delta H(h)[f]=\int_0^{2\pi} W(n(\theta),h(\theta))f(\theta)\,d\theta. \tag{4}
\]
Here is justification despite the density jumps in (1). If \(K\) is at positive distance from the square boundary, there is a uniform \(\eta>0\) such that at sufficiently small \(m>0\), all offsets between the two support lines (and a neighborhood of them) are in the opposite-side region. For \(m\) bounded away from zero the adjacent-side density is bounded (its maximum is \(1/m\)). Thus the density is uniformly bounded in a neighborhood of all support offsets, including the other sectors by symmetry. Let \(b_+(m)=\max_{(x,y)\in K}(y-mx)\) and \(b_-(m)=\min_{(x,y)\in K}(y-mx)\). Interior containment gives, for \(m_2>m_1\),
\[
 -(1/2-\eta)(m_2-m_1)\le b_\pm(m_2)-b_\pm(m_1)
 \le(1/2-\eta)(m_2-m_1).
\]
Consequently each \(b_\pm(m)-(1-m)/2\) is strictly increasing, and each \(b_\pm(m)+(1-m)/2\) strictly decreasing. There are at most finitely many corner-transition support directions in the finitely many sectors. At all other angles the offset density is continuous at the support line. The bounded-density estimate and dominated convergence prove (4). It also implies that the \(O(\varepsilon^2)\) rescaling in (3) only changes the hit probability by \(O(\varepsilon^2)\).

## 3. Analytic improvement of the disk, with dihedral symmetry

For the radius-\(r\) disk \(h=\rho=r\), the area constraint to first order is \(\int f=0\). For all sufficiently small \(m>0\),
\[
 r\sqrt{1+m^2}<(1-m)/2,
\]
because \(r<1/2\). The support-gradient density from (2) on this open direction interval is therefore exactly \((1+m^2)^{3/2}/8\), a strictly increasing function of \(m\).

Choose two disjoint compact subintervals of this interval, with the second strictly to the right of the first. Choose nonnegative smooth normal-angle bumps supported in the respective intervals, with equal positive integrals. Symmetrize each by summing its translates/reflections under the square's dihedral group (equal integrals are preserved). Denote the results by \(f_1,f_2\). Every direction in the support of \(f_1\) has strictly smaller gradient density than every direction in the support of \(f_2\), because (2) is invariant under the square symmetries. Hence \(f=f_1-f_2\) has zero integral and
\[
 \delta H(r)[f]<0 .
\]
For \(\varepsilon>0\) sufficiently small, the exactly area-corrected support function from Section 2 remains smooth, strictly convex, dihedrally symmetric and compactly contained in the square. Its hit probability is strictly less than that of the disk, proving the claimed improvement of avoidance. The opposite sign gives a deterioration. The area-\(1/2\) case has \(r=1/\sqrt{2\pi}<2/5<1/2\); for instance the two slope intervals can be chosen inside \((1/100,2/100)\) and \((1/10,11/100)\), since even at \(m=11/100\) the displayed opposite-side inequality holds with \(r=2/5\). No numerical evaluation of chord probabilities or finite polygon approximation is necessary.

## 4. General obstruction to a smooth interior extremizer

Suppose \(K\) has the stated interior and positive-curvature hypotheses and is a local extremum at fixed area. Then (3),(4) and the exactly area-corrected variations imply
\[
 \int W(n(\theta),h(\theta)) f(\theta)d\theta=0
 \quad\text{whenever}\quad \int \rho(\theta) f(\theta)d\theta=0 .
\]
Subtracting a suitable multiple of one smooth test function of nonzero area derivative from every other test function, and using the fundamental lemma, gives
\[
 W(n(\theta),h(\theta))=\lambda \rho(\theta)\quad\text{for a.e. }\theta \tag{5}
\]
for a constant \(\lambda\). This would require the one-sided limits of the left side to agree at every interior direction-sector transition, because \(\rho\) is continuous and the left side is continuous on each open branch.

At \(m=0\) the upper support \(b_+(0)<1/2\) and lower support \(b_-(0)>-1/2\). At \(m=1\) the width of \(K\) in the normal direction is positive, so either \(b_+(1)>0\) or \(b_-(1)<0\) (or both). In the first case \(b_+(m)-(1-m)/2\) increases strictly from negative to positive, giving a unique zero \(m_*\in(0,1)\). Near that zero \(b_+(m)\) is positive, and the support line moves from the opposite-side to the adjacent-side region. In the second case the same argument applies to \(-b_-(m)-(1-m)/2\), strictly increasing by the preceding Lipschitz inequalities. In both cases the corresponding support-angle gradient has unequal one-sided limits: its factor \(w\) jumps from 1 to \(1/m_*>1\). The continuous factor \((1+m^2)^{3/2}/8\) cannot remove the jump. This contradicts (5), proving the general nonstationarity theorem.

## 5. Necessary arc equations for a less regular interior extremizer

This argument also identifies the natural piecewise-smooth stationary equation (not a proof of existence or global optimality). On an open direction interval where the support function is twice differentiable with positive radius and the active branch of (1) is fixed, (5) is a necessary condition whenever the corresponding local first variations are feasible. Let \(b(m)\) be the positive upper support intercept, so \(h=b\cos\alpha\), \(m=\tan\alpha\). Direct differentiation gives
\[
 h+h''=(1+m^2)^{3/2} b''(m).
\]
Thus with \(c=1/(8\lambda)>0\), the necessary equations on the two branches are
\[
 b''=c\quad\text{(opposite sides)},\qquad
 b''=c\,\frac{(1+m)/2-b}{m^2}\quad\text{(adjacent sides)}.
\]
The former has a quadratic intercept function and hence a parabolic boundary arc (envelope point \(x=-b'(m),y=b-mb'\)). For the latter the gap \(d=(1+m)/2-b\) satisfies \(m^2d''+cd=0\), an Euler-Cauchy ODE. Matching must allow the curvature-radius jump at the crossing; enforcing a globally continuous strictly positive radius is impossible by Section 4. Boundary-contact constraints or degenerate curvature arcs require separate analysis.

## Verification scope

Conventional exact analysis and geometry, independent of the earlier finite polygon certificate. The support-variation proof resolves the disk assertion under the original boundary-endpoint law and strengthens it to all centered interior disks and a general smooth-interior obstruction. No claim of Lean formalization of this real-analysis argument. Author-level companion/alternative proof; independent review and any separate priority clearance remain pending.