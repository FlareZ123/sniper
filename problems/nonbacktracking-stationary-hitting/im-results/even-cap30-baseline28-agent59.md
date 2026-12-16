# d=30, B0=28 quotient-tree certificate for 4-edge-connected blocks

**Status.** This is an author-derived partial theorem for the d=30 rooted-cap dual. It is not the unrestricted d=30 cap theorem and does not change the complete-solution count. The proof covers simple 4-edge-connected Eulerian blocks with all local degrees at most 28. Mixed 2-edge-cut / series-class blocks beyond pure cycles, and blocks with local degree 30, remain open. Independent review is pending.

## 1. Statement and potentials

Use the exact rooted-cap variational criterion with
\[
\lambda=\frac{29}{28},\qquad
A(k)=\frac{m(m-1)}{30k\cdot31(1+30\lambda)}
+\frac{m}{(m+1)(1+(k-1)\lambda)}
+\frac{k(k-2)}{30(m+1)\cdot32(1+31\lambda)},
\quad m=31-k.
\]
Set
\[
c_{30}=\frac{2/3-1/30+A(28)}{32}
=\frac{166999792165}{8036553556224},
\qquad C_P(30)=30c_{30}
=\frac{834998960825}{1339425592704}.
\]
For \(1\le r\le14\), put
\[
M_r=\max\{A(2r)-31c_{30},\ r(A(2)-31c_{30})\},\qquad M_0=0,
\]
and, for even \(b\in\{2,4,\ldots,28\}\),
\[
h_b=\frac1{30}+c_{30}-M_{15-b/2}.
\]
In particular \(h_2=2/3\).

**Theorem.** If \(B\) is a finite simple 4-edge-connected Eulerian graph with every degree in \(\{4,6,\ldots,28\}\), and \(a\in V(B)\) has degree \(2r\), then
\[
S_B(a)-c_{30}(|B|-1)
+\sum_{v\ne a}M_{15-\deg_B(v)/2}\le M_r.
\]
Here \(S_B(a)\) is the centered point-root cross-current score in the exact rooted-cap criterion. Thus this proves only the 4-edge-connected, local-degree-at-most-28 part of the d=30 local dual.

## 2. Analytic cut-resistance floor

Let \(d\ge6\) be even, \(z=2s\le d-2\), and let \(x,y\) be nonnegative integers with \(x+y\le2s-1\). Write
\[
h=d-2+2s-2x,\quad a=d-1-x,\quad b=y.
\]
After shorting the two shores except for the endpoints of the crossing edge, the relevant three-vertex reduced Laplacian has determinant
\[
\Delta=(d^2-1)h-d(a^2+b^2)-2ab,
\]
and the effective resistance of the distinguished edge is
\[
R_{x,y}=\frac{2(d-1)h-(a+b)^2}{\Delta}.
\]
The reduced Laplacian is positive definite, so \(\Delta>0\).

Put \(t=x+y\), \(r=x-y\), \(t_0=2s-1\), and
\[
N(t,r)=\bigl(2(d-1)h-(a+b)^2\bigr)
       \bigl(2(d-1)s(d-s)-d\bigr)-d(d-2)\Delta.
\]
As a polynomial in \(t\), \(N\) is quadratic, its \(t^2\)-coefficient is
\(\alpha=d(d-1)(d-2)/2>0\), and its \(t\)-derivative at \(t_0\) is
\[
\partial_tN(t_0,r)=(2s-d)(d-1)(2ds-d-2s)<0,
\]
because \(d\ge2s+2\) and \(s\ge2\). Hence for every \(t\le t_0\),
\[
N(t,r)-N(t_0,r)
=(t-t_0)\bigl(\alpha(t+t_0)+\beta\bigr)\ge0,
\]
where \(\beta\) is the \(t\)-linear coefficient: the second factor is at most
\(\partial_tN(t_0,r)<0\), while \(t-t_0\le0\). On the boundary,
\[
N(t_0,r)=\frac{(d-1)(d-2s)^2}{2}(r^2-1)\ge0,
\]
since \(t_0\) is odd and \(r=x-y\equiv t_0\pmod2\), so \(|r|\ge1\).
Consequently
\[
R_{x,y}\ge
\frac{d(d-2)}{2(d-1)s(d-s)-d},
\]
with equality at \((x,y)=(s-1,s)\) and \((s,s-1)\). This proves the cut floor for every even \(d\ge6\), not merely for the d=30 finite cases.

For a unit edge \(e\), its leverage is its effective resistance. Rayleigh shorting gives the universal baseline \(w_0=2/(d+1)\); a cut of size \(z\) improves this to \(w_e\ge w_0+e_z\), where
\[
e_z=\frac{d(d-2)}{2(d-1)(z/2)(d-z/2)-d}-\frac2{d+1}.
\]

For d=30 the exact cut-floor table used by the reserve is:

| z | e_z |
|---:|---:|
| 4 | 9802/49879 |
| 6 | 1392/12059 |
| 8 | 7018/93031 |
| 10 | 580/11191 |
| 12 | 1566/42997 |
| 14 | 1856/72137 |
| 16 | 406/22537 |
| 18 | 348/28241 |
| 20 | 290/35867 |
| 22 | 464/93713 |
| 24 | 174/64573 |
| 26 | 116/99107 |

## 3. B0=28 quotient-tree reserve

Take \(B_0=28\), \(w_0=2/31\), and discard the positive size-28 floor. For \(K=4,6,\ldots,26\), define
\[
W_K=\frac2K-\frac2{K+2},\quad
e^*_K=e_K,\quad e^*_{28}=0,\quad
d_K=e^*_K-e^*_{K+2},\quad a_K=W_K-d_K.
\]
The exact rational checks give
\[
0\le a_K\le13d_K,\qquad
\sum_Ka_K=\frac{81023}{349153},\qquad
R_{28}:=\sum_K\frac{a_K}{31}=\frac{81023}{10823743},
\]
and
\[
X_{28}(j):=\sum_K\frac{a_Kj}{26}
=\frac{81023j}{9077978}.
\]

For a spanning tree \(T\), let \(q_K(T)\) count tree edges whose fundamental cuts have size at most \(K\) and **both shores of size at least two**. Contract the components obtained by deleting these \(q_K\) edges. The quotient is a tree with \(q_K+1\) nodes. Let \(M_K(T)\) be the number of distinct non-tree edges joining different quotient nodes. If \(q_K=0\), the charge below is trivial. If \(q_K\ge1\), every quotient node \(X\) is a proper nonempty set; write \(t=|X|\), \(j=\sum_{v\in X}(30-\deg(v))\), and \(D_X=|\delta_B(X)|\). Four-edge-connectivity and simplicity give
\[
D_X\ge4,\qquad D_X\ge t(31-t)-j.
\]
The reserve charge is
\[
W_Kq_K-d_KM_K
=a_Kq_K-2d_K-\frac{d_K}{2}\sum_X(D_X-4),
\qquad a_K=W_K-d_K.
\]
For \(t\ge31\), \(a_K\le(a_K/31)t\). For \(t\le30\), \(D_X-4\ge\max(0,26-j)\); the scalar inequality \(a_K\le13d_K\) then gives
\[
a_K-\frac{d_K}{2}(D_X-4)
\le \frac{a_Kj}{26}.
\]
Summing over quotient nodes yields
\[
a_Kq_K-d_KM_K
\le \frac{a_K}{31}|V(B)|+
\sum_{v\in V(B)}\frac{a_K(30-\deg(v))}{26}.
\]
The distinct-edge definition of \(M_K\) is essential: each non-tree edge is charged at the first (smallest) selected fundamental cut it crosses, and the nested path cuts telescope. The non-singleton restriction is also essential; including singleton cuts makes the quotient-node inequality false.

Combining the reserve with the transfer-current / two-forest identity
\[
3J_0=\sum_e w_e^2+2F,\qquad
F=\mathbb E_T\sum_{f\in T}\frac1{c_T(f)}=\frac{Z_2}{Z},
\]
and the standard star-leaf correction gives
\[
3J_0\le
\sum_{v\in V(B)}
\bigl(C_{\deg(v)}+L_{\deg(v)}+R_{28}+X_{28}(30-\deg(v))\bigr)
-\left(1+w_0+\frac2{28}\right),
\]
where
\[
\mu_b=\frac{b(b+28)}{30b-1},\quad
L_b=\left(\frac2b-\frac2{28}\right)
\left(\frac{b-\mu_b}{b-1}\right)^{b-1},\quad
C_b=1+w_0+\frac2{28}-\frac{w_0b}{2}.
\]
The star-leaf correction follows by shorting all vertices except a vertex and its incident neighbors; the sum of the incident leverage eigenvalues is at least \(\mu_b\), one eigenvalue is 1, and AM-GM bounds the remaining \(b-1\) eigenvalues.

Set
\[
G_b=3h_b-C_b-L_b-R_{28}-X_{28}(30-b),\qquad
g^*_{28}=\min_{b=4,6,\ldots,28}G_b.
\]
The exact degree-gap values are:

| b | G_b (decimal) |
|---:|---:|
| 4 | 0.348604322424 |
| 6 | 0.350895349136 |
| 8 | 0.353064464319 |
| 10 | 0.355082718620 |
| 12 | 0.356913734877 |
| 14 | 0.358502046003 |
| 16 | 0.359775087398 |
| 18 | 0.360640004194 |
| 20 | 0.360980947207 |
| 22 | 0.360655628742 |
| 24 | 0.359494028638 |
| 26 | 0.357288874194 |
| 28 | 0.353759689112 |

Thus
\[
g^*_{28}=
\frac{93379998676184638417555687}{267868160746850845010979240}
>\frac13.
\]
The maximum root offset is
\[
H_{30}:=\max_{1\le r\le14}(h_{2r}-M_r)
=\frac{612162615483193939}{502324780031781120},
\]
attained at \(r=7,8\), and the exact tail margin
\[
1+w_0+\frac2{28}+\frac83-3H_{30}
=\frac{171868834874539067}{1172091153407489280}>0.
\]
Therefore the root-tail inequality holds for every \(n\ge8\), since \(ng^*_{28}>8/3\).

The remaining small orders are exact:
- \(n=5\): four-edge-connectivity forces \(B=K_5\). For each target, the base current vector is \((2/5,1/5,1/5,1/5)\), and after raising its incident resistances to \(29/28\) it is \((19/48,29/144,29/144,29/144)\). Hence \(S_{K_5}(a)=59/60\), and the local-dual margin\n  \(M_2-(59/60-4c_{30}+4M_{13})=305905655037972865/249121105412609664>0\).
- \(n=6\): all degrees are 4; the exact small-order root margin is\n  \(73595101001865825326231426227/244295762601127970650013066880\)>0.
- \(n=7\): all degrees are 4 or 6; the exact small-order root margin is\n  \(1862978227699191198069658634213/9702031714730510834386233227520\)>0.

The potentials also satisfy \(M_1\le c_{30}\), \(M_1\ge-1/6\), and \(M_i+M_j\le M_{i+j}\) whenever \(i+j\le14\). Together with the current-score comparison in the exact variational criterion, these estimates prove the stated 4-edge-connected local dual.

## 4. Pure cycle blocks

The all-degree-2 cycle block can also be handled exactly. Let B=C_n, root a, and let k be the distance from a to a target v along one of the two arcs. With delta=lambda-1=1/28, the two base currents into v are ((n-k)/n,k/n), while after raising the two target-incident edge resistances to lambda they are ((n-k+delta)/(n+2delta),(k+delta)/(n+2delta)). Summing the cross-products over k=1,...,n-1 and subtracting 1/30 per target gives
\[
S_{C_n}(a)=(n-1)\frac{133n-63}{15(14n+1)}.
\]
Since h_2=2/3, we have c_{30}-M_{14}=19/30. Therefore the cycle local-dual left side before M_1 is
\[
S_{C_n}(a)-(n-1)(c_{30}-M_{14})
=-\frac{29(n-1)}{6(14n+1)}\le-\frac16\le M_1,
\]
where the final inequality uses the exact Lean-checked bound M_1>=-1/6. Thus every simple cycle block satisfies the d=30 local dual. This is a pure series-class case; it does not settle mixed 2-edge-cut blocks.

## 5. Reproducibility and limitations

The Lean file checks the d=30 rational definitions, all 1,726 admissible cut triples for \(z=4,\ldots,26\), all 324 low-node charge values, all 13 degree gaps, the 91 superadditivity pairs, both maximizing root offsets, and the small-order margins. It checks arithmetic only; it does not formalize the graph-theoretic transfer-current and quotient-tree arguments.

The Python script independently reproduces the same exact Fraction calculations using only the standard library. No floating-point arithmetic is used in any assertion.

Still required for the unrestricted d=30 cap theorem:
1. Extend the local dual across mixed biconnected 2-edge-cut / series-class blocks beyond the pure cycle case.
2. Handle local degree 30.
3. Obtain two independent persistent-identity reviews of the full proof, including the correspondence with the original cap statement.

This is a significant 4-edge-connected partial theorem, not a complete solution.
