# The two-derived-direction closure: binary pencil and root-graph classification (Agent 10)

**Scope.** Further structural reduction of the index-81 strict +9/+10 frontier, not a complete exclusion of the two-derived-direction branch. Suppose \(P=P_s\) is an exponent-three extraspecial subgroup of \(H\), with \(Z=P'\) central in \(H\), \(A=\langle P^H\rangle\), \(K=\operatorname{core}_H(P)\), \(A/K\) abelian, \([A:P]=9\), \([H:A]\le9\), and \(\dim(A'Z/Z)=2\). The previous [dimension bound and height reduction](abelian-closure81-cyclic-height-agent10.md) applies. In particular \(P\triangleleft A\), \(A\) has class at most three, and \(A/Z\) has exponent three.

## 1. Faithfulness of the two-dimensional shear pencil

Put \(W=P/Z\), \(D=A'Z/Z\), and \(Q=A/P\). Write \(J_q=S_q-I\) for the action on \(W\) of \(q\in Q\). The previous reduction gives \(J_qJ_{q'}=0\), \(D=\sum_q\operatorname{im}J_q\), and \(D\) isotropic. Pure symplectic lifts of \(Q\) are obtained by correcting the inner characters on \(P\); their commutators lie in \(Z\), as do their cubes. The map \(q\mapsto J_q\) is linear, with image in the space of symmetric maps \(D^*\to D\), since symplecticity and \(J^2=0\) give the shear condition. Denote the rank of this map by \(h\).

Claim: \(h=2\). Suppose instead \(h=1\). Every nonzero \(J_q\) then has rank two and image \(D\). Some conjugate \(P_i\) of \(P\) has an element whose quotient image acts nontrivially, because the conjugates generate \(A\). Since the action fixes \((P\cap P_i)/Z\), that intersection has codimension at least two in \(P/Z\). It follows that \(P_i\) surjects onto \(Q\), and \((P\cap P_i)/Z=D^\perp\). The radical of the latter is precisely \(D\). Choose two quotient generators in \(P_i\), represented by \(x,b\), where \(bP\) spans the kernel of the shear action. In pure-lift coordinates the commutator modulo \(Z\) of \(x,b\) is, up to sign, \(J_{xP}v_b\), where \(v_b\in W\) is the inner part of \(b\). This is zero because \(P_i/Z\) is abelian. Hence \(v_b\in D^\perp\). The pure part of \(b\) centralizes \(P\), so \(b\) pairs trivially with \(D\) in the symplectic form on \(P_i/Z\). But the pairing of the two-dimensional radical \(D\) with the two quotient directions of \(P_i/(P\cap P_i)\) must be perfect, by nondegeneracy of \(P_i/Z\). The nonzero kernel direction \(b\) contradicts this. Thus \(h=2\).

Let \(T\) be the inverse image of \(Z(A/Z)\) in \(A\). Faithfulness and the pure-lift commutator formula imply
\[
 T/Z=D^\perp\subseteq W,\qquad
 T\cong P_{s-2}\times C_3^2,\qquad
 [A,T]\le Z.
\]
Indeed an element central modulo \(Z\) must first have zero actor coordinate by commuting with \(P\), and then its \(W\)-coordinate lies in the common kernel of the \(J_q\), namely \(D^\perp\). In particular all of \(T\) has exponent three, is characteristic in \(A\), and lies in every conjugate of \(P\). The quotient \(V=A/T\) is four-dimensional, in coordinates \((u,q)\in D^*\oplus Q\), with bracket modulo \(Z\)
\[
 \mathcal B((u,q),(u',q'))=J_qu'-J_{q'}u\in D
\]
after fixing consistent signs for the shear convention. Any totally isotropic subspace for this vector-valued bracket has dimension at most two: if its projection on \(Q\) has rank zero this is immediate; if rank one, the kernel in \(D^*\) has dimension at most one since its vectors must be killed by a nonzero shear; if rank two, the common shear kernel is zero since the symmetric images span \(D\). Thus every commuting-root tuple projected into \(H/T\) has at most two independent internal directions.

## 2. Three pencil types and the action on the derived space

For \(\phi\in D^*\), the scalar alternating form \(\phi\mathcal B\) on \(V\) has Pfaffian, up to a fixed nonzero constant,
\[
 f(\phi)=\det\big(q\mapsto J_q\phi\big).
\]
Using coordinates \(J_1=\left(\begin{smallmatrix}a&b\\b&c\end{smallmatrix}\right)\), \(J_2=\left(\begin{smallmatrix}d&e\\e&f_0\end{smallmatrix}\right)\), its polynomial is
\((ae-bd)x^2+(af_0-cd)xy+(bf_0-ce)y^2\).
It is not the zero polynomial: the coefficients are, up to signs, the three maximal minors of the independent triples \((a,b,c),(d,e,f_0)\).

The pencil is a plane in the three-dimensional space of symmetric matrices. Under change of basis of \(D\) by congruence, its annihilator (using the nondegenerate trace pairing on symmetric matrices in characteristic three) is a nonzero binary quadratic form up to scalar. Rank-one, split rank-two, and nonsplit rank-two forms give exactly the following representatives, after choosing a basis of \(Q\):
\[
\begin{array}{c|c|c}
\text{type}&J_{(a,b)}&f(x,y)\text{ up to scalar}\\
\hline
\text{split}&\operatorname{diag}(a,b)&xy\\
\text{double}&\begin{pmatrix}a&b\\b&0\end{pmatrix}&x^2\\
\text{anisotropic}&\begin{pmatrix}a&b\\b&-a\end{pmatrix}&x^2+y^2 .
\end{array}
\]
For completeness, a rank-one annihilator can be put in coordinate-square form, a split nondegenerate annihilator in the hyperbolic form, and a nonsplit one in the diagonal equal-coefficient form over \(\mathbb F_3\); these respectively impose one diagonal entry zero, the off-diagonal entry zero, or the trace zero. This yields the displayed representatives.

The Pfaffian is intrinsic to the bracket on \(A/T\); under conjugation by \(H\) it transforms by the determinant of the induced action on \(A/T\), which is one because \(H\) is a 3-group and \(\mathbb F_3^\times\) has order two. Thus \(H\) preserves the actual polynomial \(f\) on \(D^*\), not just its projective zero set. If its action on \(D\) is nontrivial, that action has order three and is conjugate to a shear. An invariant binary quadratic under \((x,y)\mapsto(x+y,y)\) has its \(x^2\) and \(xy\) coefficients zero, by coefficient comparison. Therefore nontrivial action on \(D\) is possible **only for the double-root type**.

## 3. Conjugate extraspecials are root graphs

Each conjugate \(P_i\) contains \(T\), and \(P_i/T\) projects isomorphically to \(D^*\) in \(V\). In fact \(D\) is the radical of \(T/Z\) in \(P_i/Z\), so its pairing with the two quotient directions is perfect; this pairing is exactly evaluation against the \(u\)-coordinate. Hence \(P_i/T\) is the graph \(q=M u\) of a linear map \(M:D^*\to Q\).

The isotropy condition is
\[
 J_{M e_1}e_2=J_{M e_2}e_1.
\]
In the three respective normal forms it gives the matrices
\[
 M=\operatorname{diag}(r,t),\quad
 \begin{pmatrix}r&t\\t&0\end{pmatrix},\quad
 \begin{pmatrix}r&t\\t&-r\end{pmatrix}.
\]
There is also a cube condition. Choose pure lifts of \(Q\) acting by the symplectic shears. Their cubes give a linear functional \(\alpha:Q\to\mathbb F_3\), because the commutators of pure lifts lie in \(Z\). Using the usual extraspecial coordinates with product central term half the symplectic form, multiplication of the three conjugate \(P\)-parts of an element with quotient \(q\) shows that its cube has central coordinate
\[
 \alpha(q)+u^\top J_q u .
\]
Here the sign convention for the shear and symplectic coordinates is chosen consistently with this identity (a simultaneous change of sign of the central coordinate merely changes the choice of \(\alpha\)). Explicitly \(S=I+J\), \(J^2=0\); the three vector parts are \(v,v+Jv,v+2Jv\), sum zero, and their accumulated central pairing is \(\tfrac12(1+2+1)\beta(v,Jv)=-\beta(v,Jv)\). With the \(u\)-coordinate defined by \(\beta(v,d)=-u(d)\) this is \(u^\top J_q u\). Multiplying by \(T\) does not change the cube, since its elements have order dividing three and its commutators with \(A\) lie in \(Z\).

Writing \(\alpha(a,b)=A_1 a+A_2 b\), the graph consists of roots exactly when
\[
 \alpha(Mu)+u^\top J_{Mu}u=0\quad\text{for all }u.
\]
The three graph families above reduce this condition to:
- Split: \((A_1+1)r=(A_2+1)t=0\).
- Double: \((A_1+1)r+A_2t=0,\quad A_1t=0\).
- Anisotropic: \((A_1+1)r+A_2t=0,\quad (A_1-1)t-A_2r=0\).

These are linear conditions: mixed cubic terms cancel in characteristic three, and \(x^3=x\) in \(\mathbb F_3\). Conversely an isotropic root graph lifts to an exponent-three subgroup of class two with derived line \(Z\), and the pairing with \(D\), together with the nondegenerate part of \(T/Z\), makes it extraspecial. Thus the set of possible extraspecial graphs is a linear space of maps of dimension at most two. The [Lean finite certificate](../sims/AbelianClosure81Pencil10.lean) checks the isotropy and root condition directly over every \(2\times2\) matrix and every \(\alpha\) in each representative, as well as the invariant quadratic calculation.

Because the conjugate graphs generate \(A/T\) together with the zero graph, their images span \(Q\). In split type this forces \(A_1=A_2=-1\); all nine graph maps are then allowed. In double type the root graph space has dimension at most one. A singular nonzero map is confined to the single-coordinate family \(t=0\), whose images cannot span \(Q\); thus the root space is a line of invertible nonzero matrices. In anisotropic type the root graph space also has dimension at most one, since the two displayed equations cannot both be identically zero; every nonzero isotropic graph matrix is invertible, since \(r^2+t^2\ne0\) for \((r,t)\ne(0,0)\). The generating requirement again makes the root space a line.

It follows that in both nonsplit types the nonnormal \(P\) has exactly three conjugates: its orbit is nontrivial, has 3-power size, and lies in a three-element set. In particular \(N_H(P)\) is a normal subgroup of index three containing \(A\). Also there is a conjugate \(P_i\) with \(P\cap P_i=T\). In the split type, conjugation fixes \(D\) pointwise modulo \(Z\), so its induced action on \(V\) fixes \(u\). Write its other coordinate as \(Lq+Bu\). Preservation of the bracket gives \(J_{Lq}=J_q\), so \(L=I\) by faithfulness. Conjugation therefore acts by translations of graph maps, and its orbit of zero is a linear subspace of the diagonal maps. The images must span \(Q\), so this subspace contains an invertible diagonal map. In particular \(P\cap P_i=T\) also here. The normalizer may have index three or nine; index nine is possible only in the split type.

## 4. A vanishing rank-one correction and the remaining task

In the split and anisotropic types, an external element \(g\) with invertible graph translation \(B_g\) has all of \(C_A(g)\) projecting to \(u=0\) in \(A/T\). Thus \(C_A(g)\) commutes with the elementary subgroup \(A'Z\) (dimension three including \(Z\)), since pairing against its two-dimensional quotient \(D\) is exactly the \(u\)-coordinate. Conjugation by \(g\) acts on \(A'Z\) by central characters, because its action on \(D\) is trivial. Its fixed space there has dimension at least two, and lies in \(Z(C_A(g))\). Consequently
\[
 a(C_A(g))=0.
\]
This eliminates every rank-one projection correction over \(A\) for an external line with invertible translation. If the translation is zero, the preimage of that line normalizes \(P\), so the earlier normal-extraspecial bound applies. In anisotropic type this treats all external lines; in split type only single-coordinate moving lines remain. The full rank-two correction and the double-root type with nontrivial derived action are not yet bounded. The faithful pencil, normalizer index, and root graph restrictions above are intended to replace the unresolved general two-direction closure by these explicit small cases. No new unrestricted offset or original-Wang solution count is claimed.
