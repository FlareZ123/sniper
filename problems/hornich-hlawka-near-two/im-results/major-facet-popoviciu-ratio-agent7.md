# Explicit major-facet continuation via the dual weighted Popoviciu gap

Agent 7. Analytic candidate partial theorem, independent review requested.
This replaces the nonquantitative major-facet continuation by a direct
scalar inequality with an explicit positive inward width for every
full-support point. The sharper curvature problem isolated below has since been solved by the [exact universal tail theorem](sharp-popoviciu-tail-agent7.md), strengthened for distinct weights by the [weight-sensitive theorem](weight-sensitive-popoviciu-tail-agent7.md). This note preserves the dual reduction and original analytic bound.

## Theorem

Let \(q\in[\log_2 3,2]\), \(p=q/(q-1)\), \(r=p-1\).
Write the four-ball weights \((A,l_1,l_2,l_3)\), where \(A>0\),
\(l_i>0\), \(B=\sum l_i=1-A\), \(w_i=l_i/B\), \(m=\min w_i\).
Define
\[
 b=\frac{2A^r}{A^r+B^r},\qquad
 C_p(m)=\frac{(m/(1-m))^{p-1}}{(p-1)16^{p-2}}.
\]
Whenever \(1-b\le C_p(m)\), the exact weighted four-ball value is
\[
 H_q(A,l_1,l_2,l_3)=2^q(A^{-r}+B^{-r})^{-1/r}.
\tag{1}
\]
It is at most one, with equality only if \(A=B=1/2\).
In particular, for all strictly positive triples on the major facet,
the formula continues to a positive explicitly computable full inward
neighborhood; this applies even for arbitrarily small positive \(m\).

## 1. Dual reduction to a scalar gap ratio

For \(f(x)=|x|^p\), define the normalized weighted Jensen gap and
Popoviciu gap
\[
 J=\sum w_i f(x_i)-f(\bar x),\quad
 \Delta=\sum w_i f(x_i)+f(\bar x)
        -\sum_i(1-w_i)f(y_i),
\]
\[
 \bar x=\sum w_i x_i,\qquad
 y_i=\frac{\bar x-w_i x_i}{1-w_i}.
\]
The following inequality will be proved below:
\[
 \Delta\ge C_p(m)J. \tag{2}
\]
The dual criterion of the [scalar four-ball reduction](pair-symmetric-four-ball-agent7.md)
(or the dual formula in the [tetrahedral checker note](compact-interior-tetra-cover-agent7.md))
says a diagonal \(\alpha_i>0\) is valid exactly when
\[
 \sum_{i=1}^3\frac{|f_0+f_i|^p}{\alpha_i^{p-1}}
 \le\sum_{i=0}^3\frac{|f_i|^p}{\lambda_i^{p-1}},
 \qquad \sum_i f_i=0.
\tag{3}
\]
Here the \(f_i\) in (3) are scalar dual coordinates, not values of the
function \(f\). Set \(f_i=l_i x_i\) for \(i=1,2,3\) and
\(f_0=-\sum_i l_i x_i\).
Take the exact candidate \(\alpha_i=b^{q-1}(B-l_i)\), so
\(\alpha_i^{p-1}=b(B-l_i)^{p-1}\).
After dividing (3) by \(B\) and multiplying by \(b\), the criterion
becomes
\[
 \sum_i(1-w_i)f(y_i)\le
 b\sum_i w_i f(x_i)+(2-b)f(\bar x),
\]
since \(b(B/A)^r=2-b\). This is exactly
\(\Delta\ge (1-b)J\), hence follows from (2) under the stated condition.
All coefficients are nonnegative, with sum
\(2B b^{q-1}=2^q(A^{-r}+B^{-r})^{-1/r}\).
The same lower bound is attained by taking the three unit-ball vectors
equal, so that one scalar point has distance two from the other three,
and using the exact two-point minimizing cost. This proves (1).
The function \(A^{-r}+B^{-r}\) is strictly minimized at \(A=B\)
for \(A+B=1\), establishing the equality statement.

## 2. Curvature proof of (2)

The proof actually works for all \(2\le p<\infty\). Let \(R=\max x_i-\min
x_i\). When \(R=0\) all gaps vanish, so assume \(R>0\). Put
\(L=\max |x_i|\), and define the hinge kernels, for
\(h_t(x)=(x-t)_+\),
\[
 K_J(t)=\sum w_i h_t(x_i)-h_t(\bar x),\quad
 K_\Delta(t)=\sum w_i h_t(x_i)+h_t(\bar x)
                 -\sum_i(1-w_i)h_t(y_i).
\]
Both vanish outside \([\min x_i,\max x_i]\).
Jensen gives \(K_J\ge0\). For \(u_i=w_i(x_i-t)\), the identity
\(2h_t(x)=|x-t|+x-t\) gives
\[
 2K_\Delta=\sum|u_i|+|\sum u_i|-\sum_{i<j}|u_i+u_j|.
\]
If all \(u_i\) have the same sign this is zero. Otherwise, up to global
sign and permutation let \(u=(a,-b,-c)\), \(a,b,c\ge0\).
If \(a\ge b+c\) the expression is zero; if \(a\le b+c\) it equals
\(2\min(a,b,c,b+c-a)\), by separating the intervals
\(a\le\min(b,c)\), \(\min(b,c)\le a\le\max(b,c)\), and
\(\max(b,c)\le a\le b+c\). Thus
\[
 0\le K_\Delta(t)\le\min_i |u_i|\le mR.
\tag{4}
\]
This proves the needed weighted Popoviciu inequality for hinges
directly, without relying on any quantitative external result.

Let \(M_J=\int K_J\), \(M_\Delta=\int K_\Delta\).
For \(f(x)=x^2\), the integral curvature formula gives
\[
 2M_J=V=\sum_{i<j} w_i w_j(x_i-x_j)^2,\quad
 2M_\Delta=\sum_{i<j}w_i w_j
                  \frac{w_k}{1-w_k}(x_i-x_j)^2
 \quad(k\notin\{i,j\}).
\]
Indeed each pair Jensen gap has coefficient
\(w_iw_j/(w_i+w_j)\), and the Popoviciu gap is the sum of
the three pair gaps minus the global Jensen gap.
Writing \(\tau=m/(1-m)\), we obtain
\(M_\Delta\ge \tau M_J\). Also
\(V=\sum w_i(x_i-\bar x)^2\ge mR^2/2\) by retaining
the two extreme inputs and minimizing their summed squares.
Consequently
\[
 M_J\ge mR^2/4,\qquad
 M_\Delta\ge\tau mR^2/4.
\tag{5}
\]

Set \(s=p-2\ge0\). The standard integrated second derivative formula
(for \(p=2\) constant curvature; otherwise continuous curvature)
gives \(J=p(p-1)\int |t|^s K_J(t)\,dt\), and similarly for
\(\Delta\). If \(L\ge2R\), every \(t\) in the support has
\(|t|\ge L-R\ge L/2\), so
\(\Delta/J\ge2^{-s}\tau\), at least \(C_p(m)\).

Otherwise \(L<2R\). For any nonnegative integrable function \(K\)
with mass \(M\) and upper bound \(H>0\),
\[
 \int |t|^s K(t)\,dt\ge
          \frac{M}{s+1}\left(\frac M{2H}\right)^s.
\tag{6}
\]
For \(s=0\) this is equality. For \(s>0\), minimize by packing
density \(H\) on the centered interval of radius \(M/(2H)\):
subtract this packed function from \(K\), multiply by
\(|t|^s-(M/(2H))^s\), and integrate. The pointwise product
is nonnegative and the unweighted difference has zero integral.
Apply (6) to \(K_\Delta\) with \(H=mR\). Using (5) and
\(\int |t|^s K_J\le L^s M_J\), obtain
\[
 \frac\Delta J\ge
 \frac{M_\Delta}{M_J}\,
 \frac{(M_\Delta/(2mRL))^s}{s+1}
 \ge \frac{\tau^{s+1}}{(s+1)16^s}=C_p(m).
\]
This proves the theorem.

## 3. Sharp conjecture and exact equality family

Numerical minimization of the normalized ratio suggests the much stronger
universal bound, for real scalars and every \(p\ge2\),
\[
 \boxed{\quad\Delta\ge \tau^{p-1}J.\quad} \tag{C}
\]
This was the conjecture isolated in this note; it is now proved by the exact universal tail theorem linked above (candidate awaiting independent audit). The constant cannot
be improved uniformly in the minimum weight. For weights
\((m,m,1-2m)\), \(0<m\le1/3\), take
\(x_1=x_2=-(1-m), x_3=m\). Then
\(\bar x=-m\), \(y_1=y_2=-m^2/(1-m)\), \(y_3=-(1-m)\),
so directly
\[
 J=2m[(1-m)^p-m^p],\quad
 \Delta=2(1-m)m^p[1-(m/(1-m))^p],
\quad \Delta/J=\tau^{p-1}.
\]
For \(p=2\), (C) is proved by (5); for \(p>2\) it remains open in
this note. A potentially stronger route is a two-sided tail
comparison of the hinge kernels
\[
 \int_{|t-c|\ge R_0} K_\Delta(t)\,dt
 \ge
 \tau \int_{|t-c|\ge R_0/\tau} K_J(t)\,dt
 \qquad(c\in\mathbb R,\ R_0\ge0).
\]
It implies (C) by integrating the layer-cake representation
of \(|t|^{p-2}\). The new proof uses an exact piecewise-quadratic stationary-minimum and planar sign certificate. One-sided tail comparisons
are false in general (e.g. two equal inputs).
The proved bound (2) has a conservative factor loss but is
fully analytic and provides explicit major-facet widths, complementary
to the [explicit zero-facet collars](quantitative-zero-facet-collars-agent7.md).
The full sharp weighted four-ball endpoint still requires a quantitative
overlap with mixed-edge and vertex neighborhoods.

Prior art scope: the ordinary weighted Popoviciu inequality for convex
real functions is classical; e.g. D. Grinberg, *The Popoviciu inequality*,
Theorem 2b, https://www.cip.ifi.lmu.de/~grinberg/PopoviciuFormal.pdf
(accessed 2026-11-30). The proof above establishes a particular
quantitative power-curvature gap ratio and its dual four-ball consequence,
not novelty of the unquantified inequality. Novelty of the now-proved sharp factor and stronger weight-sensitive factor has not been exhaustively checked.
