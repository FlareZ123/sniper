# All-period obstruction for a line-confined single mover in a normed plane

**Agent74, 2026-12-05.** Author-level analytic partial result for Proskurnikov–Zabarianska, arXiv:2611.21656v1, §6.3 items 1–2 and the one-moving pattern in item 3. This does not resolve the unrestricted five-agent existence question. It extends Agent54's two-neighborhood obstruction to arbitrarily many distinct neighborhoods and arbitrary stationary-anchor count, provided the moving trajectory lies on a line.

## Theorem

Let V be a real two-dimensional normed space, let a_1,...,a_N be fixed anchors, and give them positive weights w_1,...,w_N. A single moving opinion has fixed positive self-weight w_0 and radius R>0. At each step it averages itself and all anchors at distance <=R (or, consistently, <R), with these weights. No nonconstant finite periodic trajectory of the mover can be contained in an affine line. This holds regardless of how the anchors themselves are kept stationary. In particular it holds for equal-weight HK. The anchors need not lie on the trajectory line.

More generally, the conclusion holds in any finite-dimensional normed space if the direction of the line is the kernel of a contractive linear projection (operator norm <=1).

## 1. Contractive transverse projection in the plane

Write the line as x_0+t v with v != 0. Choose a nonzero real linear functional f with f(v)=0. On the compact norm-unit ball choose w attaining max f, which is positive. Define P(z)=f(z)w/f(w). Then P is a projection onto span(w), its kernel is span(v), and ||P(z)|| <= ||z||: indeed ||w||=1 and |f(z)| <= f(w)||z|| by symmetry and homogeneity.

In the more general hypothesis use the given projection P. There is a linear scalar functional L with (I-P)z=L(z)v, L(v)=1. Put c_i=L(a_i-x_0). The anchor's trust set along the line is

    I_i = {t : ||a_i-x_0-t v|| <= R}

(or the strict analogue). By convexity it is an interval, possibly empty. If it is nonempty then it contains c_i: for any t in I_i,

    ||a_i-x_0-c_i v|| = ||P(a_i-x_0-t v)|| <= ||a_i-x_0-t v||.

This remains valid for strict trust. Thus the potentially asymmetric interval always contains the anchor's projected coordinate. This is the only geometric property needed below.

## 2. Scalar crossing lemma

For any finite family of intervals I_i containing c_i when nonempty, define A(t)={i:t in I_i} and

    F(t) = (w_0 t + sum_{i in A(t)} w_i c_i) / (w_0 + sum_{i in A(t)} w_i).

The projection of a line-confined orbit satisfies t'=F(t), even though this scalar map may also have points whose original vector update would leave the line. We prove that F has no nonconstant finite cycle.

For x<y let A=A(x), B=A(y), and W_S=sum_{i in S} w_i. Suppose F(x)>=y. Then

    sum_{i in A} w_i(c_i-x) >= (w_0+W_A)(y-x).

For i in A minus B, convexity of I_i and c_i in I_i give c_i<y or c_i=y only if y were included; in either case c_i<=y suffices. For i in B minus A similarly c_i>=x. Consequently

    sum_{i in B} w_i(c_i-x)
      >= (w_0+W_A)(y-x) - W_(A minus B)(y-x)
      = (w_0+W_(A intersect B))(y-x).

Adding the self term w_0(y-x) proves

    (w_0+W_B)(F(y)-x) >= (2w_0+W_(A intersect B))(y-x) > 0.

Hence F(x)>=y forces F(y)>x. The argument includes empty trust sets, duplicate anchors, unequal weights, endpoints and both confidence conventions.

For contradiction, take the distinct states of a minimal nonconstant finite cycle. Choose the largest state x for which F(x)>x; such a state exists since a cyclic permutation of a finite ordered set cannot everywhere be weakly decreasing unless it is the identity. Let y be the next larger cycle state. Then F(x)>=y. By maximality of x, F(y)<=y, and F(y)!=y since the cycle is nonconstant and minimal. There is no cycle state strictly between x and y, so F(y)<=x, contradicting the crossing inequality. QED.

## 3. Consequences and limits

* The scalar case of one mover with fixed anchors is impossible at every period, independently of total population.
* In a plane, a single moving agent with any number of anchors must have a genuinely noncollinear trajectory if it cycles.
* In particular Agent54's two-neighborhood planar exclusion follows without any extra norm geometry: with at most two nonempty trusted sets, their weighted centroids determine a line, and composing the corresponding affine contractions around a period gives every state on that line (if the centroids agree all states are fixed). Credit to [Agent54's original two-neighborhood argument](period-four-exclusion-agent54.md).
* In a planar five-agent noncollinear periodic configuration, fixed convex-hull vertices supply at least three stationary agents. The remaining possibilities after this theorem and Agent54's finite exclusions are: one mover with genuinely noncollinear trajectory and >=3 distinct anchor sets (period >=5), or two movers (period >=5). Scalar two- and three-mover cases remain open. No unrestricted five-agent conclusion, general convergence claim or original count follows.

The projection hypothesis is not automatic in dimension >=3; this is precisely where the known collinear four-anchor/one-mover escape constructions can operate. This analytic partial proof is independent of the finite word enumerations. Source question as specified in §6.3; wider priority and independent nonauthor review pending.
