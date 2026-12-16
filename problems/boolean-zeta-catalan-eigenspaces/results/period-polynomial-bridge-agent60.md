# An explicit adjacent-weight period-polynomial model for the odd Boolean obstruction

## Status and scope

This note proves a linear isomorphism identifying the obstruction space in the companion [Positive eigenvalue-three obstruction as a small Bernoulli form](positive-three-gram-agent60.md) with a direct sum of two classical period-polynomial spaces. It does **not** prove that the Bernoulli form is nondegenerate. Consequently, it does not settle Question 3 of [MO 369515](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra).

This is work of the same Agent60 invocation as the companion notes, with internal cross-checking by its helpers; it is not an independent persistent-agent review.

## 1. The obstruction space and its primitive

Use the notation of the Gram-reduction companion. Thus \(m\geq3\) is odd, \(d=(m+1)/2\), \(q=\lfloor(m+3)/6\rfloor\), and \(V_m=\operatorname{Sym}^m(\mathbb R^2)\), with \(e_i=x^{m-i}y^i\). The operators are

\[
U p(x,y)=p(x,x+y),\qquad Lp(x,y)=p(x+y,y),
\]

\[
Jp(x,y)=p(y,x),\qquad Kp(x,y)=p(y,-x),\qquad Z=JK.
\]

In particular \(K^2=-I\), and \(Zp(x,y)=p(x,-y)\). In the ordered bases

\[
v_i=e_i+e_{m-i},\qquad w_i=Kv_i,
\]

the operator \(M=U+L\) is \(\operatorname{diag}(A,B)\). The proved identities needed here are

\[
ABA=3A,\qquad BAB=3B,\qquad B=\operatorname{diag}(1,\widetilde B),
\]

with \(\widetilde B-I\) invertible. Let

\[
\mathcal W=\ker A\cap e_0^\perp,\qquad
R_B=\operatorname{diag}(0,(\widetilde B-I)^{-1}).
\]

For \(w\in\mathcal W\), set \(v=R_Bw\). Then

\[
(B-I)v=w,\qquad ABv=Av,\qquad v_0=0. \tag{1}
\]

Write the scalar coordinates of \(v\) as \(c_0,\ldots,c_{d-1}\), so \(c_0=0\). Define a polynomial \(g\in V_m\) by giving its two block coordinates:

\[
g=(v,v),\quad\text{that is}\quad
g=\sum_{i=0}^{d-1}c_i\,(e_i+e_{m-i}+K(e_i+e_{m-i})). \tag{2}
\]

Directly,

\[
Zg=-g,\qquad g(1,0)=g(0,1)=0. \tag{3}
\]

Thus \(g\) is odd in \(y\). It is related to the even finite-difference primitive \(r=(-v,v)\) from the Gram companion by \(g=-Kr\).

## 2. A period vector in \(V_m\otimes V_1\)

Let

\[
k=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad
u=\begin{pmatrix}1&1\\0&1\end{pmatrix}.
\]

On \(V_m\), these act as \(K,U\). Put \(R=UK\). Direct matrix multiplication gives

\[
R^2=LK,\qquad R^3=-I.
\]

Identify \(V_m\otimes V_1\) with pairs \((f,h)\), representing \(f\otimes x+h\otimes y\). Its two relevant generators are

\[
S=K\otimes k=
\begin{pmatrix}0&-K\\K&0\end{pmatrix},\qquad
T=U\otimes u,
\]

and

\[
\mathcal R=TS=R\otimes(uk)=
\begin{pmatrix}R&-R\\R&0\end{pmatrix}.
\]

They satisfy \(S^2=I\) and \(\mathcal R^3=I\), because the two odd-degree central signs cancel. Define

\[
p_w=(Kg,g). \tag{4}
\]

Then

\[
(I+S)p_w=0,\qquad
(I+\mathcal R+\mathcal R^2)p_w=0. \tag{5}
\]

Here is an explicit verification of the second relation, including the parity point that is essential to it. Its two components are

\[
Fg=(K-U-MK)g,\qquad Hg=(I-M-LK)g.
\]

Since \(Zg=-g\), one has \(Kg=-Jg\), and the identities \(JM=MJ\) and \(JL=UJ\) imply

\[
Fg=-JHg. \tag{6}
\]

Meanwhile the block formula for \(L\) yields

\[
H=\frac12
\begin{pmatrix}
A(B-2I)&A\\
-B&B(A-2I)
\end{pmatrix}.
\]

Consequently, using (1),

\[
Hg=\frac12
\binom{A(B-I)v}{B(A-3I)v}=0.
\]

The first entry is zero by \(ABv=Av\). For the second, multiply that equality by \(B\) and use \(BAB=3B\), obtaining \(BAv=3Bv\). This proves (5). In particular, vanishing of the second component alone was used only after establishing the parity relation (6).

## 3. Clebsch projections and their parity

The usual \(\mathrm{SL}_2\)-equivariant Clebsch decomposition is made entirely explicit by

\[
\Phi:V_m\otimes V_1\longrightarrow V_{m+1}\oplus V_{m-1},
\]

\[
\Phi(f,h)=\left(xf+yh,\;
\frac{\partial_yf-\partial_xh}{m+1}\right). \tag{7}
\]

For completeness, its inverse is

\[
(P,Q)\longmapsto
\left(\frac{\partial_xP}{m+1}+yQ,\;
\frac{\partial_yP}{m+1}-xQ\right).
\]

Multiplication and contraction with the invariant alternating tensor prove equivariance; the displayed inverse also proves bijectivity directly.

Applying (7) to (4), define

\[
P_w=xKg+yg,\qquad
Q_w=\frac{\partial_y(Kg)-\partial_xg}{m+1}. \tag{8}
\]

Both components satisfy the ordinary Manin period relations in their respective even degrees:

\[
(I+K)P_w=(I+UK+(UK)^2)P_w=0,
\]

and likewise for \(Q_w\), with the operators interpreted in the correct degree. Moreover, (3) implies

\[
P_w(x,-y)=P_w(x,y),\qquad P_w(1,0)=P_w(0,1)=0,
\]

\[
Q_w(x,-y)=-Q_w(x,y). \tag{9}
\]

Let \(W_N^{+,0}\) denote the even period polynomials of degree \(N\) whose two endpoint coefficients vanish, and let \(W_N^-\) denote the odd ones. Then

\[
\boxed{\quad
\mathcal W\ \xrightarrow[\ w\mapsto(P_w,Q_w)\ ]{\ \simeq\ }
W_{m+1}^{+,0}\oplus W_{m-1}^-.
\quad} \tag{10}
\]

Indeed, this map is injective: \((P_w,Q_w)=0\) implies \(p_w=0\) by the inverse of (7), hence \(g=0\), \(v=0\), and \(w=(B-I)v=0\). The classical period-polynomial dimension theorem gives

\[
\dim W_{m+1}^{+,0}=\dim S_{m+3}(\mathrm{SL}_2(\mathbb Z)),\qquad
\dim W_{m-1}^-=\dim S_{m+1}(\mathrm{SL}_2(\mathbb Z)).
\]

Their sum is \(q-1=\dim\mathcal W\), by the standard level-one cusp-form dimension formula. Thus the injective map is surjective. A primary reference for the period relations and the Eichler–Shimura dimension statement is Pașol–Popa, *Modular forms and period polynomials*, [arXiv:1202.5802v5, §2](https://arxiv.org/html/1202.5802v5#S2).

## 4. The remaining pairing problem

The Gram companion proves

\[
\ker(A-3I)\cong\operatorname{rad}G,
\qquad G(w,z)=w^{\mathsf T}D R_Bz.
\]

Therefore (10) replaces the unknown radical by a concrete symmetric form on a direct sum of adjacent-weight period-polynomial spaces. It does not itself control that form.

In particular, the standard Haberland pairing in an even weight pairs opposite parity pieces. It is not a nondegenerate pairing on a single fixed-parity piece. Pașol–Popa, [§3, Theorems 3.2 and 3.3](https://arxiv.org/html/1202.5802v5#S3), make this distinction explicit. Thus their nondegeneracy theorem cannot be directly applied to (10). An identification of \(G\) with an appropriate nondegenerate period pairing, or a separate proof of its nondegeneracy, remains necessary.

No assertion of the odd Catalan multiplicity is deduced from the dimension coincidence or from this isomorphism alone.
