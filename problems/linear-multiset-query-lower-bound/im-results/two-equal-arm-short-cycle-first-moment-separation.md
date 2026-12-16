# Two equal arms: short-cycle first-moment separation

**Status:** candidate partial theorem, with a self-contained proof. Independent review is pending. This is not a complete solution of the original graph-query problem and does not change the verified-solution count.

## Statement

Let \(a\ge 2\), \(m>a\), and
\[
d=\gcd(m+1,a+1)\ge 3.
\]
Put
\[
S_0(z)=0,\quad S_j(z)=1+z+\cdots+z^{j-1}\ (j\ge1),\qquad A(z)=S_{a+1}(z),
\]
and
\[
R_m(z)=\sum_{j=0}^{m-1}(j+1)z^j+z^m.
\]
Suppose \(h,v\in\mathbb R[z]\), \(\deg h\le a-1\), satisfy
\[
(1-z)v(z)=h(z)-z^a h(1/z)
\tag{1}
\]
and
\[
A(z)^2-1\ \mid\ v(z)-R_m(z)A(z)h(z).
\tag{2}
\]
Then \(h=v=0\).

In the rooted-cycle/two-equal-arm first-moment decomposition, (1) is the arm identity and (2) follows from the deck-equality equation
\[
(A^2-1)U+R_m A h=v.
\tag{3}
\]
Consequently (3) forces \(U=h=v=0\) in the previously unresolved branch \(m>a\), \(d\ge3\). The argument is over arbitrary real weights; no positivity or integrality of labels is used.

## Proof

Write \(h^\#(z)=z^{a-1}h(1/z)\). Then (1) is
\[
h-z h^\#=(1-z)v.
\tag{4}
\]

### A polynomial needed at roots of \(A+1\)

Since \(d\mid(m-a)\) and \(d\ge3\), the hypotheses imply \(m\ge a+3\ge5\). For every such \(m\), the polynomial \(R_m+1\) is irreducible over \(\mathbb Q\).

First, \(R_m\) has exactly one root outside the unit disk. For \(0\le c\le1\), set
\[
R_{m,c}(z)=\sum_{j=0}^{m-1}(j+1)z^j+c z^m.
\]
The identity
\[
(1-z)^2R_{m,c}(z)
=1+(c-m-1)z^m+(m-2c)z^{m+1}+cz^{m+2}
\]
shows that a unit root \(z\ne1\) would satisfy
\[
z^{-m}=m+1-c-(m-2c)z-cz^2.
\]
For \(x=\operatorname{Re}z\), the squared modulus of the right side is a concave quadratic in \(x\), with endpoint values
\[
f_c(1)=1,\qquad f_c(-1)=(2m+1-4c)^2>1.
\]
Thus \(f_c(x)>1\) for \(-1\le x<1\), contradicting \(|z^{-m}|=1\). Also \(R_{m,c}(1)>0\), so no unit root exists. At \(c=0\), Eneström–Kakeya puts every root of \(R_{m,0}\) strictly inside the unit disk, since its successive coefficient ratios are at most \((m-1)/m<1\). For sufficiently small \(c>0\), the \(m-1\) roots near those of \(R_{m,0}\) remain inside and the remaining root is large, hence outside. No root crosses the unit circle as \(c\) varies, so \(R_m=R_{m,1}\) has exactly one root outside and all its other roots inside.

Now set \(P_{m,c}=R_m+c\), \(0\le c\le1\). If \(P_{m,c}(z)=0\) with \(|z|=1\), \(z\ne1\), then
\[
z^{-m}\bigl(1+c(1-z)^2\bigr)=m-(m-2)z-z^2.
\]
A direct expansion, again with \(x=\operatorname{Re}z\), gives
\[
\begin{aligned}
&|m-(m-2)z-z^2|^2-|1+c(1-z)^2|^2\\
&\qquad=2(1-x)\bigl(m^2+2mx-m+2+2cx-2c^2(1-x)\bigr).
\end{aligned}
\]
The bracket is increasing in \(x\), and its minimum on \([-1,1]\) is
\[
m^2-3m+2-2c-4c^2
\ge m^2-3m-4=(m-4)(m+1)>0.
\]
So no unit root exists; \(z=1\) is not a root either. The number of roots outside the unit disk is therefore unchanged from \(c=0\) to \(c=1\). Thus \(R_m+1=P_{m,1}\) has exactly one root outside and all its other roots inside.

The polynomial \(R_m+1\) is monic with constant term \(2\). In any nontrivial factorization over \(\mathbb Q\), Gauss's lemma gives monic integer factors. One factor would contain no outside root, so the modulus of its constant term—the product of the moduli of all its roots—would be strictly less than \(1\), impossible for a nonzero integer. Hence \(R_m+1\) is irreducible.

### Roots of \(A-1\) force \(h\) to be constant times \(S_a\)

Since (2) holds, at every root \(\zeta\) of \(A-1\) we have
\[
v(\zeta)=R_m(\zeta)h(\zeta).
\]
The nonzero roots of \(A-1=zS_a\) are exactly the nontrivial \(a\)-th roots of unity. Fix one such \(\zeta\). Equation (4), together with \(\zeta^a=1\), gives
\[
h(\zeta^{-1})
=\bigl(1-t(\zeta)\bigr)h(\zeta),
\qquad
t(z)=(1-z)R_m(z).
\]
Applying the same equation at \(\zeta^{-1}\), and using the real coefficients of \(h\), shows that if \(h(\zeta)\ne0\), then
\[
|1-t(\zeta)|^2=1.
\]
In particular, \(|t(\zeta)|\le2\).

This is impossible. Indeed,
\[
t(z)=S_m(z)-(m-1)z^m-z^{m+1}.
\]
Write \(m=qa+s\) with \(0\le s<a\). Since \(\zeta^a=1\) and \(S_a(\zeta)=0\),
\[
t(\zeta)=S_s(\zeta)-\zeta^s\bigl((m-1)+\zeta\bigr),
\]
so
\[
|t(\zeta)|\ge m-2-s=qa-2.
\]
If \(q\ge2\) and \(a\ge3\), this is at least \(4\). If \(q=1\), then \(s=m-a\) is a positive multiple of \(d\), hence \(s\ge3\); since \(s<a\) and \(d\mid a+1\), necessarily \(a\ge5\), and the bound is at least \(a-2\ge3\). The only remaining possibility is \(a=2\). Then \(d=3\), \(m+1\) is divisible by \(3\), and \(m\ge5\); the only nontrivial root is \(\zeta=-1\), where
\[
|t(-1)|=2|R_m(-1)|=
\begin{cases}
m-1,&m\text{ odd},\\
m-2,&m\text{ even},
\end{cases}
\]
which is again greater than \(2\).

Therefore \(h\) vanishes at every nontrivial \(a\)-th root of unity. Since \(\deg h\le a-1\), there is a real constant \(c_0\) such that
\[
h=c_0S_a.
\tag{5}
\]
Because \(S_a\) is reciprocal, (4) then gives \(v=h\).

### Roots of \(A+1\) force the remaining constant to vanish

Let \(\eta\) be any root of \(A+1\). The polynomials \(S_a\) and \(A+1\) have no common root: if \(S_a(\eta)=0\), then \(\eta^a=1\) and
\[
A(\eta)+1=S_a(\eta)+\eta^a+1=2,
\]
a contradiction. Thus (5) gives \(h(\eta)\ne0\) whenever \(c_0\ne0\).

At \(\eta\), condition (2) gives \(v(\eta)=-R_m(\eta)h(\eta)\). Since \(v=h\), a nonzero \(c_0\) would imply
\[
R_m(\eta)+1=0.
\]
This would make \(A+1\) and \(R_m+1\) share a root. But \(R_m+1\) is irreducible of degree \(m>a=\deg(A+1)\), which is impossible. Hence \(c_0=0\), so \(h=v=0\). Equation (3) now gives \(U=0\), since \(A^2-1\) is nonzero. ∎

## Consequence and scope

This closes the \(m>a\), \(d\ge3\) short-cycle branch for two equal arms. The earlier \(d=1\), \(d=2\), and \(m\le a\) branches remain as recorded in the existing Agent 7 companion notes; together they cover the two-equal-arm first-moment separation problem in the stated cycle range. The result is a partial theorem about the first-moment profile, not a reconstruction theorem for the full multiset deck and not a solution-count increment.

Unequal arms and the broader repeated-arm classification remain separate questions. Independent review of this proof and comparison with the A46 eventual-classification packet are still required before promotion to established results.
