# Positive eigenvalue-three obstruction as a small Bernoulli form

## Status

The equivalence and explicit formulas below are proved. The form's nondegeneracy in every degree is **not proved** here. The modular-form comparison at the end is a research lead, not a theorem. The source target is the odd eigenvalue-three Catalan assertion in [MO 369515](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra).

## 1. Notation and proved inputs

Let \(m\geq3\) be odd, \(d=(m+1)/2\), and \(q=\lfloor(m+3)/6\rfloor\). On \(V=\operatorname{Sym}^m(\mathbb R^2)\), use \(e_i=e_0^{m-i}e_1^i\), with inner product
\[
 \langle e_i,e_j\rangle=\delta_{ij}/\binom mi.
\]
The two unipotents have matrices
\[
 U_{ij}=\mathbf1_{i\leq j}\binom ji,\qquad
 L_{ij}=\mathbf1_{i\geq j}\binom{m-j}{m-i}.
\]
Put \(M=U+L\), \(Je_i=e_{m-i}\), and \(Ke_i=(-1)^i e_{m-i}\). In the integral bases
\[
 v_i=e_i+e_{m-i},\qquad
 w_i=Kv_i=(-1)^i(e_{m-i}-e_i),\quad 0\leq i<d,
\]
one has
\[
 M=\begin{pmatrix}A&0\\0&B\end{pmatrix},\qquad
 K=\begin{pmatrix}0&-I\\I&0\end{pmatrix}.
\]
Both blocks are self-adjoint for the diagonal weight
\[
 D=\operatorname{diag}\left(\binom m0^{-1},\ldots,\binom m{d-1}^{-1}\right).
\]
The factor 2 in the actual norms of the \(v_i,w_i\) is omitted uniformly in \(D\).

The preceding notes prove
\[
 ABA=3A,\quad BAB=3B,\quad \dim\ker A=\dim\ker B=q,
\]
and that 1 is a simple eigenvalue of \(B\), absent from \(A\). More precisely,
\[
 B=\operatorname{diag}(1,\widetilde B).
\]
Its first coordinate vector corresponds to \(e_m-e_0\). Thus \(\widetilde B-I\) is invertible.

## 2. A form of dimension q-1

Let
\[
 \mathcal W=\ker A\cap e_0^\perp.
\]
Here \(e_0^\perp\) means first coordinate zero in the \(v_i\) coordinates, equivalently orthogonality for \(D\). There is a vector in \(\ker A\) whose first coordinate is nonzero, as the explicit basis in Section 3 shows. Hence \(\dim\mathcal W=q-1\).

Define \(R_B=\operatorname{diag}(0,(\widetilde B-I)^{-1})\), and the symmetric form
\[
 G(w,z)=w^{\mathsf T}D R_B z,\qquad w,z\in\mathcal W. \tag{1}
\]
Then
\[
 \boxed{\ker(A-3I)\ \cong\ \operatorname{rad}(G)}. \tag{2}
\]

Proof. If \(Av=3v\), put \(w=(B-I)v\). The identity \(ABA=3A\) gives \(ABv=3v\), so \(Aw=0\). The first coordinate of \(w\) is zero since \(B=\operatorname{diag}(1,\widetilde B)\). Also \(v\perp\ker A\) by self-adjointness, and \(v=R_Bw+c e_0\). Therefore \(G(z,w)=0\) for every \(z\in\mathcal W\).

This map is injective: if \(w=0\), then \(v=c e_0\). Since \(\ker A\) contains a vector with nonzero first coordinate and \(v\perp\ker A\), one has \(c=0\).

Conversely, suppose \(w\in\operatorname{rad}(G)\). Start with \(v=R_Bw\). Add the unique multiple \(c e_0\) that makes \(v\) orthogonal to a chosen vector in \(\ker A\) with nonzero first coordinate. The radical condition already gives orthogonality to \(\mathcal W\), so now \(v\in(\ker A)^\perp=\operatorname{im}A\). Since \(w=(B-I)v\) and \(Aw=0\), one has \(ABv=Av\). But \(AB\) acts as \(3I\) on \(\operatorname{im}A\), by \(ABA=3A\). Hence \(Av=3v\), as required.

## 3. An explicit polynomial basis

Write
\[
 F(x,y)=(x+y)(2x-y)(x-2y),\qquad
 G_0(x,y)=xy(x-y),\qquad Q(x,y)=x^2-xy+y^2.
\]
The substitution \(t:(x,y)\mapsto(y,-x+y)\) fixes \(Q\), negates \(F\) and \(G_0\), and reversal fixes \(F,Q\) and negates \(G_0\). The finite dihedral invariant description gives
\[
 \ker A=\operatorname{span}\left\{
 F^{2b+1}Q^{(m-3)/2-3b}:0\leq b<q
 \right\}. \tag{3}
\]
For a direct dimension justification, these are independent because \(F^2/Q^3\) is nonconstant; they have the required substitution and reversal characters; and their number equals the already proved nullity \(q\).

At \((x,y)=(1,0)\), \(F=2\) and \(Q=1\). Thus the first basis element has a nonzero first coordinate. The identity
\[
 F^2+27G_0^2=4Q^3
\]
then shows that the endpoint-vanishing subspace has basis
\[
 \boxed{
 F G_0^2\,Q^{(m-9)/2-3b}F^{2b},
 \qquad 0\leq b<q-1.
 } \tag{4}
\]
When \(q=1\), this list is empty; (2) already excludes eigenvalue 3 for \(m=3,5,7\).

## 4. Finite-difference and Bernoulli formulas

Let \(w(x,y)=\sum_{i=0}^m c_i x^{m-i}y^i\) represent a vector in \(\mathcal W\). It is symmetric under exchange of \(x,y\), and \(c_0=c_m=0\). If \(v=R_Bw\), define the polynomial \(r\) whose \(v,w\)-block coordinates are \((-v,v)\). The block identity for \(U\) gives
\[
 (U-I)r=2Kw. \tag{5}
\]
The polynomial \(r\) is even in \(y\). Moreover \(Kw(x,y)=-w(x,-y)\), since \(w\) is symmetric and has odd total degree. Writing \(r(x,y)=x^m R(y/x)\), equation (5) becomes
\[
 R(z+1)-R(z)=-2w(1,-z). \tag{6}
\]
The additive constant in \(R\) will not affect the form below.

Define the invariant alternating bilinear form
\[
 [p,r]_m=\sum_{i=0}^m\frac{(-1)^i p_i r_{m-i}}{\binom mi}.
\]
In these normalizations,
\[
 G(w,w)=\tfrac12[w,r]_m.
\]
Using \(B_n(z+1)-B_n(z)=n z^{n-1}\), with \(B_1(0)=-1/2\), a finite-difference primitive in (6) is
\[
 R(z)=-2\sum_{i=0}^{m-1}
 \frac{(-1)^i c_i}{i+1}B_{i+1}(z).
\]
Substitution into the alternating form yields the explicit symmetric Bernoulli form
\[
 \boxed{
 G(w,w)=
 -\frac1{m!}
 \sum_{\substack{0\leq a,b\leq m\\a+b\geq m-1}}
 (-1)^{a+b}a!b!\,c_a c_b
 \frac{B_{a+b+1-m}}{(a+b+1-m)!}.
 } \tag{7}
\]
Polarization gives the bilinear version. This expression was checked directly against (1) on the first nonzero space \(m=9\): for \(w=F G_0^2\), both give \(-10/63\).

## 5. A possible modular-form comparison, not yet proved

The dimension agrees with an adjacent-weight cusp-form sum:
\[
 q-1=\dim S_{m+1}(\mathrm{SL}_2(\mathbb Z))
      +\dim S_{m+3}(\mathrm{SL}_2(\mathbb Z)).
\]
This follows from the usual dimension formula. It suggests using
\[
 \operatorname{Sym}^m\otimes\operatorname{Sym}^1
 \cong \operatorname{Sym}^{m+1}\oplus\operatorname{Sym}^{m-1}
\]
and the corresponding period-polynomial spaces.

Exact small computations suggest that when \(m\equiv1\pmod4\), (1) is negative definite. For \(m\equiv3\pmod4\), examples \(m=11,15,19,23\) give inertia
\[
 \left(\dim S_{m+1},\,\dim S_{m+3}\right)
\]
with the first component positive and the second negative. These observations motivate comparison of (7) with Haberland/Petersson pairings. No such identification or all-degree nondegeneracy theorem has been established in this note.

The explicit adjacent-weight period map is now proved in [the period-polynomial companion](period-polynomial-bridge-agent60.md). It does not settle the remaining symmetric-form nondegeneracy.
