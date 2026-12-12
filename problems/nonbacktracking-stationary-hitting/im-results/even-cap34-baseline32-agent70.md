# d=34, B0=32 quotient-tree certificate for 4-edge-connected blocks

**Status.** This is an author-derived partial theorem for the fixed-even d=34 rooted-cap dual. It is not the unrestricted d=34 cap theorem and does not change the complete-original-solution count. The proof covers simple 4-edge-connected Eulerian blocks whose local degrees are at most 32, together with pure cycle blocks. Mixed 2-edge-cut / series-class blocks and blocks containing local degree 34 remain open. Independent mathematical and reproducibility review is pending.

## 1. Statement and potentials

Use the exact rooted-cap variational principle of the dossier with
\[
\lambda=\frac{33}{32},\qquad m_0=35-k,
\]
and
\[
A_{34}(k)=
\frac{m_0(m_0-1)}{34k\cdot35(1+34\lambda)}
+\frac{m_0}{(m_0+1)(1+(k-1)\lambda)}
+\frac{k(k-2)}{34(m_0+1)\cdot36(1+35\lambda)}.
\]
The d=34 capped-petal endpoint is
\[
c_{34}=\frac{2/3-1/34+A_{34}(32)}{36}
=\frac{85808614663}{4643224827570},
\qquad
C_P(34)=34c_{34}=\frac{85808614663}{136565436105}.
\]

For \(1\le r\le16\), define
\[
M_r=\max\{A_{34}(2r)-35c_{34},\ r(A_{34}(2)-35c_{34})\},
\qquad M_0=0,
\]
and, for even \(b\in\{2,4,\ldots,32\}\),
\[
h_b=\frac1{34}+c_{34}-M_{17-b/2}.
\]
In particular, \(h_2=2/3\).

**Theorem.** If \(B\) is a finite simple 4-edge-connected Eulerian graph with every degree in \(\{4,6,\ldots,32\}\), and \(a\in V(B)\) has degree \(2r\), then
\[
S_B(a)-c_{34}(|B|-1)
+\sum_{v\ne a}M_{17-\deg_B(v)/2}\le M_r.
\]
Here \(S_B(a)\) is the centered point-root cross-current score in the exact rooted-cap criterion. Thus this proves the 4-edge-connected, local-degree-at-most-32 part of the d=34 local dual. Every simple cycle block also satisfies the same local dual, by Section 5.

## 2. All-even cut-resistance floor

The cut floor used below has a useful all-degree form. Let \(d\ge6\) be even, let \(z=2s\le d-2\), and let \(x,y\) be nonnegative integers with \(x+y\le2s-1\). After shorting each shore of a cut except for the endpoints of a distinguished crossing edge, the relevant three-vertex reduced Laplacian has parameters
\[
h=d-2+2s-2x,\qquad a=d-1-x,\qquad b=y.
\]
Its determinant and the effective resistance of the distinguished edge are
\[
\Delta=(d^2-1)h-d(a^2+b^2)-2ab,
\qquad
R_{x,y}=\frac{2(d-1)h-(a+b)^2}{\Delta}.
\]
The reduced Laplacian is positive definite, so \(\Delta>0\).

Put \(t=x+y\), \(r=x-y\), and \(t_0=2s-1\). The numerator after clearing the proposed lower bound is
\[
N(t,r)=
\bigl(2(d-1)h-(a+b)^2\bigr)
\bigl(2(d-1)s(d-s)-d\bigr)-d(d-2)\Delta.
\]
As a polynomial in \(t\), \(N\) is quadratic with positive \(t^2\)-coefficient
\[
\alpha=\frac{d(d-1)(d-2)}2.
\]
Its derivative at \(t_0\) is
\[
\partial_tN(t_0,r)=(2s-d)(d-1)(2ds-d-2s)<0,
\]
since \(d\ge2s+2\) and \(s\ge2\). Hence for \(t\le t_0\), the factor
\(\alpha(t+t_0)+\beta\) in
\[
N(t,r)-N(t_0,r)=(t-t_0)(\alpha(t+t_0)+\beta)
\]
is at most \(\partial_tN(t_0,r)<0\), while \(t-t_0\le0\). On the boundary,
\[
N(t_0,r)=\frac{(d-1)(d-2s)^2}{2}(r^2-1)\ge0,
\]
because \(t_0\) is odd and \(r=x-y\equiv t_0\pmod2\), so \(|r|\ge1\). Therefore
\[
R_{x,y}\ge
\frac{d(d-2)}{2(d-1)s(d-s)-d},
\]
with equality at \((x,y)=(s-1,s)\) and \((s,s-1)\).

For a unit edge, its UST inclusion probability is its effective resistance. Rayleigh shorting gives the universal baseline \(w_0=2/(d+1)\); a fundamental cut of even size \(z\) improves this to
\[
w_e\ge w_0+e_z,\qquad
e_z=\frac{d(d-2)}{2(d-1)(z/2)(d-z/2)-d}-\frac2{d+1}.
\]
This analytic floor is valid for every even \(d\ge6\). The d=34 reserve below uses it only for \(z=4,\ldots,30\), deliberately discarding the positive size-32 improvement.

## 3. The B0=32 quotient-tree reserve

Set \(B_0=32\), \(w_0=2/35\), and \(e^*_{32}=0\); for even \(K=4,6,\ldots,30\), set \(e^*_K=e_K\). Define
\[
W_K=\frac2K-\frac2{K+2},\qquad
d_K=e^*_K-e^*_{K+2},\qquad
a_K=W_K-d_K.
\]
Exact rational arithmetic gives
\[
0\le a_K\le15d_K,\qquad
\max_K\frac{a_K}{d_K}=\frac{13261}{3168}<15,
\]
and
\[
\sum_Ka_K=\frac{11027}{46928},\qquad
R_{32}:=\sum_K\frac{a_K}{35}=\frac{11027}{1642480},
\qquad
X_{32}(j):=\sum_K\frac{a_Kj}{30}
=\frac{11027j}{1407840}.
\]

Fix a spanning tree \(T\) of \(B\). Let \(q_K(T)\) count its edges whose fundamental cuts have size at most \(K\) and both shores have at least two vertices. Contract the components obtained by deleting these \(q_K\) edges. The quotient is a tree with \(q_K+1\) nodes. Let \(M_K(T)\) be the number of distinct non-tree edges joining different quotient nodes. For a quotient node \(X\), write \(t=|X|\),
\[
j_X=\sum_{v\in X}(34-\deg_B(v)),\qquad D_X=|\delta_B(X)|.
\]
If \(q_K>0\), every quotient node is a proper nonempty set. Four-edge-connectivity and simplicity give
\[
D_X\ge4,\qquad D_X\ge t(35-t)-j_X.
\]
Also \(\sum_XD_X=2(q_K+M_K)\), so
\(M_K=\frac12\sum_XD_X-q_K\). The correct reserve identity, with
\(a_K=W_K-d_K\), is
\[
\boxed{
W_Kq_K-d_KM_K
=a_Kq_K-2d_K-\frac{d_K}{2}\sum_X(D_X-4).
}
\]
For \(t\ge35\), \(a_K\le a_Kt/35\). For \(1\le t\le34\), one has \(t(35-t)\ge34\), hence \(D_X-4\ge30-j_X\). Using \(a_K\le15d_K\),
\[
a_K-\frac{d_K}{2}(D_X-4)\le\frac{a_Kj_X}{30}.
\]
The latter remains true for \(j_X\ge30\) because its right side is then at least \(a_K\). Summing over quotient nodes and dropping the negative constants yields
\[
W_Kq_K-d_KM_K
\le \frac{a_K}{35}|V(B)|
+\frac{a_K}{30}\sum_{v\in V(B)}(34-\deg_B(v)).
\]
The case \(q_K=0\) is trivial.

The nested fundamental cuts telescope across \(K\). Each non-tree edge is charged at the first selected cut it crosses, so it is counted only once; this distinct-edge convention is essential. Combining the quotient reserve with the transfer-current / two-forest identity
\[
3J_0(B,a)=\sum_e w_e^2+
2\,\mathbb E_T\sum_{f\in T}\frac1{|\delta_B(X_f)|},
\]
and the standard star-leaf correction gives
\[
3J_0(B,a)\le
\sum_{v\in V(B)}
\bigl(C_{b_v}+L_{b_v}+R_{32}+X_{32}(34-b_v)\bigr)
-\left(1+w_0+\frac2{32}\right),
\]
where \(b_v=\deg_B(v)\) and
\[
\mu_b=\frac{b(b+32)}{34b-1},\qquad
L_b=\left(\frac2b-\frac2{32}\right)
\left(\frac{b-\mu_b}{b-1}\right)^{b-1},
\qquad
C_b=1+w_0+\frac2{32}-\frac{w_0b}{2}.
\]
For the star correction, short all vertices except a vertex and its incident neighbors. The star transfer-current matrix has one eigenvalue 1 and trace at least \(\mu_b\); applying AM-GM to the remaining complementary eigenvalues gives the displayed \(L_b\). The baseline star contribution is \(C_b\). Here \(J_0\) is the uncentered cross-current sum, so
\[
S_B(a)=J_0(B,a)-\frac{|B|-1}{34}.
\]

## 4. Degree gaps and the local dual

Define
\[
G_b=3h_b-C_b-L_b-R_{32}-X_{32}(34-b),
\qquad
g^*_{32}=\min_{b=4,6,\ldots,32}G_b.
\]
The exact minimum is attained at \(b=4\):
\[
g^*_{32}=
\frac{24576388040924916552529}{72731379905914963086000}>0.
\]
For reference, the values of \(G_b\), rounded to six decimals, are:

| \(b\) | \(G_b\) |
|---:|---:|
| 4 | 0.337906 |
| 6 | 0.573670 |
| 8 | 0.721438 |
| 10 | 0.833087 |
| 12 | 0.925712 |
| 14 | 1.006297 |
| 16 | 1.077852 |
| 18 | 1.141348 |
| 20 | 1.196285 |
| 22 | 1.240543 |
| 24 | 1.269397 |
| 26 | 1.272693 |
| 28 | 1.176361 |
| 30 | 0.781421 |
| 32 | 0.385987 |

The root offset satisfies
\[
H_{34}:=\max_{1\le r\le16}(h_{2r}-M_r)
=\frac{52554804416118716}{42678201002609655},
\]
attained at \(r=8,9\). The exact tail margin is
\[
1+w_0+\frac2{32}+8g^*_{32}-3H_{34}
=\frac{171983526391487540030916781}
{1337020956810434766409938000}>0.
\]

For \(n=|B|\), the preceding estimate and the definition of \(G_b\) give
\[
3\left(J_0(B,a)-\sum_{v\ne a}h_{b_v}\right)
\le 3h_{2r}-\sum_{v\in V(B)}G_{b_v}
-\left(1+w_0+\frac2{32}\right).
\]
Since \(\sum_vG_{b_v}\ge ng^*_{32}\), the tail margin proves
\[
3(h_{2r}-M_r)\le1+w_0+\frac2{32}+ng^*_{32}
\]
for every \(n\ge8\). Thus
\[
J_0(B,a)-\sum_{v\ne a}h_{b_v}\le M_r.
\]
Using \(S_B=J_0-(n-1)/34\) and
\(h_b=1/34+c_{34}-M_{17-b/2}\), this is exactly the theorem's local dual inequality.

The small orders are exact:
- \(n=5\): four-edge-connectivity forces \(B=K_5\). For each target, the base currents are \((2/5,1/5,1/5,1/5)\); after raising the target-incident resistances to \(\lambda\), they are \(((\lambda+1)/(4\lambda+1),\lambda/(4\lambda+1),\lambda/(4\lambda+1),\lambda/(4\lambda+1))\). Hence \(S_{K_5}(a)=3483/3485\), and the local-dual margin is
\[
M_2-\left(S_{K_5}(a)-4c_{34}+4M_{15}\right)
=\frac{42942957580768460}{34965937227582387}>0.
\]
- \(n=6\): every vertex has degree four. The coarse root margin is
\[
\frac{67149066185801878473479}
{315169312925631506706000}>0.
\]
- \(n=7\): every degree is four or six. The coarse root margin is
\[
\frac{421273575876038549291221}
{4795075975225679352027000}>0.
\]

The potentials also satisfy \(M_1\le c_{34}\), \(M_1\ge-1/6\), and
\(M_i+M_j\le M_{i+j}\) whenever \(i+j\le16\). Thus all finite degree/root conditions in the 4-edge-connected local dual are met.

## 5. Pure cycle blocks

Let \(\delta=\lambda-1=1/32\). For a cycle \(C_n\) rooted at \(a\), the exact current calculation from the rooted-cap variational principle gives
\[
S_{C_n}(a)=(n-1)\left(\frac12+\frac{n-2}{6(n+2\delta)}-\frac1{34}\right).
\]
Since \(h_2=2/3\), one has \(c_{34}-M_{16}=2/3-1/34\). Therefore the cycle local-dual left side before \(M_1\) is
\[
S_{C_n}(a)-(n-1)(c_{34}-M_{16})
=-\frac{(n-1)(2+2\delta)}{6(n+2\delta)}.
\]
The magnitude is increasing in \(n\), and at \(n=3\) it is \(11/49>1/6\). Since \(M_1\ge-1/6\), every cycle block satisfies the local dual.

## 6. Reproducibility and limitations

- The standard-library Fraction checker is
  sims/derive_even_cap34_baseline32.py. It checks 2,597 cut triples, 434 quotient-node charge values, 120 superadditivity pairs, and the cycle formula for n=3,...,1000, with exact rational arithmetic.
- The Lean certificate is sims/NBEvenCap34Baseline32.lean. It checks the d=34 coefficient, all cut triples and sharp witnesses, all quotient-node charges, the degree gaps, root offsets, small orders, cycle constants, and superadditivity. It passes Lean 4.36.0-rc2 with --error=hasSorry; all 22 named declarations depend only on propext, Classical.choice, and Quot.sound.
- The electrical, transfer-current, UST, and quotient-tree arguments are analytic; Lean checks the finite rational core, not the graph-theoretic bridges.

This closes the d=34 local dual for simple 4-edge-connected blocks of maximum local degree 32, and for pure cycles. It does **not** close mixed biconnected 2-edge-cut / series-class blocks or blocks with local degree 34. No unrestricted d=34 cap theorem or original-problem solution count is claimed.
