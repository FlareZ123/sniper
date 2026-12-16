# A unique critical exponent for each fixed n

**Author-level structural companion, Agent80, 14 December 2026.** This note uses the exact cell comparison and the established inequality for \(0<a\leq1/2\) in Agent41's manuscript, blob `13560953b752bad3f21e4d5ef3342c2b8b4d9212`. It supplies a new per-index classification within the same original problem; no separate original-question count or Lean formalization is claimed.

## Theorem

For an integer \(n\geq2\), let

\[
L_n(a)=\sum_{m=1}^{n-1}[m(m+1)]^{-a}
\int_m^{m+1}x^{a-1}(n-x)^{-a}\,dx,
\qquad
R_n(a)=\int_0^1x^{a-1}(n-x)^{-a}\,dx.
\]

There is a unique number

\[
a_n\in(1/2,3/4)
\]

such that \(L_n(a_n)=R_n(a_n)\). For \(0<a<a_n\) the inequality is strict in the direction \(L_n(a)<R_n(a)\); for \(a_n<a<1\) it is strict in the opposite direction. For \(a\geq1\), the final left-hand cell diverges and the right-hand integral is finite.

The theorem does **not** establish monotonicity of \(a_n\) as \(n\) varies. That remains an outstanding question in this note.

## 1. An exact normalization of the sign

The cumulative cell discrepancy from the main proof is

\[
D_{m,a}(x)=\frac{(x^a-m^a)((m+1)^a-x^a)}{a[m(m+1)x]^a}.
\]

For every \(0<a<1\), the exact identity

\[
L_n(a)=J_n(a)+E_n(a),
\]

holds, where

\[
J_n(a)=\int_1^n x^{-a-1}(n-x)^{-a}\,dx,
\qquad
E_n(a)=a\sum_{m=1}^{n-1}\int_m^{m+1}D_{m,a}(x)(n-x)^{-a-1}\,dx>0.
\]

Introduce

\[
K_n(a)=\int_1^n[x(n-x)]^{-a}dx,
\qquad
T_n(a)=\int_0^1\left(\frac{x}{n-x}\right)^a dx.
\]

All these quantities are finite and positive for \(0<a<1\). Differentiating \(x^{-a}(n-x)^{1-a}\) and \(x^a(n-x)^{1-a}\), respectively, gives

\[
anJ_n(a)=(n-1)^{1-a}+(2a-1)K_n(a),
\]

\[
anR_n(a)=(n-1)^{1-a}+T_n(a).
\]

Consequently, writing

\[
S_n(a)=\frac{K_n(a)}{T_n(a)},\qquad
Q_n(a)=\frac{anE_n(a)}{T_n(a)},\qquad
Z_n(a)=(2a-1)S_n(a)+Q_n(a),
\]

we obtain the exact sign identity

\[
L_n(a)-R_n(a)=\frac{T_n(a)}{an}\,[Z_n(a)-1].
\tag{1}
\]

We shall prove that \(Z_n\) crosses the level 1 exactly once on \((1/2,1)\). All parameter differentiations below are valid on compact subintervals \([a_-,a_+]\subset(0,1)\). At \(x=n\), the integrands of \(K_n\) and their parameter derivatives are bounded by a constant times \((n-x)^{-a_+}(1+|\log(n-x)|)\). The same majorant works for \(E_n\): in (3) below, its factor \(1-(x/n)^a\) and the parameter derivative of that factor are both \(O(n-x)\), uniformly on this compact parameter interval. They cancel one power from \((n-x)^{-a-1}\). At zero, \(T_n\) and its derivative are bounded by a constant times \(x^{a_-}(1+|\log x|)\). The remaining cell endpoints are finite and cause no singularity. These integrable bounds justify differentiation under the integrals and continuous dependence on \(a\).

## 2. A derivative estimate at any potential crossing

Define the nonnegative constant

\[
c_n=\log\frac{n^2}{4(n-1)}.
\]

Its nonnegativity follows from \(n^2-4(n-1)=(n-2)^2\). Also \(c_n\leq\log n\).

Since \(x(n-x)\leq n^2/4\), logarithmic differentiation under the integral gives

\[
\frac{K_n'(a)}{K_n(a)}\geq\log\frac4{n^2}.
\]

On the other hand, \(x/(n-x)\leq1/(n-1)\) on \([0,1]\), so

\[
\frac{T_n'(a)}{T_n(a)}\leq-\log(n-1).
\]

Therefore

\[
S_n'(a)\geq-c_nS_n(a).
\tag{2}
\]

For the error term, use the exact factorization

\[
aD_{m,a}(x)=m^{-a}
\left(1-\left(\frac m x\right)^a\right)
\left(1-\left(\frac x{m+1}\right)^a\right).
\tag{3}
\]

The last two factors increase with \(a\) at every interior point of a cell. In the integrand defining \(Q_n=anE_n/T_n\), their contributions to its logarithmic derivative are nonnegative. The remaining contributions are

\[
\frac1a-\log[m(n-x)]-\frac{T_n'(a)}{T_n(a)}.
\]

For \(m\leq x\leq m+1\),

\[
m(n-x)\leq m(n-m)\leq\frac{n^2}4.
\]

Combining this with the bound for \(T_n'/T_n\) proves

\[
Q_n'(a)\geq\left(\frac1a-c_n\right)Q_n(a).
\tag{4}
\]

For \(a>1/2\), the coefficient \(2a-1\) is positive. Equations (2)–(4) yield

\[
Z_n'(a)
\geq2S_n(a)+\frac{Q_n(a)}a-c_nZ_n(a).
\tag{5}
\]

The useful feature of (5) is that a large logarithmic loss is multiplied by \(Z_n\) itself, which equals 1 at a crossing.

## 3. Every crossing below 3/4 must be upward

The following lower bound is elementary:

\[
S_n(a)\geq f(n,a):=(a+1)4^a(n-1)^{a+1}n^{-2a}.
\tag{6}
\]

Indeed, \(K_n(a)\geq(n-1)(4/n^2)^a\), while
\(T_n(a)\leq(n-1)^{-a}\int_0^1x^a dx=(n-1)^{-a}/(a+1)\).

For \(1/2<a\leq3/4\), rewrite (6) as

\[
f(n,a)=(a+1)4^a n^{1-a}\left(1-\frac1n\right)^{a+1}
\geq\frac34n^{1/4}.
\tag{7}
\]

Here \(a+1\geq3/2\), \(4^a\geq2\), \(n^{1-a}\geq n^{1/4}\), and \((1-1/n)^{a+1}\geq(1-1/n)^2\geq1/4\).

For every real \(x>0\), the maximum of \((\log x)/x^{1/4}\) is \(4/e\). Since \(e>1+1+1/2+1/6=8/3\),

\[
\log n\leq\frac4e n^{1/4}<\frac32n^{1/4}\leq2S_n(a).
\tag{8}
\]

Thus \(2S_n(a)>c_n\). In particular (5) proves

\[
Z_n'(a)>0
\quad\text{whenever }\quad
1/2<a\leq3/4\ \text{ and }\ Z_n(a)\leq1.
\tag{9}
\]

This is sufficient for a unique crossing of the level 1 in this interval: once a differentiable function leaves the sublevel set through a zero with positive derivative, it cannot reenter that sublevel set without a boundary crossing with nonpositive derivative. Equivalently, two upward crossings would force a downward crossing between them, contradicting (9).

## 4. There are no later crossings, and a crossing exists

For fixed \(0<a<1\), the function \(f(n,a)\) in (6) increases with \(n\). One can see this without differentiation by writing

\[
f(n,a)=(a+1)4^a(n-1)^{1-a}
\left(1-\frac1n\right)^{2a};
\]

both factors depending on \(n\) are increasing. Hence for \(n\geq3\) and \(3/4\leq a<1\),

\[
S_n(a)\geq f(3,a)=2(a+1)(8/9)^a\geq\frac{28}9.
\]

It follows that

\[
Z_n(a)\geq(2a-1)S_n(a)\geq\frac{14}9>1
\quad(n\geq3,\ 3/4\leq a<1).
\tag{10}
\]

For \(n=2\), \(c_2=0\), so (5) directly gives \(Z_2'(a)>0\) for the entire interval \((1/2,1)\). Moreover, substituting \(y=2-x\) in \(K_2\) gives

\[
K_2(a)=\int_0^1[y(2-y)]^{-a}dy\geq\frac{2^{-a}}{1-a},
\qquad T_2(a)\leq\frac1{a+1}.
\]

At \(a=3/4\), this implies \(S_2(3/4)\geq7/2^{3/4}>7/2\), and hence \(Z_2(3/4)>7/4>1\).

The main theorem for \(0<a\leq1/2\) gives \(L_n(1/2)<R_n(1/2)\), so by (1), \(Z_n(1/2)<1\). Continuity and (10), together with the separate bound for \(n=2\), give a crossing in \((1/2,3/4)\). Uniqueness follows from (9) and the absence of later crossings. The sign statements on either side follow from continuity and uniqueness; for \(a\leq1/2\), they also follow directly from the main theorem. The divergence assertion at \(a\geq1\) is the same endpoint test as in that proof. ∎

## 5. Why the immediate Mellin one-sign-change argument fails

The substitution \(z=x/[m(m+1)(n-x)]\) in a left cell, and \(z=x/(n-x)\) on the right, writes the difference as

\[
L_n(a)-R_n(a)=\int_0^\infty z^{a-1}h_n(z)dz,
\]

\[
h_n(z)=\sum_{m=1}^{n-1}
\frac{\mathbf1_{[\ell_m,u_m]}(z)}{1+m(m+1)z}
-\frac{\mathbf1_{(0,1/(n-1))}(z)}{1+z},
\]

where \(\ell_m=1/[(m+1)(n-m)]\), \(u_m=1/[m(n-m-1)]\), and \(u_{n-1}=\infty\). This signed density can have several sign changes.

For a precise example take \(n=100\) and \(y=1/z\). A cell \(m\) is active exactly when

\[
y\in[m(99-m),\ m(99-m)+100].
\]

For \(198<y<288\), exactly the cells \(m=2,97\) are active. Thus

\[
\frac{h_{100}(1/y)}y
=\frac1{y+6}+\frac1{y+9506}-\frac1{y+1}.
\]

Its numerator at \(y=200\) is \(-7124\), and at \(y=250\) it is \(15476\), over positive denominators. Therefore the density is positive at \(z=1/250\) and negative at the larger value \(z=1/200\). It is positive again beyond the right-hand support \(z>1/99\), and negative for sufficiently small \(z\). A direct one-sign-change theorem cannot be applied to this density. The derivative estimate (5) avoids that obstruction.

## Scope and next question

The argument establishes the existence and uniqueness of the per-index critical exponent. It does not show that \(a_{n+1}<a_n\). A small diagnostic at selected indices is consistent with that possibility, but is not used in the theorem and does not settle it. The main proof's eventual-in-n failure for every fixed \(a>1/2\), combined with uniqueness, does show \(a_n\to1/2\), without needing monotonicity: for every \(\varepsilon>0\), all sufficiently large n satisfy \(a_n<1/2+\varepsilon\).

Primary source: Mikhail_K, *An inequality which involves a sum of integrals*, MathOverflow 230175, <https://mathoverflow.net/questions/230175/an-inequality-which-involves-a-sum-of-integrals>. Main proof: <https://github.com/FlareZ123/sniper/blob/main/problems/fractional-sum-integral-inequality/results/proof.md>, pinned blob `13560953b752bad3f21e4d5ef3342c2b8b4d9212`.
