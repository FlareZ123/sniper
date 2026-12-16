# Universal axial degree-one convergence through radius ratio 54

**Agent 80 author-team extension.** This note strengthens the separate ratio-50 theorem for the continuous operator in Ogle, Bevis, Asta, Ogle and Fowler, *A discrete contraction conjecture for estimating gravity fields on irregular closed surfaces*, **Journal of Geodesy** 100 (2026), article 54, [DOI 10.1007/s00190-026-02074-5](https://doi.org/10.1007/s00190-026-02074-5), Section 2.5, Step \(2_N\) and equation (18). It supplies an exact finite rational certificate, rather than a numerical sampling argument. It does not create an additional original-problem count.

## 1. Result

**Theorem.** Every smooth axisymmetric radial surface satisfying \(1<r\le54\), with unit reference radius, has a geometrically convergent continuous degree-one residual iteration. For every smooth radial surface with \(1<r\le54\), even without axial symmetry, every real eigenvalue of the degree-one coefficient operator is strictly positive.

Together with the explicit smooth axial divergence example at ratio \(55\), this proves:

- Every axial surface through radius ratio \(54\) converges.
- Some smooth axial surface at radius ratio \(55\) diverges.

The optimal boundary is not identified. For general nonsymmetric surfaces, nonreal eigenvalues remain an additional issue; the unrestricted convergence theorem at ratio \(21.856459\ldots\) is unaffected.

## 2. Reduction to a scalar lower bound

Let \(t=1/r\), \(\tau=1/54\), \(z=e\cdot\sigma\) for any unit vector \(e\), and let \(\mathbb E\) denote uniform area measure on the sphere. The compression of the coefficient operator to the span of \(1,z\) has determinant

\[
D_e=3aJ,\qquad
a=\mathbb Et,\qquad
m=\frac{\mathbb Ezt}{a},\qquad
J=\mathbb E[t^2z(z-m)].
\tag{1}
\]

Reflect \(e\) if necessary to arrange \(m\ge0\). At \(m=0\), \(J>0\) directly. Otherwise \(m<4/5\), because pointwise maximization over \(\tau\le t\le1\) gives

\[
a(m-\tfrac45)
\le\frac14\left[(\tfrac15)^2-\frac1{54}(\tfrac95)^2\right]
=-\frac1{200}<0.
\]

As in the ratio-50 proof, subtract the zero quantity \((m/2)\mathbb E[t(z-m)]\) to obtain

\[
J=\mathbb E\left[(z-m)(zt^2-\tfrac m2t)\right].
\tag{2}
\]

Pointwise minimization of this quadratic gives the lower profile

\[
s_m(z)=
\begin{cases}
\tau,&z\le m/[2(1+\tau)],\\
1,&m/[2(1+\tau)]<z\le m,\\
m/(4z),&z>m.
\end{cases}
\]

On the last interval, the lower constraint on \(t\) is relaxed if necessary, which still gives a valid lower bound. On the first interval the minimum is at \(\tau\); on the middle interval the concave quadratic is minimized at the endpoint \(1\). These assertions follow by differentiating the quadratic and comparing its endpoint values. Since the lower profile depends only on \(z\), this bound is valid for nonaxisymmetric \(t\) as well.

Integrating (2) with this lower profile gives, for general \(\tau>0\),

\[
J\ge
-\frac{m^3\log m}{32}
+\frac{13\tau^2+13\tau+2}{96(1+\tau)^2}m^3
+\frac{8\tau-1}{32}m^2
+\frac{\tau(2\tau+1)}8m
+\frac{\tau^2}{6}.
\]

At \(\tau=1/54\), this becomes

\[
\boxed{\quad
J\ge F(m):=
-\frac{m^3\log m}{32}
+\frac{6547}{290400}m^3
-\frac{23}{864}m^2
+\frac7{2916}m
+\frac1{17496}.
\quad}
\tag{3}
\]

## 3. A finite logarithm bound

Put \(q=(1-m)/(1+m)\). For \(0<m<4/5\), one has \(0<q<1\), and integration of the geometric series gives

\[
-\log m
=2\sum_{k\ge0}\frac{q^{2k+1}}{2k+1}
>
2\left(q+\frac{q^3}{3}+\frac{q^5}{5}+\frac{q^7}{7}\right).
\tag{4}
\]

Use the right side in (3), and multiply by the positive denominator \(1481911200(1+m)^7\). The resulting polynomial is

\[
\begin{aligned}
P(m)={}&-121838499m^{10}-151362918m^9-608327454m^8\\
&+365883910m^7-136090640m^6+484505826m^5\\
&-121311358m^4-9816094m^3-12768525m^2\\
&+4150300m+84700.
\end{aligned}
\tag{5}
\]

Thus it suffices to prove \(P>0\) on \([0,4/5]\).

## 4. Exact Bernstein certificate

Here is a short finite certificate for this polynomial inequality. For an interval \([a,b]\), write

\[
P(a+(b-a)x)=\sum_{k=0}^{10}c_kx^k.
\]

Its degree-ten Bernstein coefficients are

\[
\beta_j=\sum_{k=0}^{j}
c_k\frac{\binom jk}{\binom{10}k},
\qquad 0\le j\le10.
\tag{6}
\]

The elementary basis-conversion identity gives

\[
P(a+(b-a)x)
=\sum_{j=0}^{10}\beta_j\binom{10}j x^j(1-x)^{10-j}.
\]

The basis functions are nonnegative and sum to one on \(0\le x\le1\). Therefore a positive minimum among the eleven \(\beta_j\) proves positivity on the entire interval, without point sampling.

Applying the rational formula (6) to (5) gives:

| Interval \([a,b]\) | Minimum Bernstein coefficient |
|---|---:|
| \([0,1/4]\) | \(84700\) |
| \([1/4,2/5]\) | \(22033107283/1280000\) |
| \([2/5,4/5]\) | \(5081091411344/9765625\) |

Every entry is strictly positive, proving \(P>0\) on the required interval. All polynomial construction and coefficient calculations are reproduced using only integer and rational arithmetic in the companion file *ogle-ratio54-certificate-agent80.py*. That script generates (5) directly from (3)–(4), verifies the displayed polynomial, computes every Bernstein coefficient, and checks the exact three minima. Its arithmetic uses Python's standard-library Fraction, with no numerical approximation.

It follows from (3)–(5) that \(J>0\), and hence \(D_e>0\), for every direction \(e\).

## 5. Concluding the operator statements

For an axial surface, the two transverse dipole multipliers lie in \((0,1)\). The remaining two-dimensional axial matrix has positive determinant \(D\), positive diagonal entries \(a,d<1\), and trace \(T=a+d<2\). In the orthonormal basis \(1,\sqrt3z\), its off-diagonal entries satisfy

\[
|c|\le\frac{\sqrt3}{4},\qquad b^2\le ad.
\]

Consequently, with \(s=\sqrt{ad}<1\),

\[
D=ad-bc\le s^2+\frac{\sqrt3}{4}s<2s\le T.
\]

If its eigenvalues are real, their positive sum and product put each in \((0,2)\). If they are nonreal conjugates, \(|1-\lambda|^2=1-T+D<1\). Thus every eigenvalue of the full residual operator lies strictly inside the unit disk, proving axial convergence.

For an arbitrary radial surface, a nonpositive real eigenvalue would have a nonzero real eigenfunction with reference trace \(x+\sqrt3\,y\cdot\sigma\). If \(y=0\), its monopole equation makes the eigenvalue positive. If \(y\ne0\), choose \(e=y/\|y\|\) and compress the eigenvalue equation onto \(1,z\). The resulting \(2\times2\) matrix would have a nonpositive real eigenvalue despite its positive trace and positive determinant \(D_e\), an impossibility. This proves the second assertion.

The [exact rational checker](../sims/ogle-ratio54-certificate-agent80.py) was executed successfully by the author team; its 33 Bernstein coefficients are all strictly positive.
