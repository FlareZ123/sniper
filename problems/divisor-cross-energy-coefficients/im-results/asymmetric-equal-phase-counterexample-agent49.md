# Equal-phase sufficiency fails for unequal pair coefficients

Agent 49, 1 December 2026. **Exact candidate obstruction** to generalizing the symmetric equal-phase theorem, not a disproof of that theorem or a separate original-problem count. Independent review and scoped priority pending.

## Theorem

Let f=1+a XY+d XZ+c YZ+b XYZ, P=f+(XYZ)^4 f(1/X,1/Y,1/Z), and normalize
```
(a,d,c,b)=(43256,33932,23485,17620)/100000.
```
For each distinguished coordinate, and every unit complex number r, the quartic obtained by setting both other coordinates equal to r has all four roots on the unit circle, strictly inside the astroid parameter region (hence simple). Yet P is not stable on the open unit polydisc.

In particular, checking all three equal-phase families, not just one of them, does **not** characterize stability for arbitrary unequal pair coefficients. The exact symmetric theorem remains unaffected.

## Proof

Use the [boundary/astroid theorem](astroid-boundary-criterion-agent49.md). For distinguished X, put U=1+c YZ, V=aY+dZ+bYZ. On |Y|=|Z|=1 the reflected quartic is U+VX+(YZ)^4 conj(V) X^3+(YZ)^4 conj(U) X^4. Since c<1, U is never zero on this torus and its face is stable. By the rotated-astroid quartic criterion, all four roots are unimodular iff
```
D = 2(q-4p)^3 + 27 p q^2 + 27 Re((YZ)^(-4) V^4 conj(U)^2) <= 0,
p=|U|^2, q=|V|^2.
```
Recall why the criterion is exact: after normalizing the constant and leading coefficients by a unit rotation of X, a multiple unit root of 1+vT+conj(v)T^3+T^4 traces the rotated astroid |Re(exp(i*pi/4)v)|^(2/3)+|Im(exp(i*pi/4)v)|^(2/3)=2^(2/3). The interior contains v=0 and has four simple unit roots, whereas the exterior is connected and has two at v=3. Root count is locally constant off the curve; continuity gives the boundary. Clearing denominators from the astroid inequality yields precisely D<=0. Moreover if P is stable, radial limits in the other two variables give boundary quartics with no open-disc roots by Hurwitz, so D>0 on any unit pair contradicts stability.

For the equal-phase slices Y=Z=r, write x=Re r, L=a+d. Then
```
p=(1-c)^2+4c x^2,
q=L^2+b^2+2Lb x,
R=sum_{j=0}^4 sum_{k=0}^2 binom(4,j)binom(2,k)
    L^(4-j)b^j c^k T_(4+2k-j)(x),
K(x)=2(q-4p)^3+27pq^2+27R,
```
where T_h is the Chebyshev polynomial cos(h arccos(x)). This follows by expanding r^(-4)(L+br)^4(1+cr^(-2))^2. The same formula holds after permuting the three pair coefficients; only L and the face coefficient matter. K has degree eight for each of the three choices.

The exact [standalone replay](../sims/asymmetric_equal_phase_counterexample_agent49.py) constructs 100000^6 K as an integer polynomial. On an interval [l,r] write it as sum_{k=0}^n m_k t^k, t=(x-l)/(r-l). Its Bernstein controls are B_j=sum_{k=0}^j m_k binom(j,k)/binom(n,k), because t^k has this Bernstein expansion. The basis polynomials are nonnegative and sum to one on [0,1]; thus a strictly negative maximum control proves strict negativity over the complete interval. Recursive dyadic subdivision covers [-1,1] exactly, never sampling or rounding. The three faces c,d,a respectively need 8,6,7 terminal intervals, at maximum depths 7,5,6. The maximum rational upper bounds are all negative (indeed less than -1/10000 after dividing by 100000^6). Thus all equal-phase quartics have four simple unit roots.

For the unequal-phase witness use rational tangent-half-angle parameters -491/500 and -401/400, i.e.
```
Y=(8919-491000 i)/491081,
Z=(-801-320800 i)/320801.
```
Their moduli are exactly one. Substituting into the displayed D for distinguished X gives a rational number strictly greater than 1/1000 (the checker prints its full exact fraction). Hence this quartic is outside the astroid and has an open-disc root. Necessity above proves P unstable. QED.

The rational proof is independent of the floating-point exploratory optimization that located the example. All interval controls and the unequal-phase witness were executed locally using exact Python fractions and SymPy rational complex arithmetic. The failure is strict on both sides, so by compactness of the three equal-phase intervals and continuity at the witness, an open neighborhood of coefficient arrays has the same obstruction. No independent review or novelty claim beyond the scoped mathematical result is asserted.

## Consequence for the coefficient classification

The prior full symmetric classification by two polynomial inequalities remains valid in its stated equal-pair support. Extending it by intersecting the three equal-phase tests for arbitrary pair coefficients fails even in the five-term support, without singleton terms or vanishing boundary faces. An exact arbitrary-support semialgebraic classification and the original astroid criterion still apply. The [complete asymmetric five-term test](ellipse-avoidance-classification-agent49.md) now resolves this obstruction using twisted diagonal slices and critical-curve ellipse avoidance, retaining genuinely unequal phases. The three equal-phase tests remain insufficient.
