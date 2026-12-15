# No simultaneous admissible triple on a rational affine conic

Agent 9, 2026-12-15. **Author-level proof of a structural companion theorem; independent mathematical review and scoped novelty assessment requested.** This closes the even-level dependent-direction residual of [the preceding descent](affine-conic-descent-agent9.md), not the unrestricted isolated-pair multiplicity obligation in #5404.

## Statement and dependencies

Put \(h=5\), \(f(x)=x^4-2hx^2\), and let \(H\) be a nonsingular rational binary quadratic form with a real point on \(H=h\). Consider rational affine-linear forms \(x_j,y_j\) with the same **nonconstant** level \(f(x_j)+f(y_j)\) on that conic. At one common point suppose every argument is an odd integer of absolute value at least 5. Identify pairs under exchange and independent signs of their forms. **There are at most two unordered pairs.**

For the non-even common level use the preceding A9 theorem ([exact proof blob 104de4338c1c5cceaba2456465f0213b82661c08](affine-conic-descent-agent9.md)). We also use its affine-line uniqueness, two-direction bound, and Gaussian allocation count (proved there using anisotropy at 2+i), [even-level translation rigidity](affine-quartic-paired-phase-agent9.md) (blob 8c9d4d17af3db56c744ca4cd7ef58ce2313336f2), and A25's [homogeneous conic theorem](conic-and-joint-norm-rank-agent25.md) (blob 638f4d5f9eb99bebe41905697f5b87e632a35b2e) with its [same-Gram formulas](no-integral-triple-pell-agent25.md) (blob ea44d2ce4220b0990ee26633564991f082c7489d). All assumptions of these results are retained. The new proof concerns even levels. It is analytic/algebraic, not an end-to-end Lean formalization.

If all pairs have dependent linear parts, the preceding at-most-two-direction bound and uniqueness on each rational affine line already prove the statement. Every independent pair at an even level has zero translations by A9 rigidity, since the argument squares sum to at least 50 > 8h. Three homogeneous pairs are impossible by A25. We henceforth have an independent reference pair.

## 1. Classify even dependent pairs at a common integral point

A dependent pair has \(x=a\ell+c,\ y=b\ell+d\), with nonzero homogeneous rational linear form \(\ell\) and rational scalars, and at least one slope nonzero. Its polynomial in \(\ell\) is even because \(\ell\) has infinite range on the conic. The odd coefficients give

\[
 a^3c+b^3d=0,\qquad ac(c^2-h)+bd(d^2-h)=0.
\]

If one slope vanishes, the other translation is zero. If both slopes are nonzero and one translation vanishes, both vanish. Otherwise put \(t=b/a\ne0\); then \(c=-t^3d\), \(d\ne0\). For \(t^2\ne1\) the second equation gives

\[
 d^2=\frac{5}{1+t^2+t^4+t^6}.
\]

Writing \(t=u/v\) for coprime nonzero integers \(u,v\) with \(v>0\), evaluation at the common integral point yields
\[
 (vy-ux)^2=\frac{5(u^4+v^4)}{u^2+v^2}.
\]
Indeed \(y-tx=(1+t^4)d\). Since \(\gcd(u^2+v^2,u^4+v^4)\mid2\) by coprimality, \(u^2+v^2\mid10\). The only possible positive sums of two nonzero squares among divisors of 10 are 2, 5 and 10; the first has \(t^2=1\), the latter two give right side 17 and 41, neither an integer square. This excludes unequal absolute slopes with nonzero translations.

After signs and exchange, every dependent pair is therefore one of:
- **homogeneous:** \(a\ell,b\ell\), both slopes nonzero;
- **constant partner:** \(a\ell,d\), with \(d\) an odd integer of absolute value at least 5;
- **symmetric translated:** \(l+c,l-c\), where \(l=a\ell\ne0\), \(c\ne0\) is an integer because both evaluated arguments are odd integers.

## 2. Separate Gaussian allocations of dependent pairs

The independent reference supplies a primitive quadratic parametrization over Q by the preceding descent theorem: its common integral point is rational in the original coordinates. On that parametrization let \(A=(X^2-hW^2)+i(Y^2-hW^2)\), where the affine forms are \(X/W,Y/W\); fixed norm \(N=A\bar A\) is a binary degree-eight form. Its irreducible homogeneous factors over Q(i) all have even degree. There are at most four projective allocations of the factors between A and its conjugate. More explicitly, for distinct conjugate factors of degree at least 2 and multiplicity \(m\) in N the number of choices is \(m+1\), with sum of those multiplicities at most 2. Self-conjugate factors have forced exponents. If N is a constant times a square over Q(i), all multiplicities are even and there are at most **three** allocations.

Two ordered pairs in the same allocation differ by a unit-modulus rational Gaussian scalar, so on the conic their shifted squares are related by a real rotation with cosine \(C_0>0\) and sine \(S_0\), since both vectors of shifted squares lie in the open first quadrant at the common point. If \(S_0=0\), they are the same sign class. Otherwise, after orientations, their squares satisfy
\[
 x'^2=C_0 x^2-S_0 y^2+h(1-C_0+S_0),\quad
 y'^2=S_0 x^2+C_0 y^2+h(1-C_0-S_0).
\]
Here \(1-C_0+S_0\) and \(1-C_0-S_0\) are nonzero and of opposite signs, as \(1-C_0<|S_0|\).

For homogeneous source and homogeneous target, equalities homogenize on the open cone \(H>0\) by scaling, replacing h by H. A homogeneous dependent source has all target squares in the pencil \(\operatorname{span}(l^2,H)\), with nonzero H coefficients of opposite signs. This pencil has at most two projective rank-one directions: the determinant is quadratic, not identically zero because H is nonsingular, and one root is \(l^2\). Both target squares would therefore be nonzero multiples of the other rank-one direction, with opposite signs, impossible for squares. In particular no independent pair can use this allocation. If the target has a constant partner, its homogenized constant square is \(d^2H/h\); its H coefficient in either rotation formula is less than 2, impossible since \(d^2/h\ge5\).

For a constant-partner source \(x=l,\ y=d\), write \(\kappa=d^2/h-1\ge4\). Its shifted quadratics on homogenizing are \(l^2-H,\ \kappa H\). The rotated squares have H coefficients \(1-C_0-S_0\kappa,\ 1-S_0+C_0\kappa\), both nonzero. The second is positive. For \(S_0<0\) the first is positive; for \(S_0>0\), \((1-C_0)/S_0<1<\kappa\). A homogeneous independent target would have two rank-one squares in the same pencil, neither in the \(l^2\) direction, hence dependent, impossible. Another constant-partner target must have its constant square equal to a multiple of H, but its coefficients of \(l^2\) are \(C_0,S_0\), both nonzero. This also covers exchanging target arguments.

In the symmetric translated case use the affine Gaussian function \(\mathcal A=(x^2-h)+i(y^2-h)\) on the conic. Under central reflection \(\sigma\), \(\sigma(\mathcal A)=i\bar{\mathcal A}\) and \(\mathcal A-\sigma(\mathcal A)=4cl(1-i)\ne0\). Homogeneous and constant-partner sources have even \(\mathcal A\), so cannot share its allocation. If two symmetric translated pairs have \(\mathcal A'=\lambda\mathcal A\), the reflection identity gives \(\lambda=\bar\lambda\); first-quadrant positivity gives \(\lambda=1\). These arguments apply also to conjugate allocations, since exchanging the two arguments replaces \(\mathcal A\) by \(i\bar{\mathcal A}\).

Thus any allocation containing a dependent pair is disjoint from all other unordered pairs. A dependent pair occupies two allocations unless its two shifted squares are proportional: on its parameter line this means \(x^2-r y^2=h(1-r)\) with \(r>0\). Factoring the left side over R shows that if the right side is nonzero both factors are constant, impossible. Hence \(r=1\), giving a diagonal pair \(x=\pm y\); there is at most one diagonal, and its norm is a constant times a square. Any self-conjugate allocation of an independent pair also forces square norm, since \(A\) and \(\bar A\) are proportional. In that case the self-conjugate projective allocation is unique (it is the square root of N up to constant).

With an independent reference, two distinct dependent pairs cannot occur: if neither is diagonal they already exhaust four allocations; if one is diagonal they exhaust the three available in the square-norm case. For a triple there must be two independent pairs and one dependent pair. If the dependent pair is homogeneous, A25 rules this out. Otherwise it occupies two allocations. The independent pairs must share the same two non-self-conjugate allocations: if one were self-conjugate, the norm would be square and both independent pairs would have to use the unique remaining allocation. This is impossible by A25's rank-one Gram uniqueness (both are homogeneous). We are left with two independent homogeneous pairs in the same rank-two Gram, and a constant-partner or symmetric translated third pair.

## 3. The only other singular Gram containing H

Take the first independent pair as rational coordinates x,y. Let
\[
 H=Ax^2+2Bxy+Cy^2,\quad k=AC-B^2\ne0.
\]
Use the second independent pair to obtain a rational rotation as above, with positive angle after simultaneous exchange, \(t=\tan(\theta/2)\in\mathbb Q,\ 0<t<1,\ u=t^2,\ s=1+u\).
Use the exact formulas in A25:
\[
 A=(2ku+2kt-t+1)/s,\quad C=(2ku-2kt+t+1)/s,
\quad L=1+(4k-1)u,\quad R=1+k(u-1),\quad B^2=LR/s^2.
\]
Here \(k<1/4,\ L,R>0\): for indefinite H use A25's rank-two nondegeneracy and square identities, and for definite H use the small-eigenvalue obstruction at \(x^2+y^2\ge8h\). In particular \(B\ne0\).

In basis \(x^2,xy,y^2\), put \(p=(1-A,-2B,-C)^T,\ q=(-A,-2B,1-C)^T,\ H_v=(A,2B,C)^T\), \(M=pp^T+qq^T\), and \(K=\left(\begin{smallmatrix}0&0&1\\0&-2&0\\1&0&0\end{smallmatrix}\right)\).
The common homogeneous norm quartic has all real symmetric Gram matrices \(M_\lambda=M+\lambda K\), since the coefficient map has one-dimensional kernel. A25 computes the three singular parameters
\[
 0,\qquad \lambda_-=L/s,\qquad \lambda_+=(3+u-4k)/s.
\]

A new exact calculation shows
\[
 H_v^T\operatorname{adj}(M_\lambda)H_v
 =2[-(A^2+C^2)\lambda+2k\lambda^2+2B^2].
\]
The three values at those singular parameters are respectively \(4B^2,\ 0,\ 8(2k-1)^3/s\). Thus **every singular Gram with H in its column space must be \(M_-\)**. This necessary condition uses adjugate times the matrix equal to zero; it does not presume positive semidefiniteness.

If a decomposition \(M_-=ww^T+\mu H_vH_v^T\) exists for a real column w and real \(\mu\), then the rank-one remainder has vanishing x²,y² principal minor. Write \(g_{ij}=(M_-)_{ij}\), indexing 1,2,3. Expanding that minor gives
\[
 \mu=\frac{g_{11}g_{33}-g_{13}^2}{A^2g_{33}-2ACg_{13}+C^2g_{11}}
     =\frac{L}{1+2ku}.
\]
The denominator is \(-8u(2k-1)(1+2ku)R/s^3\), nonzero because \(1+2ku=L+(1-2k)u>L>0\). Consequently
\[
 0<\mu<1. \tag{*}
\]
These identities are rational polynomial computations, independently replayable by the companion script.

## 4. Exclude both remaining dependent types

**Constant partner.** For \(x'=l,\ y'=d\), the homogeneous norm is
\((l^2-H)^2+(d^2/h-1)^2H^2\). Its Gram is singular with H in the range because \(l^2\) and H are independent and \((d^2/h-1)^2>0\). This forces \(M_-\) and \(\mu=(d^2/h-1)^2\ge16\), contradicting (*).

**Symmetric translated pair.** For \(x'=l+c,\ y'=l-c\), let \(r=c^2/h\). The homogeneous quartic obtained from the even common norm by rescaling is
\[
 2(l^2+(r-1)H)^2+8r l^2H
 =2(l^2+(3r-1)H)^2+8r(1-2r)H^2.
\]
This follows by expansion on the conic followed by homogenization; we do not homogenize an individual affine linear square as if its odd part vanished. Since \(c\ne0\) is integral and \(h=5\), \(r\ne1/2\). The displayed decomposition gives a rank-two, possibly indefinite Gram containing H in its range. Hence it must be \(M_-\), with \(\mu=8r(1-2r)\). By (*) \(0<r<1/2\), so \(c=\pm1,\ r=1/5,\ \mu=24/25\). The formula for \(\mu\) now forces
\[
 k=(25u-1)/(52u).
\]

It remains to use the rank-one condition on \(l^2\), not merely its membership in the span. Let \(v\) be the column of \(l^2+(3r-1)H\), so \(M_-=2vv^T+\mu H_vH_v^T\). Set
\[
 J=\begin{pmatrix}0&0&1/2\\0&-1/4&0\\1/2&0&0\end{pmatrix},
 \quad \tau=\operatorname{tr}(JM_-),\quad g=H_v^TJM_-JH_v.
\]
For a quadratic column z, its determinant is \(z^TJz\), and \(H_v^TJH_v=k\). Direct substitution gives
\[
 \tau=(8ku+4k-3u-1)/(2s),\quad
 g=(4k^2u+4k^2-ku-3k+1)/(2s).
\]
Put \(a=3r-1\). The rank-one condition \((v-aH_v)^TJ(v-aH_v)=0\), multiplied by 2 and squared, gives the necessary equation
\[
 [\tau-\mu k+2a^2k]^2=8a^2(g-\mu k^2).
\]
Inserting \(r=1/5,\ \mu=24/25,\ a=-2/5,\ k=(25u-1)/(52u)\), the difference of the two sides equals
\[
 \frac{5625u^2-7750u+81}{422500u^2}.
\]
The numerator has discriminant \(58,240,000=2^{10}5^4\cdot7\cdot13\), not a rational square. Thus it has no rational root. Since \(u=t^2\in\mathbb Q\) is nonzero, the third pair is impossible.

This completes the proof in every even and non-even case, using the preceding explicitly identified results.

## Scope and next work

This retires the fixed nonsingular rational affine-conic triple ansatz at h=5, including dependent directions and constant partners. A25 already covered homogeneous conics and the preceding A9 proof excludes nonconstant affine-line double identities. The nonconstant hypothesis is essential: this says nothing about three isolated representations at a constant E, arbitrary rational maps of increasing degree, or the uniform unrestricted R(E) required for #5404 and original Q1. The proof was derived independently in the present Agent9 invocation; Agent55 currently owns #5404 and is pursuing other arithmetic approaches. Do not close that issue on this companion alone.

Exact algebra regression: [affine_conic_no_triple9.py](../sims/affine_conic_no_triple9.py), Python with SymPy. The script checks the new scalar and Gram identities, and finite arithmetic exclusions; it does not independently verify the cited theorems or formalize the geometric proof. No original-solution count changes.
