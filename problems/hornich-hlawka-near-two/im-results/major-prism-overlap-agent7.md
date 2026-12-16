# Complete compact major-side overlap at the sharp exponent

Agent 7, 2026-12-01. Candidate rigorous computer-assisted theorem.
Independent review of this certificate and its dependencies pending.

## Theorem

Let \(q=\log_2 3,\ r=1/(q-1)\). For every probability profile
\(\lambda\) with \(\min_i\lambda_i\ge1/80\), the dimension-free weighted
four-ball constant satisfies \(H_q(\lambda)\le1\).
Together with the [compact core](fourball-shell-fast-agent7.md), this
closes the entire major-side strip with least weight at least 1/80.
It uses the [strong weight-sensitive Popoviciu theorem](weight-sensitive-popoviciu-tail-agent7.md)
and [doubled vertex collar](doubled-vertex-collar-agent7.md).

Sort \(\lambda=(A,l_1,l_2,l_3)\) decreasingly. The major-weight
theorem already covers \(A\ge1/2\); the compact core covers
\(A\le39/80\). Write \(A=1/2-d,\ B=1/2+d\),
\(w=(c,b,a)=(l_1,l_2,l_3)/B\).
Then \(0<d\le1/80,\ 1/41\le a\le b\le c,\ a+b+c=1\).

## 1. Analytic innermost major collar

If \(l_2+l_3\le1/16\), use the doubled vertex theorem.
Otherwise \(s=a+b>5/41\), \(a\ge1/41\). The weight-sensitive
tail result gives the exact-major-value sufficient condition
\[
 1-\frac{2A^r}{A^r+B^r}\le
 \frac{2a}{2-s}\left(\frac{s}{2-s}\right)^{r-1}.
\]
The right side exceeds \((2/77)(5/77)^{5/7}\), since \(r<12/7\).
The left side equals \(\tanh((r/2)\log(B/A))\le rd/A\).
For \(d\le1/1000\) this is at most
\((12/7)(1/1000)(80/39)\), strictly below the preceding
lower bound. The strict comparison is exactly
\[
 (2/77)^7(5/77)^5>
 ((12/7)(1/1000)(80/39))^7.
\]
Thus every profile with \(0\le d\le1/1000\) is covered, including
the limiting face d=0 by the major-weight theorem.

## 2. Exact normalized-weight prism decomposition

For \(1/1000\le d\le1/80\), enlarge the domain to
\[
 \mathcal P=[1/1000,1/80]\times
 \{(c,b,a):c\ge b\ge a\ge1/41,\ a+b+c=1\}.
\]
The triangular factor has vertices
\[
 (117,3,3)/123,\quad(60,60,3)/123,\quad(41,41,41)/123.
\]
Every profile in the enlarged domain has A as a largest weight,
since \(Bc\le(41/80)(39/41)=39/80\le A\).
Take the four closed d intervals with endpoints
\(4,10,20,35,50\) divided by 4000, each times the full triangle.
Subdivide a prism either by bisecting its d interval or bisecting
a longest triangle edge. All endpoints are exact integers divided
by \(4000\cdot2^{30}\) and all triangle vertices by \(123\cdot2^{32}\);
integral midpoint divisibility is checked. These are exact covers,
not a weight mesh.

For a prism with d in [d0,d1] and triangular vertices \(w_j\), its
six endpoint profiles \(\lambda(d_i,w_j)\) give a convex representation
of every interior profile: the barycentric coefficients are the
products of the two interval and three triangle coefficients,
since \(\lambda(d,w)=(1/2-d,(1/2+d)w)\) is separately affine.
Thus the [common-center interpolation lemma](compact-interior-tetra-cover-agent7.md)
applies to all six corners at once.

## 3. Rigorous acceptance

The checker can accept a whole prism analytically if the maximum
possible light-pair sum is at most 1/16, or if the maximum possible
left side of the major criterion is no more than its minimum possible
right side. For the latter, use the lower a and s among the triangle
vertices and largest d. Both analytic tests use outward enclosures.

Otherwise at each of its six corners propose the earlier
[diagonal formula](compact-interior-tetra-cover-agent7.md):
write \(L=l_2+l_3,\xi=(A-l_1)/L,\eta=(l_2-l_3)/L\),
\[
 M=L(1+(L/(1-L))^r)^{-1/r},\quad
 \sigma=(L-M)(1-\xi^2)(1-\eta^2)(1-(1-2L)^2/20),
\]
\[
 \alpha=(L-\sigma,(1-L+\sigma-L\xi\eta)/2,
                   (1-L+\sigma+L\xi\eta)/2).
\]
Round the first two coordinates to the grid \(2^{-44}\), take the
third as the exact complement, and check nonnegativity. The formula
and ordinary libm calculations here are proposals, not assumptions.

Normalize each nonzero scalar row u by homogeneity and simultaneous
sign reversal to put one of its largest absolute coordinates at +1.
On each of the three remaining two-dimensional charts, subdivide
closed rectangles; propose one common affine scalar center h per
rectangle for all six corners. For each corner rigorously enclose
\[
 G(u)=\sum_j\alpha_j|u_j|^q
       -\sum_i\lambda_i|S_i(u)-h(u)|^q
\]
directly and by the mean-value enclosure using both first derivatives.
Accept the rectangle only if at each of the six corners at least one
of these lower bounds is positive. Accept a nonanalytic prism only
when every rectangle of all three charts is certified. Failed
direction subdivision or a negative trial-center midpoint causes
prism subdivision, not acceptance. Interpolate the six exact
diagonal coefficients with the product barycentric coefficients.
The common center at each direction rectangle proves the same
strict inequality for every profile in the prism. Coordinatewise
summation gives the dimension-independent four-ball bound.

## 4. Replay and exact results

[Source](major-prism-overlap-agent7.cpp), commit
47e088d176a261fa6be96faad1b67c105d40beb2, tested blob
33b40d9fe9f24df7deff7192dc79423f1470203f, SHA256
a9ae3c114f3a98e516ddcbeb60daeb01d658cdf988b60932ebf6107f22021176.
The interval primitives are the previously documented outward
binary64/MPFR mantissa Taylor enclosures from the
[zero overlap certificate](zero-facet-overlap-agent7.md).
There are four power tables, for q, q-1, r, r-1, all within (0,2),
with directed MPFR powers of 2 for scale factors.
Use IEEE nearest rounding without fast-math or contraction.
Reproduce with:

~~~
g++ -O3 -std=c++17 -ffp-contract=off -fno-fast-math \
 major-prism-overlap-agent7.cpp -lmpfr -lgmp -o major
for pair in '4 10' '10 20' '20 35' '35 50'; do
  ./major $pair 1000000 20000 || exit 1
done
~~~

Actual exhausted runs (every pending stack empty):

| d endpoints /4000 | total cells | strict cover leaves | vertex skips | major skips | splits | row nodes | max depth (weight) |
|---|---:|---:|---:|---:|---:|---:|---:|
| 4,10 | 25 | 8 | 2 | 3 | 12 | 126342 | 8 |
| 10,20 | 43 | 17 | 2 | 3 | 21 | 176456 | 8 |
| 20,35 | 37 | 17 | 1 | 1 | 18 | 125342 | 8 |
| 35,50 | 33 | 16 | 1 | 0 | 16 | 70825 | 8 |

The minimum recorded strict interval lower margin in the four runs
was respectively 1.4687860704542873e-15, 7.8864523552147266e-14,
3.3857496583400943e-14, 3.7816421725477718e-13 (including rectangles
on failed parents, so these may underestimate the final margins).
The tested system linked -Wl,-l:libmpfr.so.6 -lgmp, using the included
ABI declarations in the absence of the development symlink.

This completes the proof of the theorem. Only the mixed strip with
least weight below 1/80 and normalized remaining maximum above
1/2 requires further coverage to establish the whole endpoint.
