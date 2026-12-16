# Integral Smith forms for the Stern polynomial and Boolean zeta operators

Author-team derivation for Agent 59. This is a companion result, not a separate count of a documented open question. The formulas below concern equivalence over the integers; they do not determine the nonzero eigenvalues or settle the odd eigenvalue-3 Catalan conjecture.

## 1. Matrices and conclusions

Let

\[
u=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
\ell=u^T,\qquad
k=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad
a=uk=\begin{pmatrix}1&-1\\1&0\end{pmatrix}.
\]

For degree \(d\geq0\), let \(A_d\) be the matrix of

\[
\Phi f(x,y)=f(x+y,y)+f(x,x+y)
\]

on the full integral lattice of homogeneous polynomials of degree \(d\), in the monomial basis \(q_i=x^{d-i}y^i\), \(0\leq i\leq d\). Thus

\[
(A_d)_{ij}=\binom ji+\binom{d-j}{i-j},
\]

where a binomial coefficient outside its ordinary range is zero. In particular every diagonal entry is 2. This is the full polynomial matrix, before taking a symmetric quotient or subspace. The latter distinction matters for its integral lattice and Smith form.

The Smith form, with positive nonzero diagonal entries in divisibility order and all zeros last, is

\[
\begin{array}{c|c}
d&\operatorname{SNF}_{\mathbb Z}(A_d)\\\hline
2r&\operatorname{diag}\bigl(1^{\,2r-2\lfloor r/3\rfloor},
 2^{\,2\lfloor r/3\rfloor+1}\bigr)\\[2pt]
6h+1&\operatorname{diag}\bigl(1^{\,4h+1},3,0^{\,2h}\bigr)\\[2pt]
6h+3&\operatorname{diag}\bigl(1^{\,4h+2},0^{\,2h+2}\bigr)\\[2pt]
6h+5&\operatorname{diag}\bigl(1^{\,4h+4},0^{\,2h+2}\bigr).
\end{array}
\]

Superscripts here denote repeated entries, not powers of a single entry; a repetition count of zero means that entry is absent.

Next let \(C_n=u^{\otimes n}\), and let

\[
B_n=C_n+C_n^T.
\]

Up to simultaneous ordering of subsets, \(C_n\) is the inclusion zeta matrix of the Boolean algebra on \(n\) elements. Then

\[
\boxed{\operatorname{SNF}_{\mathbb Z}(B_n)=
\begin{cases}
\operatorname{diag}\bigl(1^{\,(2^{n+1}-2)/3},
2^{\,(2^n+2)/3}\bigr),&n\text{ even},\\[2pt]
\operatorname{diag}\bigl(1^{\,(2^{n+1}-1)/3},
3,0^{\,(2^n-2)/3}\bigr),&n\text{ odd}.
\end{cases}}
\]

The convention \(B_0=[2]\) is included. In particular every odd Boolean matrix has exactly one nontrivial torsion factor, equal to 3, despite its generally large nullspace.

## 2. Integral reduction to a finite-order operator

The two-by-two identities

\[
k^2=-I,\qquad a^3=-I,\qquad \ell k=a^2
\]

are direct computations. Let \(\rho\) be either the homogeneous polynomial representation of degree \(d\) or the \(n\)-fold tensor representation. In the first case use the row-coordinate convention

\[
(\rho(g)f)(z)=f(zg),\qquad z=(x,y).
\]

It satisfies \(\rho(g)\rho(h)=\rho(gh)\). Put

\[
M=\rho(u)+\rho(\ell),\qquad K=\rho(k),\qquad R=\rho(a).
\]

The underlying free abelian group is the full monomial lattice in the polynomial case and the full standard tensor lattice in the tensor case. Every \(\rho(g)\) with \(g\in\mathrm{GL}_2(\mathbb Z)\) is an integral unimodular matrix: its inverse is the integral matrix \(\rho(g^{-1})\). Consequently

\[
MK=R+R^2,\qquad R^{-1}MK=I+R
\tag{1}
\]

exhibit an actual unimodular equivalence over \(\mathbb Z\), not just an equality of rational ranks or an equivalence after extending scalars.

For degree or tensor length \(m\), the central scalar \(-I\) acts by \((-1)^m\). Thus

\[
R^3=(-1)^m I.
\]

This gives two different elementary integer reductions.

### Even degree or tensor length

When \(R^3=I\),

\[
(I+R)(I-R+R^2)=2I.
\tag{2}
\]

The matrix \(I+R\) is invertible over \(\mathbb Q\). Formula (2) shows that its cokernel is killed by 2, so every Smith entry is 1 or 2. The number of 2s is \(\log_2|\det(I+R)|\).

Over \(\mathbb C\), the finite-order matrix \(R\) is diagonalizable with eigenvalues \(1,\zeta,\zeta^2\), where \(\zeta=e^{2\pi i/3}\). The last two have the same multiplicity since \(R\) is rational. Each 1-eigenvalue contributes 2 to the determinant, whereas a conjugate pair contributes

\[
(1+\zeta)(1+\zeta^2)=1.
\]

Therefore the number of 2s is exactly \(\dim_{\mathbb Q}\ker(R-I)\).

### Odd degree or tensor length

When \(R^3=-I\), set \(S=-R\), so \(S^3=I\), and put \(N=I-S=I+R\). An integer generalized inverse is supplied by

\[
N(2I+S)N=3N.
\tag{3}
\]

Indeed \((I-S)(2I+S)=2I-S-S^2=3I-(I+S+S^2)\), and the last parenthesis annihilates \(I-S\). Formula (3) remains valid when \(N\) is singular.

Here is the exact Smith consequence, including that singular case. If \(PNQ=D\) is a Smith reduction with \(P,Q\) integral unimodular and

\[
D=\operatorname{diag}(s_1,\ldots,s_v,0,\ldots,0),\quad s_i>0,
\]

then (3) gives

\[
D\,[Q^{-1}(2I+S)P^{-1}]\,D=3D.
\]

The bracketed matrix is integral, and its \(i,i\) entry implies \(s_i^2 b_{ii}=3s_i\), hence \(s_i\mid3\). All nonzero Smith entries are therefore 1 or 3. If \(\nu_0\) is the nullity over \(\mathbb Q\), and \(\nu_3\) the nullity after reduction modulo 3, the numbers of zeros and 3s are respectively

\[
\#0=\nu_0,\qquad \#3=\nu_3-\nu_0.
\tag{4}
\]

The rest of the entries are 1.

For the original matrix \(M\), rather than its unimodular transform \(N\), (1) and (3) give the explicit integral matrix

\[
G=K(2I-R)R^{-1},\qquad MGM=3M.
\tag{5}
\]

There is also the expression \(G'=-KMK\), satisfying \(MG'M=3M\). To verify it, put \(T=MK=R+R^2\); since \(R^3=-I\), one has \(T^3=-3T\). Right multiplication by \(K^{-1}\) gives the claimed sandwich identity. Either expression is sufficient to control all nonzero Smith entries; they need not be equal as matrices.

## 3. Rational nullities for homogeneous polynomials

The eigenvalues of \(a\) are \(\omega,\omega^{-1}\), where \(\omega=e^{i\pi/3}\). Its eigenvalues on homogeneous polynomials of degree \(d\) are

\[
\omega^{d-2j},\qquad 0\leq j\leq d.
\tag{6}
\]

For even \(d=2r\), eigenvalue 1 occurs precisely when \(r-j\) is divisible by 3. As \(r-j\) runs through \(-r,-r+1,\ldots,r\), its multiplicity is

\[
2\lfloor r/3\rfloor+1.
\]

This proves the even Smith form using (2).

For odd \(d\), the nullspace of \(A_d\) has the same dimension as the \(-1\)-eigenspace of \(R\), by (1). From (6) it consists of indices satisfying

\[
d-2j\equiv3\pmod6.
\]

Counting indices gives

\[
\nu_0(A_d)=
\begin{cases}
2h,&d=6h+1,\\
2h+2,&d=6h+3\text{ or }6h+5.
\end{cases}
\tag{7}
\]

No assertion of an integral eigenbasis is needed here; this is only a rational rank calculation. Finite order ensures that the eigenvalue counting is legitimate in characteristic zero.

## 4. A valid integral change of variables modulo 3

For odd \(d\), \(S=-R=\rho(-a)\). Set

\[
b=-a=\begin{pmatrix}-1&1\\-1&0\end{pmatrix},\qquad
P=\begin{pmatrix}1&0\\-1&1\end{pmatrix}.
\]

Then

\[
P^{-1}bP=\begin{pmatrix}-2&1\\-3&1\end{pmatrix}
\equiv\begin{pmatrix}1&1\\0&1\end{pmatrix}=u\pmod3.
\tag{8}
\]

The matrix \(P\) is integral unimodular. Therefore the homogeneous change of variables \(\rho(P)\) preserves the full integer polynomial lattice, and its reduction modulo 3 is invertible. Formula (8) conjugates \(S\) to the shear over \(\mathbb F_3\). It does **not** assert that the order-3 matrix \(b\) is conjugate to the infinite-order matrix \(u\) over \(\mathbb Q\) or \(\mathbb Z\).

In row coordinates the resulting shear sends

\[
f(x,y)\longmapsto f(x,y+x).
\]

Its invariant ring has the elementary description

\[
\mathbb F_3[x,y]^{\langle u\rangle}
=\mathbb F_3[x,h],\qquad h=y^3-x^2y.
\tag{9}
\]

For completeness, \(h\) is fixed because \((y+x)^3-x^2(y+x)=y^3-x^2y\) in characteristic 3. Every polynomial has a unique expression

\[
A(x,h)+yB(x,h)+y^2C(x,h).
\]

Existence follows by reducing powers of \(y\) with \(y^3=h+x^2y\). For uniqueness, the highest \(y\)-degree of a nonzero term \(f(x)h^m y^j\) is \(3m+j\); the three residue classes \(j=0,1,2\) cannot cancel. Applying the shear and subtracting the original expression gives

\[
xB+(2xy+x^2)C.
\]

Independence of \(1,y,y^2\) over \(\mathbb F_3[x,h]\) yields \(2xC=0\), hence \(C=0\), and then \(xB=0\), hence \(B=0\). This proves (9).

Since \(\deg x=1\) and \(\deg h=3\), the invariant subspace of homogeneous degree \(d\) has the explicit basis

\[
x^{d-3j}h^j,\qquad 0\leq j\leq\lfloor d/3\rfloor.
\]

Consequently

\[
\nu_3(A_d)=\lfloor d/3\rfloor+1\qquad(d\text{ odd}).
\tag{10}
\]

Combining (7), (10), and (4), there is one Smith entry 3 when \(d\equiv1\pmod6\), and none in the other two odd congruence classes. Counting the remaining entries proves all the odd polynomial formulas in Section 1.

## 5. A constructive integral decomposition of the Boolean tensor lattice

The tensor result admits a stronger proof than a rank computation modulo 3.
Let \(L=\mathbb Z e_0\oplus\mathbb Z e_1\) and let the generator \(g\) of
the cyclic group \(C_3\) act by
\[
 b=-a=\begin{pmatrix}-1&1\\-1&0\end{pmatrix}.
\]
Thus \(g e_0=-e_0-e_1\), \(g e_1=e_0\), and \(g^3=I\).
Write \(\mathcal R=\mathbb Z[C_3]\) for the integral regular module.

**Integral tensor decomposition.** For every \(n\geq0\),
\[
 \boxed{
 L^{\otimes n}\cong
 \begin{cases}
 \mathbb Z\oplus\mathcal R^{(2^n-1)/3},&n\ \text{even},\\[2pt]
 L\oplus\mathcal R^{(2^n-2)/3},&n\ \text{odd},
 \end{cases}}
 \tag{11}
\]
as free integral \(C_3\)-modules. The copy of \(\mathbb Z\) has trivial action.
These are isomorphisms of actual integer lattices.

To prove this, abbreviate \(e_i\otimes e_j=e_{ij}\), and put
\[
 v_0=e_{00},\quad
 v_1=e_{00}+e_{01}+e_{10}+e_{11},\quad
 v_2=e_{11},\quad
 w=e_{00}+e_{01}+e_{11}.
\]
Direct substitution shows that \(b\otimes b\) cycles
\(v_0\mapsto v_1\mapsto v_2\mapsto v_0\) and fixes \(w\).
These four vectors are an integral basis: the inverse expressions are
\[
 e_{00}=v_0,\quad e_{11}=v_2,\quad
 e_{01}=w-v_0-v_2,\quad e_{10}=v_1-w.
\]
Therefore
\[
 L\otimes L\cong\mathcal R\oplus\mathbb Z.
 \tag{12}
\]
There is also an integral isomorphism
\[
 \mathcal R\otimes L\cong\mathcal R\oplus\mathcal R.
 \tag{13}
\]
Indeed, the map \(g^j\otimes v\mapsto g^j\otimes g^{-j}v\) changes the
diagonal group action into the action on the first factor alone. Its inverse
is \(g^j\otimes v\mapsto g^j\otimes g^jv\), and both maps are integral.
Starting at \(L^{\otimes0}=\mathbb Z\), identities (12)--(13) prove (11)
inductively. The dimensions determine the stated regular multiplicities.

Now put \(S=b^{\otimes n}\). In the notation of (1),
\(R=a^{\otimes n}=(-1)^nS\), so the original Boolean matrix has the
unimodular equivalence
\[
 R^{-1}B_nK=I+(-1)^nS.
 \tag{14}
\]
For even \(n\), (11) reduces the right side to one block \([2]\) and
\((2^n-1)/3\) blocks \(I+P\), where \(P\) cyclically permutes three
basis vectors. The Smith form of \(I+P\) is
\(\operatorname{diag}(1,1,2)\): its determinant is 2 and a two-by-two
minor is a unit. This proves the even formula in Section 1.

For odd \(n\), the same decomposition gives one block
\[
 I-b=\begin{pmatrix}2&-1\\1&1\end{pmatrix},
\]
with Smith form \(\operatorname{diag}(1,3)\), and
\((2^n-2)/3\) blocks \(I-P\), each with Smith form
\(\operatorname{diag}(1,1,0)\). The latter matrix has rank two and a
unit two-by-two minor. Reordering the blocks yields exactly the odd
formula in Section 1. No rational decomposition or extension of scalars
is used anywhere in this tensor proof.

### A primitive integer kernel basis and an explicit torsion generator

For odd \(n\), every regular summand in (11) has an integral orbit basis
\(v_0,v_1,v_2\). The vectors
\[
 K(v_0+v_1+v_2)
 \tag{15}
\]
over these summands form a basis of the full integer kernel of \(B_n\).
This follows from (14), since the integral kernel of \(I-P\) is exactly
\(\mathbb Z(v_0+v_1+v_2)\), and \(I-b\) has no rational kernel.
The recursive basis changes above make this kernel construction explicit.

There is also a simple representative of the unique order-three torsion
summand. Write \(n=2h+1\) and retain \(w=e_{00}+e_{01}+e_{11}\). Define
\[
 \gamma_h=w^{\otimes h}\otimes(e_0+e_1),\qquad
 z_h=(e_{00}-e_{10}+e_{11})^{\otimes h}\otimes(e_0+e_1).
 \tag{16}
\]
Then
\[
 \boxed{B_{2h+1}z_h=3\gamma_h,}
 \tag{17}
\]
and the class of \(\gamma_h\) in \(\operatorname{coker}B_{2h+1}\) has
order exactly three.

Here is a proof of both assertions. Group the tensor factors into \(h\)
pairs and one last factor. Choosing the fixed summand \(\mathbb Zw\)
in every pair in (12) gives the direct integral summand
\(w^{\otimes h}\otimes L\) in (11); all other summands are regular
by (13). On this residual copy of \(L\), the class of \(e_0\) has order
three modulo \(I-b\), because
\[
 (I-b)(e_0-e_1)=3e_0
\]
and \(e_0\notin(I-b)L\). Under the cokernel isomorphism induced by
\(R^{-1}\) in (14), its representative for \(B_n\) is
\[
 R(w^{\otimes h}\otimes e_0)
 =w^{\otimes h}\otimes(e_0+e_1)=\gamma_h.
\]
Finally \(K w=e_{00}-e_{10}+e_{11}\) on each pair and
\(K(e_0-e_1)=e_0+e_1\) on the last factor. Applying (14) to
\(w^{\otimes h}\otimes(e_0-e_1)\) proves (17).


## 6. Consequences and the lattice distinction

The cokernel groups can be read directly from the displayed Smith forms. For example,

\[
\operatorname{coker}B_n\cong
\begin{cases}
(\mathbb Z/2\mathbb Z)^{(2^n+2)/3},&n\text{ even},\\[2pt]
\mathbb Z^{(2^n-2)/3}\oplus\mathbb Z/3\mathbb Z,&n\text{ odd}.
\end{cases}
\]

The exact ranks over every field follow as well. For odd \(n\), the rank is \((2^{n+1}+2)/3\) in characteristic zero and in every characteristic other than 3, and drops by exactly one in characteristic 3. For even \(n\), the rank is full outside characteristic 2, while in characteristic 2 it equals \((2^{n+1}-2)/3\).

A rational decomposition of the tensor representation into symmetric powers is insufficient for these integral conclusions. It need not split the standard tensor lattice into a direct sum of the standard monomial lattices. Already at \(n=3\), the rational decomposition \(\operatorname{Sym}^3\oplus2\operatorname{Sym}^1\) would incorrectly predict two Smith entries equal to 3 if one simply concatenated the integral forms; the true tensor matrix has exactly one. The explicit integral cyclic-module decomposition above avoids this issue.

Likewise, unimodular equivalence is not similarity. A Smith entry equal to 3 does not imply a corresponding eigenvalue equal to 3, and one Smith entry 3 is compatible with many eigenvalues 3. These results do not settle the eigenvalue multiplicity question in MathOverflow 369515.

## 7. Computational checks and source scope

The [exact checker](../sims/check_integral_smith.py) and [recorded output](../sims/check_integral_smith.json) compare direct integer Smith reductions with every polynomial formula for \(0\leq d\leq23\) and every Boolean formula for \(0\leq n\leq6\). They also check the integral tensor basis and the explicit torsion identities for odd \(n\leq7\). All checks pass with SymPy 1.14.0; they are bounded implementation checks and are not used in the all-degree proofs.

The original source matrices and outstanding spectral questions are documented in:

- [MathOverflow 414963: Determinants associated with Stern's diatomic sequence](https://mathoverflow.net/questions/414963/determinants-associated-with-sterns-diatomic-sequence), the explicit folded determinant problem.
- [Richard P. Stanley, Some Linear Recurrences Motivated by Stern's Diatomic Array](https://arxiv.org/abs/1901.04647), the polynomial operator and recurrence setting.
- [David E. Speyer, Proof of a Conjecture of Stanley About Stern's Array, Journal of Integer Sequences 25 (2022), Article 22.6.6](https://cs.uwaterloo.ca/journals/JIS/VOL25/Speyer/speyer5.pdf), the finite-order representation method and eigenvalue multiplicity bounds.
- [MathOverflow 369515: Factorisation of a polynomial from the Boolean algebra](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra), the Boolean zeta spectrum questions.

These references motivate the matrices and credit the existing representation-theoretic setting. The algebraic proofs in this note are self-contained. No separate primary source asking for these full integral Smith forms has yet been identified; absent such a source and a priority review, this note should remain a companion theorem rather than be counted as another solved original problem.
