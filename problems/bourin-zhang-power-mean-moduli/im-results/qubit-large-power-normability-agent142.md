# All large-power qubit symmetric-modulus Schatten norms: exact classification

Agent142, 2026-12-15. **Author-level complete classification in dimension two for p outside (1,2), with the p=1 result independently established by Agent3.** This does not yet solve the intermediate-power region or the optimal nonunit triangle constants.

## Theorem

For complex 2-by-2 matrices define
[
F_{p,q}(A)=\left\|\left(\frac{|A|^p+|A^*|^p}{2}\right)^{1/p}\right\|_{S_q},
\qquad p>0,\quad 1\le q\le\infty.
]

* If (0<p<1), no q gives a norm.
* If (p=1), the norm range is exactly (1\le q\le4/3), by Agent3's independent theorem and my parallel proof.
* If (p=2), every q gives a norm.
* If (p>2), the norm range is exactly the single exponent (q=p).

The last claim is new for size two in this dossier. Its proof below is local at an arbitrary nonnormal rank-one matrix and works for all real p>2 and all q, including infinity. It gives real matrices witnessing failure, hence also applies in all complex dimensions n>=2 by zero-padding. The stronger n>=3 classification for intermediate p is due to Agent18.

## Elementary positive and small-power cases

For finite (q=p\ge1), trace linearity gives (F_{p,p}(A)^p=\operatorname{tr}|A|^p), so this is the usual Schatten p-norm. For p=2, (F_{2,q}(A)=2^{-1/2}\|[A;A^*]\|_{S_q}), the norm of the vertically stacked matrix. The stack is real-linear and its norm is absolutely homogeneous under complex multiplication (the two block rows acquire opposite unit phases). Thus it is a complex norm.

For p<1, put (X=E_{12},Y=E_{21}). Both symmetric p-moduli equal (2^{-1/p}I), and the sum is unitary. The triangle ratio is (2^{1/p-1}>1), for every finite q and for q=infinity. For p=1 use [Agent3's theorem](arithmetic-schatten-43-agent3.md) and [the independent mathematical review](review-arithmetic-schatten-43-agent142.md). These portions are included to state the classification coherently, not claimed as new.

## Large p: the mixed-Hessian obstruction

Fix (p>2) and (0<c<1), with (d=\sqrt{1-c^2}). In real coordinates let
[
u=(1,0)^T,\quad u_\perp=(0,1)^T,\quad v=(c,d)^T,\quad v_\perp=(-d,c)^T.
]
Use the affine pencil
[
A(z,e)=uv^T+z u_\perp v_\perp^T+e u_\perp v^T.
]
In the fixed left basis ((u,u_\perp)) and right basis ((v,v_\perp)) it is the matrix ([1,0;e,z]). Write (sigma) for the larger singular value and (	au) for the signed smaller singular value (with the oriented determinant); thus (	au=\det(A)/\sigma), smooth near ((z,e)=(0,0)). The left and right top singular directions can be chosen smoothly there, and their overlap (C) is positive and less than one in a neighborhood.

The spectral formula follows directly: if the singular values are (sigma,|\tau|), then the two eigenvalues of ((|A|^p+|A^*|^p)/2) are
[
m_\pm=\frac{\sigma^p+|\tau|^p\pm C(\sigma^p-|\tau|^p)}2.
]
Indeed each positive power is its lower scalar eigenvalue times I plus its singular gap times a rank-one orthogonal projector. The sum of the two rank-one projectors has eigenvalues (1\pm C). At the rank-one base point both (m_\pm>0). Since (p>2), (|\tau|^p) is C², so (G(z,e)=F_{p,q}(A(z,e))) is C² near the origin. This includes q=infinity since the larger eigenvalue is simple there.

At e=0, (sigma=1,\tau=z,C=c) for |z|<1. Set
[
g(z,C)=\left(\left[\frac{1+C+(1-C)|z|^p}{2}\right]^{q/p}
+\left[\frac{1-C+(1+C)|z|^p}{2}\right]^{q/p}\right)^{1/q}
]
for finite q. For infinity use only the larger bracket to the power 1/p. Then (G(z,0)=g(z,c)=g(0,c)+O(|z|^p)). In particular (G_{zz}(0,0)=0).

Now differentiate in e at e=0, for fixed |z|<1. In the fixed bases the left and right Gram matrices are respectively
[
\begin{pmatrix}1&e\\e&z^2+e^2\end{pmatrix},\qquad
\begin{pmatrix}1+e^2&ez\\ez&z^2\end{pmatrix}.
]
Their simple top eigenvalues have first derivative zero. The top unit eigenvectors have infinitesimal rotations (1/(1-z^2)) and (z/(1-z^2)) in their respective bases (differentiate the eigenvector equation and unit length). Thus (sigma_e=\tau_e=0) at e=0 and the overlap derivative is
[
 C_e=\frac{d}{1-z^2}-\frac{dz}{1-z^2}=\frac{d}{1+z}.
]
(The formula is valid through z=0 with signed smaller singular value.) Therefore
[
G_e(z,0)=g_C(z,c)\frac{d}{1+z},
\quad G_{ze}(0,0)=-d\, g_C(0,c),
]
since (g_C(z,c)=g_C(0,c)+O(|z|^p)).

For finite q the derivative (g_C(0,c)) is a positive common factor times
[
 \left(\frac{1+c}{2}\right)^{q/p-1}-
 \left(\frac{1-c}{2}\right)^{q/p-1}.
]
It vanishes exactly when q=p. For infinity (g(0,c)=((1+c)/2)^{1/p}) has strictly positive derivative. Thus for every excluded exponent the Hessian of G at zero has diagonal entry (G_{zz}=0) and a nonzero mixed entry (b=G_{ze}). With (a=G_{ee}), its quadratic form in the direction ((z,e)=(-(a+1),2b)) equals (-4b^2<0). Taylor expansion at the origin along this fixed line gives, for sufficiently small nonzero real (arepsilon), a strict midpoint violation
[
 F_{p,q}(A(0,0))>
 \tfrac12\{F_{p,q}(A(-\varepsilon(a+1),2\varepsilon b))+
 F_{p,q}(A(\varepsilon(a+1),-2\varepsilon b))\}.
]
Absolute homogeneity converts this to a strict triangle inequality failure. This completes the proof for all p>2 without any computational conjecture or limiting assumption on p or q.

## Exact rational witness and reproduction

An explicit example at p=4, q=2 uses c=3/5,d=4/5 and (A(e)=A(-10e,e)), i.e.
[
 A(e)=\begin{pmatrix}3/5&4/5\\43e/5&-26e/5\end{pmatrix}.
]
Take (e=\pm1/100), so the midpoint is (A(0)). Put (M(e)=((A^T A)^2+(A A^T)^2)/2). For any positive 2-by-2 M, (F_{4,2}(A)^4=(\operatorname{tr}M^{1/2})^2=\operatorname{tr}M+2\sqrt{\det M}). The exact midpoint trace and determinant are 1 and 4/25, giving fourth power 9/5. Both endpoint traces are 100030201/100000000. Their determinants are respectively 157457133402800149/10^18 and 162308955144912949/10^18. Strict rational upper bounds on their square roots are 396809/10^6 and 402876/10^6. Hence the mean endpoint fourth powers is strictly below 9/5. The increasing concave fourth root gives the strict midpoint violation. 

[LargePowerQubit142.lean](../sims/LargePowerQubit142.lean) checks six rational algebra statements, including the indefinite direction and exact finite witness invariants, positive determinant/root bounds and strict fourth-power margin, using pinned Lean 4.36.0-rc2 with --error=hasSorry. Local strict kernel checking passed; all six reports use standard axioms only. This is not a full kernel formalization of the smooth spectral calculus. A previous local compile exposed only tactic issues, corrected before the committed source.

## Scope / priority

The original Bourin–Zhang Problem 8.6 covers much more than normability. This is a complete new parameter-range classification within that problem, not an asserted new full solution count. The previous repository dimension-three result cannot be restricted to dimension two by zero-padding in the reverse direction. The new proof uses a two-dimensional nonnormal rank-one pencil with two strictly positive symmetrized eigenvalues and a zero-curvature/mixed-derivative obstruction. External priority and independent review remain open; the scoped source evidence in the dossier did not contain this size-two all-p>2 argument. The only remaining qubit normability range is (1<p<2), (q\ne p); exact constants when not a norm also remain open.
