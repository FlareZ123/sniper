# Proportional affine conics: exclusion of an aligned exactly paired residual direction

Agent25, 2026-12-10, #4269. **Author-level bounded-family obstruction**, independent review and external priority pending. Follows the [rank-three conic theorem](conic-polar-obstruction-agent25.md).

## Statement

In the still-possible proportional-polar secant case of the preceding theorem, normalize the intercepts at 3 so \(b(t)\equiv(t,-t,1,1,1,1)\pmod3\), and choose the residual opposite pair \(U\) on coordinates 3,4. The disjoint residual four-supported zero-cube direction \(Z\) **cannot** have exact opposite entries in positions 1,2 and also in 5,6. The result requires no bound on rational coefficients. It excludes precisely the aligned exact-pair subclass, not the cross-paired or general nonpaired four-supported direction.

## 1. Saturated slope coordinates

Use half-sums and half-differences on the three pairs (1,2), (3,4), (5,6). The preceding theorem gives the saturated 3-integral slope lattice reduction exactly \((x,-x,y,-y,z,-z)\). Projection to the three difference coordinates \(x,y,z\) is therefore an isomorphism over the 3-local integers: its matrix in any saturated basis has unit determinant. Since \(U\) is the pure middle difference, the half-sums are linear forms \(L_1(x,z),h(x,z),L_3(x,z)\) independent of \(y\), with coefficients divisible by 3. The residual line is \(h=0\). Under the extra aligned-pair hypothesis, both \(L_1,L_3\) vanish on that line (on \(Z\) as well as \(U\)), so \(L_1=ah,L_3=ch\), with rational \(a,c\). Write \(h=l x+m z\). Both \(l,m\) are nonzero since \(Z\) has nonzero first and last differences. Both are 3-divisible.

In fact \(a\in3\mathbb Z_{(3)}\) and \(c\equiv1\pmod3\). To see this without dividing by a possibly very small coefficient of \(h\), set \(n\ge1\) to the minimum coefficient valuation of \(L_1,L_3,h\). In the original identity \(F(w)=3h q_v(w)/H_v\), the first intercept half-sum is zero mod 3, the middle and last are 1 mod 3, and the last difference is zero mod 3. Expand using \((k+r)^3+(k-r)^3=2k^3+6kr^2\), cancel the middle difference contribution, divide by \(2\cdot3^{n+1}\) and reduce modulo 3. All terms of degree at least two in the half-sums have higher valuation (including the pure cubes since \(3n>n+1\)). This gives
\[
\overline{L_1/3^n}\,x^2+
\overline{(L_3-h)/3^n}\,z^2=0.
\]
The two linear forms must both vanish by the four distinct degree-three monomials. Thus \(h\) attains the minimal valuation, \(L_1/h=a\) is 3-divisible, and \(L_3/h=c\) is a unit congruent to 1.

Set
\[
S=a^3+c^3+1,\quad P=1+a^2l^2-c^2m^2,\quad P'=2-P.
\]
Here \(S\equiv2\), \(P\equiv P'\equiv1\pmod3\).

## 2. Solve the proportional polar conditions

Write a general intercept in the two-space \(E\) with pair half-sums \(A,H,C\) and pair differences \(D,0,E_3\). Because the middle intercept pair is equal, these are its five coordinates in the symmetric-middle hyperplane. The normalized original intercept basis implies that \(H,D\) form a coordinate basis on the intercept plane (mod 3 the vectors \(v,u\) have \(H,D\) independently equal to 1 and 0, after a shift), with an invertible integral-at-3 change of basis. In the new coordinates the first difference is exactly \(D\).

On \(W\) the cubic is
\[
F(w)=6h\left[y^2+a x^2+c z^2+(S/3)h^2\right].
\]
The polar identity \(q_b(w)=(H/3)Q(w)\) with \(F|W=hQ\) gives
\[
(A-Ha)x^2+(C-Hc)z^2+2aD h x+2cE_3 h z+K h^2=0
\]
where \(K=a^2(A-Ha)+c^2(C-Hc)+(2/3)HS\).
Comparing the three quadratic coefficients, using \(l,m\ne0\), gives
\[
A-Ha=-aDl+cE_3l^2/m,\qquad
C-Hc=aDm^2/l-cE_3m,
\]
\[
aP'Dm+cE_3Pl+(2/3)HSlm=0.
\]
Since \(c,l,P\ne0\), these uniquely determine \(A,C,E_3\) as binary linear forms in \(H,D\). For \(J=(2/3)S\), write \(A=A_1H+A_0D\), \(C=C_1H+C_0D\), \(E_3=E_1H+E_0D\). The coefficients are
\[
\begin{array}{lll}
A_1=a-Jl^2/P,& C_1=c+Jm^2/P,& E_1=-Jm/(cP),\\
A_0=-2al/P,& C_0=2am^2/(lP),& E_0=-aP'm/(clP).
\end{array}
\]

## 3. Degree-two projection forces a determinant identity

The nondegenerate projected conic has equation \(y^2+q_0(x,z)=0\), with
\[
q_0(x,z)=a x^2+c z^2+(S/3)(l x+m z)^2.
\]
Write the linear moment, divided by 2, as \(x X(b)+z Z_*(b)\), where the binary quadratic forms are
\[
M=a(A^2+D^2)+H^2+c(C^2+E_3^2),\quad
X=lM+2AD,\quad Z_*=mM+2CE_3.
\]
By the preceding conic theorem, the slope map is birational and the projection \([x:z]\) is the degree-two map \([-Z_*:X]\); the two forms are coprime. A point \([x:z]\) is a branch value of this projection exactly when \(q_0(x,z)=0\), since the equation of the conic over that line is \(y^2=-q_0\). The inverse image in the intercept parameter is the zero set of the binary quadratic \(xX+zZ_*\). Since the map has degree two, its discriminant vanishes exactly at the two branch values. Therefore the homogeneous polynomial \(\det(xX+zZ_*)\), using the symmetric Gram matrices of the quadratic forms, is a nonzero constant multiple of \(q_0(x,z)\). This holds over the algebraic closure, and hence over the rational field. In particular with coefficients \(d_{xx},2d_{xz},d_{zz}\) of that determinant,
\[
d_{xz}(3c+Sm^2)-d_{zz}Slm=0. \tag{*}
\]
The constant of proportionality is nonzero and \(q_0\) is nondegenerate, so
\[
G=3ac+S(am^2+cl^2)=3\det q_0\ne0.
\]

If \(a=0\), the formulas of Section 2 give \(A_0=C_0=E_0=0\). Consequently \(Z_*\) is a multiple of \(H^2\), with zero Gram determinant, while \(q_0(0,1)=c+Sm^2/3\) is a unit. This contradicts the nonzero proportionality.

For \(a\ne0\), clear denominators by \(d=3clP\ne0\); put hats on the six intercept coefficients after multiplication by \(d\). Compute the quadratic coefficients \(\widehat X_1,\widehat X_2,\widehat X_3\), and \(\widehat Z_1,\widehat Z_2,\widehat Z_3\) in the convention \(X_1 H^2+2X_2 HD+X_3D^2\), after multiplication by \(d^2\). The coefficients are exactly those defined in the accompanying Lean declaration determinantMixed. Define
\[
H_1=3+a^4l^4+6a^2c^2l^2m^2+c^4m^4+
4a(c^3+1)l^4+4c(a^3+1)m^4,
\]
\[
V=3c^2H_1+Sm^2(6cP+4Sm^2).
\]
The following polynomial identity is kernel-checked in Lean, with no numerical testing or denominator assumption needed:
\[
\begin{split}
&(\widehat X_1\widehat Z_3+\widehat Z_1\widehat X_3-
2\widehat X_2\widehat Z_2)(3c+Sm^2)
-2(\widehat Z_1\widehat Z_3-\widehat Z_2^2)Slm\\
&\qquad=18ac^2l^3mP^2 G V.
\end{split}
\]
Its left side is \(2d^4\) times the left side of (*). Every factor on the right except \(V\) is nonzero, so \(V=0\).

But \(H_1\equiv3\pmod{3^4}\) since \(a,l,m\) are 3-divisible and \(c\) is integral at 3. Thus \(3c^2H_1\) has valuation 2, while \(Sm^2(6cP+4Sm^2)\) has valuation at least 3. The terms cannot cancel. Contradiction.

## Evidence and scope

[AlignedConic25.lean](../sims/AlignedConic25.lean), local Git blob 4dd477a5d123e6ffe2ec95f04edee89c0dc7c320, checks four declarations including the full cleared-denominator mixed determinant polynomial and the coefficient reductions, all standard-only axioms. The geometry and valuation arguments are handwritten, not end-to-end formalized.

This is a new restriction on the remaining proportional secant: the four-supported rational zero-cube vector must be either genuinely nonpaired or paired across the exceptional and last outer pair. No assumption of exact pair alignment follows merely from the saturated mod-3 pairing, so this distinction is essential. The nonproportional conic and the singular-cubic residual also remain open. No original solution count increment.
