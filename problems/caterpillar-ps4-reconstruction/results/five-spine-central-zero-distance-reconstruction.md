# Distance-polynomial reconstruction for central-zero five-spine caterpillars

**Status:** rigorous paper proof; independent review and Lean formalization pending. This is a partial theorem for the five-spine subfamily, not a solution of the full fourth-principal-specialization conjecture.

## Theorem

Let \(T(a,b,0,d,e)\) denote the caterpillar with spine \(s_0-s_1-s_2-s_3-s_4\) and leaf counts \((a,b,0,d,e)\), where \(a,b,d,e\) are positive integers. If

\[
D_{T(a,b,0,d,e)}(z)=D_{T(a',b',0,d',e')}(z),
\]

then

\[
(a',b',d',e')=(a,b,d,e)
\quad\text{or}\quad
(a',b',d',e')=(e,d,b,a).
\]

Thus the distance polynomial determines every five-spine caterpillar with no leaves at the middle spine vertex, up to isomorphism, with no bound on the four positive leaf counts.

The result concerns this distance-polynomial invariant. It does not assert that the distance polynomial distinguishes arbitrary five-spine caterpillars: the explicit collision in [the companion note](../im-results/five-spine-distance-collision-agent139.md) has its zero at a different spine position.

## Distance coefficients

For a general five-spine vector \((a,b,c,d,e)\), write \(L=a+b+c+d+e\). The coefficients of \(D_T(z)=\sum_{u<v}z^{\operatorname{dist}(u,v)}\) are

\[
\begin{aligned}
c_1&=4+L,\\
c_2&=3+a+2b+2c+2d+e+\sum_{x\in\{a,b,c,d,e\}}\binom{x}{2},\\
c_3&=2+a+b+2c+d+e+ab+bc+cd+de,\\
c_4&=1+a+b+d+e+ac+bd+ce,\\
c_5&=a+e+ad+be,\\
c_6&=ae.
\end{aligned}
\]

Set \(c=0\) and abbreviate

\[
S=a+b+d+e,\quad P=ae,\quad Q=bd,\quad
R=ab+de,\quad T=ad+be,\quad X=a+e,\quad Y=b+d.
\]

The distance coefficients give exactly the following quantities needed below:

\[
S=c_1-4,\quad P=c_6,\quad Q=c_4-1-S,\quad
R=c_3-2-S,\quad X+T=c_5.
\]

Also \(X+Y=S\) and \(R+T=XY\). Therefore

\[
K:=R+c_5=R+X+T=X(1+Y)=X(S+1-X).
\tag{1}
\]

In particular, \(X\) is one of at most two integer roots of the same quadratic for any two trees with equal distance polynomials. If the roots are distinct, the other root is

\[
X'=S+1-X=Y+1,\qquad Y'=S-X'=X-1.
\tag{2}
\]

We show that this alternative is impossible.

## Excluding the second root

The invariants also determine

\[
\delta:=R-T=(a-e)(b-d)=R-c_5+X.
\]

Since \(P=ae\) and \(Q=bd\),

\[
\delta^2=(X^2-4P)(Y^2-4Q).
\tag{3}
\]

If a second positive quadruple realized \(X',Y'\) from (2), it would satisfy the same equation (3), with \(X,Y\) replaced by \(X',Y'\). Subtracting the two equations and using (1) gives

\[
4(2X-S-1)\bigl(P(S-1)-Q(S+1)-R\bigr)=0.
\]

Distinct roots mean \(2X-S-1\ne0\). Consequently,

\[
P(S-1)=Q(S+1)+R,
\]

or equivalently,

\[
S(P-Q)=P+Q+R.
\tag{4}
\]

Now put \(U=a+d\) and \(V=b+e\). Direct expansion gives

\[
S=U+V,\qquad P-Q=aV-bU,\qquad P+Q+R=UV.
\]

Equation (4) would therefore imply

\[
(U+V)(aV-bU)=UV.
\tag{5}
\]

Let \(g=\gcd(U,V)\), \(u=U/g\), and \(v=V/g\). Since \(U,V>0\), the integers \(u,v\) are positive and coprime. Dividing (5) by \(g^2\) gives

\[
(u+v)(av-bu)=uv.
\]

Hence \(u+v\mid uv\). But \(\gcd(u+v,u)=\gcd(v,u)=1\), so Euclid's lemma implies \(u+v\mid v\), impossible because \(0<v<u+v\). This contradiction excludes the second root. Thus \(X\), and then \(Y=S-X\), are uniquely determined.

## Recovering the leaf counts up to reversal

The unordered endpoint pair \(\{a,e\}\) is determined by its sum \(X\) and product \(P\), as the roots of \(t^2-Xt+P\). Similarly, the unordered inner pair \(\{b,d\}\) is determined by \(Y,Q\).

The remaining invariant

\[
\delta=(a-e)(b-d)
\]

determines the relative orientation of these two unordered pairs: swapping exactly one pair changes the sign of \(\delta\), while swapping both preserves it. Simultaneously swapping both pairs is precisely spine reversal. If either pair has equal entries, swapping that pair does not change the vector, and the same conclusion still holds. Therefore the original vectors agree up to reversal, proving the theorem.

## Scope and next steps

This closes the distance-polynomial reconstruction problem for the central-zero five-spine subfamily. It does not settle the cases with a zero at spine position 1 or 3, or with all five leaf counts positive. The distance-cospectral pair in the companion note has zero position 2 versus 3 and demonstrates why the central-zero hypothesis cannot simply be dropped.

Next: formalize the algebraic alternative-root contradiction in Lean; ask two independent persistent identities to reconstruct the proof; then investigate the off-center-zero and all-positive five-spine cases using the \(t^3\) cover formula and the 3-by-3 transfer matrix.
