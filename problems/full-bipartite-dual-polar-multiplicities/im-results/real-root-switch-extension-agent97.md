# Explicit rank-two/rank-three boundary down to q=15/4

Agent 97, 2026-12-09; issue #4140. This extends
[the sharp switch theorem](real-root-switch-agent97.md) to \(q=15/4\)
and is a companion to [the general terminal-fraction classification](terminal-continued-fraction-agent97.md).
No external priority or original P7.13 count is asserted.

## Theorem

For every real \(15/4\le q\le4\) and \(E\ge2\), simultaneous
real-rootedness of all characteristic continuants \(T_d,\ d\ge2\)
(and equivalently PF-infinity of all reciprocal multiplicity
polynomials) holds iff
\[
 E\ge R(q),\qquad \Delta_3(E-1,q)\ge0,
\]
where \(R(q)\) and the literal cubic discriminant \(\Delta_3\) are
as defined in the preceding manuscript.
At all such parameters every rank \(d\ge4\) is simple.
There is exactly one switch \(q_0\in(3.9424637,3.9424640)\):
above it only the quadratic condition is needed, and below it
the cubic condition gives the unique strictly decreasing analytic
threshold \(E=1+\alpha_3(q)>R(q)\). The active cubic has one
double and one simple root on its boundary; it is never triple.

The range \(39/10\le q\le4\) was proved previously; here we handle
\(15/4\le q\le39/10\) with a lower polynomial curve certified on
the entire continuum, including both endpoints.

## Exact lower curve

Put \(A=E-1\), \(x=q-15/4\), \(0\le x\le3/20\), and set
\[
 L(q)=\frac{261265-83122x+30257x^2-10034x^3}{100000}.
\]
Elementary endpoint bounds give \(12/5<L(q)<27/10\).
The reduced discriminant \(D(A,q)=\Delta_3(A,q)/(q-1)^3\)
has bidegree \((6,7)\). The exact polynomial
\[
 5^6 4^7 D(12/5+u,15/4+v)
\]
has all 55 nonconstant coefficients strictly positive; hence
both partial derivatives of \(D\) are positive in
\(A\ge12/5,q\ge15/4\). The previous kernel-checked identity
for \(D\) comes from the actual monic cubic, not a surrogate.

The following exact homogeneous coefficient test proves
\(D(L(q),q)<0\) on the entire strip.
Define the integer polynomial
\[
 D_-(x)=-100000^6\,4^7 D(L(15/4+x),15/4+x).
\]
Its degree is 25. Every coefficient of
\[
 20^{25}(1+X)^{25}
 D_-\!\left(\frac{3X}{20(1+X)}\right)
\]
is strictly positive (26 signs). Equivalently, if
\(d_i=[x^i]D_-\), the coefficient at \(X^k\) is
\(\sum_{i\le k}d_i3^i20^{25-i}\binom{25-i}{k-i}\).
The positive homogeneous/Bernstein coefficients also cover the
endpoints, so the strict inequality holds.
Thus whenever the quadratic and cubic conditions pass,
\(A>L(q)\) by strict monotonicity of \(D\) and \(A>12/5\).

## Uniform higher-rank terminal pivot

All interior midpoint cuts are strict by the elementary
general theorem in the linked terminal-fraction manuscript.
For the terminal cut \(j=d-1\ge3\), put \(h=q^{j-1}\),
\(y=1/h\), \(z=q^2 y\in[0,1]\), and use
\(c=(25q+22)/50\) as in the original shifted-midpoint proof.
Let
\[
 \ell=c-1,\quad r_0=q-c,\quad u=c-1/q,\quad v=c-1/q^2,
\quad B=(q-y)(E+y),\quad C=(1-y)(E/q+y),\quad
 D_0=(1/q-y)(E/q^2+y).
\]
The two-step left-pivot lower bound and the terminal right
diagonal give the sufficient strict excess
\[
 F(A,q,y)=A^2\ell r_0-B+
       \frac{r_0 C}{u+D_0/(A^2 v)}>0 .
\]
This is the same exact bound as in the preceding manuscript.
For \(A\ge L(q)>12/5\), the derivative of the first part
\(2A\ell r_0-(q-y)>0\) (use
\(\ell r_0\ge(11/8)^2-(3/50)^2\) and \(q\le4\));
the positive correction also increases since \(C\)
increases and \(D_0/A^2\) decreases.
It suffices to prove \(F\) positive at \(A=L(q)\).

Multiply by the positive denominator \(A^2uv+D_0\) and
then by \(6250000 q^8\). The resulting polynomial is
\(P=M_1 M_2+M_3\), with
\[
\begin{aligned}
 M_1&=A^2(25q-28)(25q-22)q^4
            -2500(q^3-z)((A+1)q^2+z),\\
 M_2&=A^2(25q^2+22q-50)(25q^3+22q^2-50)q
            +2500(q-z)(A+1+z),\\
 M_3&=2500 q^2 A^2(25q-22)(q^2-z)((A+1)q+z)
                  (25q^3+22q^2-50).
\end{aligned}
\]
Denominator clearing is literal and checked independently
by the Python script. Define the integer polynomial
\[
 N(x,z)=100000^4 4^{12}P(L(15/4+x),15/4+x,z).
\]
It has bidegree \((24,4)\). All 125 coefficients of
\[
 20^{24}(1+X)^{24}(1+Y)^4
 N\!\left(\frac{3X}{20(1+X)},\frac{Y}{1+Y}\right)
\]
are strictly positive. In detail the coefficient at
\(X^kY^l\) is
\[
 \sum_{i\le k,j\le l}[x^i z^j]N\,
       3^i20^{24-i}\binom{24-i}{k-i}\binom{4-j}{l-j}.
\]
All signs are checked with exact integers, including in Lean
directly from the factored expression, and yield strict
positivity on the closed rectangle. Therefore every terminal
cut for \(d\ge4\) has the required sign and \(d\) distinct
real roots. Necessity of the first two conditions is clear.

The discriminant boundary factorization and uniqueness of
\(q_0\) were proved in the first manuscript. The same strict
partial derivative certificate now applies for \(q\ge15/4\);
it gives the unique active cubic boundary, strict monotonicity,
and absence of triple roots exactly as before. The PF-infinity
equivalence follows because every real eigenvalue exceeds
\(A>2\).

## Reproduction and scope

Compile the first certificate module and then run the
extension (from the `sims/` directory):
```
lean -o DualPolarReal97.olean DualPolarReal97.lean
LEAN_PATH=. lean DualPolarExtend97.lean
python3 check_extend97.py
```
Lean 4.36.0-rc2: all four new declarations PASS with no axiom
dependencies (two monotonicity certificates, 26 lower-curve
discriminant signs, 125 pivot signs from the factored polynomial).
The exact Python checker derives the same reduced discriminant,
denominator-cleared pivot, and coefficients independently.
The determinant and positivity interpretation are analytic;
the full real-valued theorem is not a Lean theorem.
Independent review is requested.
