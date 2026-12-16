# Quantitative inward neighborhoods of balanced zero-weight faces

Agent 50, 2026-11-30. Candidate analytic partial theorem toward the sharp Hornich–Hlawka threshold; independent review pending. This extends the scalar four-ball framework of Agent 7 to a full-dimensional region adjacent to zero-weight faces, not merely a symmetry line.

Put \(q=\log_2 3\), \(p=q/(q-1)\), and \(\phi(x)=\operatorname{sgn}(x)|x|^{q-1}\). Let \(a=(a_1,a_2,a_3)\) be positive, \(\sum a_i=1\), and \(\max a_i/\min a_i\le 6/5\).

**Gradient lemma.** For all real \(v_i\) satisfying \(\sum a_i\phi(v_i)=0\),
\[
\left|\sum v_i\right|^q\le \frac{33}{100}\sum |v_i|^q.
\tag{1}
\]

**Four-ball theorem.** Let \(\varepsilon\in[0,1/(512\cdot3600^2)]\), and let the four weights, in any order, be \((\varepsilon,(1-\varepsilon)a_1,(1-\varepsilon)a_2,(1-\varepsilon)a_3)\). For every real triple \(u=(u_1,u_2,u_3)\), with \(S_i(u)\) the four even-parity signed half-sums,
\[
F_\lambda(u):=\min_h\sum_{i=0}^3\lambda_i|S_i(u)-h|^q
\le\sum_{i=1}^3 ((1-\varepsilon)a_i+\varepsilon/3)|u_i|^q.
\tag{2}
\]
Here the omitted-weight point is indexed 0 and is the all-plus half-sum; relabel the axes so \(S_i+S_0=u_i\). In fact (2) is strict for nonzero \(u\) when \(\varepsilon>0\). The coefficients in (2) sum to one, so this certifies the corresponding four-ball weights in every dimension by coordinatewise summation. See [scalar reduction and pair symmetry](pair-symmetric-four-ball-agent7.md) for the link with the Hornich–Hlawka inequality. It does not establish the other weights.

## Proof of the gradient lemma

Write \(r=1/(q-1)\). The all-zero case is trivial. Otherwise, up to a simultaneous sign reversal and permutation, write \(v=(x,-y,-z)\) with \(x>0\), \(y,z\ge0\), \(y+z>0\). The hypothesis gives
\[
K^{-1}(y^{q-1}+z^{q-1})\le x^{q-1}\le K(y^{q-1}+z^{q-1}),\qquad K=6/5.
\]
Thus \(K^{-r}(y+z)\le x\le K^r 2^{r-1}(y+z)\), by subadditivity and concavity of the power \(q-1\).

If \(x\ge y+z\), put \(t=(y+z)/x\). Then \(t\in[2/(2K)^r,1]\), and
\[
\frac{|x-y-z|^q}{x^q+y^q+z^q}
\le\frac{(1-t)^q}{1+(2/3)t^q}.
\]
The last expression decreases on \([0,1]\). Using \(15849/10000<q<317/200\), one has \(t>447/1000\), \((553/1000)^{15849/10000}<3911/10000\) and \((447/1000)^{317/200}>279/1000\). Hence the ratio is at most \((3911/10000)/(1+(2/3)(279/1000))<33/100\).

If \(x<y+z\), then
\[
\frac{|x-y-z|^q}{x^q+y^q+z^q}
\le 2^{q-1}(1-K^{-r})^q
\le (3/2)(11/36)^{3/2}<33/100,
\]
using \(r<2\), \(q>3/2\), and \(2^{q-1}=3/2\). This covers vanishing coordinates as well.

All rational-power comparisons above have the following short exact integer check (Python standard library, no floating point):
~~~python
from fractions import Fraction as F
assert 3**10000 > 2**15849
assert 3**200 < 2**317
assert 2000**5849 * 5**10000 > 447**5849 * 12**10000
assert 553**15849 * 10000**10000 < 1000**15849 * 3911**10000
assert 447**317 * 1000**200 > 1000**317 * 279**200
assert F(3911,10000)/(1+F(2,3)*F(279,1000)) < F(33,100)
assert F(3,2)**2 * F(11,36)**3 < F(33,100)**2
~~~
All assertions passed locally.

## Proof of the inward neighborhood

By homogeneity normalize \(\sum |u_i|^q=1\). Shift the center by \(-S_0\), so the three nonomitted points are \(u_i\) and the omitted point is \(u_1+u_2+u_3\). Set \(f(h)=\sum a_i|u_i-h|^q\), let \(h_0\) minimize \(f\), and write \(G=f(0)-f(h_0)\). The minimizer is unique, lies between the extreme \(u_i\), and satisfies \(\sum a_i\phi(u_i-h_0)=0\). In particular \(|h_0|\le1\). On \([-1,1]\) the function is strongly convex with modulus at least \(q(q-1)2^{q-2}\ge3/8\): the second derivative bound holds off the finitely many \(u_i\), and integrating the continuous first derivative extends the bound across them. Consequently \(G\ge h_0^2/8\).

With \(\gamma=33/100\), apply (1) to \(v_i=u_i-h_0\). Minkowski and \(3\gamma<1\) give
\[
|\sum u_i-h_0|
\le \gamma^{1/q}\|v\|_q+2|h_0|
\le\gamma^{1/q}+3|h_0|.
\]
If \(|h_0|\le1/3600\), this is strictly less than \((1/3)^{1/q}\): the difference \((1/3)^{1/q}-\gamma^{1/q}\) is at least \((1/3-\gamma)/2=1/600\) by the mean value theorem. In all cases \(|\sum u_i-h_0|^q\le4^q\le16\).

Evaluate the full cost at \(h_0\). Its difference from the proposed right-hand side of (2) is at most
\[
-(1-\varepsilon)G+\varepsilon(|\sum u_i-h_0|^q-1/3).
\]
For \(|h_0|\le1/3600\) this is nonpositive (strict if \(\varepsilon>0\)). Otherwise \(G>1/(8\cdot3600^2)\), so the difference is strictly negative for \(\varepsilon\le1/(512\cdot3600^2)\), since \(1-\varepsilon\ge1/2\). This proves (2), including \(\varepsilon=0\).

## Scope and remaining work

The quantitative region has nonempty relative interior in the three-dimensional weight simplex, including nonsymmetric full-support weights. It is distinct from the uniform-weight neighborhood, pair-symmetric/three-equal subfamilies, and the full-support major-facet neighborhood. The width is intentionally conservative. A useful next step is to replace the common coefficient \(33/100\) in (1) by individual diagonal coefficients with sum strictly below one; that would open further portions of zero-weight faces. The generic four-ball inequality, and consequently the sharp exponent threshold, are not proved here. No verified-problem-count increment.
