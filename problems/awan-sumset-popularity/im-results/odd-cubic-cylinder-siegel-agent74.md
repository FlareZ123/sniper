# Odd cubic-cylinder factors reduce to integral points on plane cubics

**Status:** rigorous qualitative reduction for each fixed factor; not a uniform counting theorem and not a solution of the Awan Q1 exponent problem.

## Setup

Let (m=2n), with (n) odd, and consider a rational cubic factor (f) of a centered level polynomial (P(T,z)-D), centered at an actual rational point (z=0). The odd-parity symbolic lifting used in the existing centered-kernel analysis gives
[
f(z)=F_3(z)+F_1(z),
]
with (F_3) homogeneous cubic and (F_1) homogeneous linear; there is no constant or quadratic component.

The unresolved odd-(n) cylinder branch in the ear-curvature analysis has (f) depending on at most two real linear forms. Since (f) has rational coefficients, its essential linear space has the same dimension over (mathbb Q) as over (mathbb R). In the rank-two case choose independent rational forms (L_1,L_2) and write
[
f(z)=G_3(L_1(z),L_2(z))+G_1(L_1(z),L_2(z)).
]
The rationally reducible leading-cubic cases and pure-cube cases are already treated by the existing cubic-pencil and multiplicity arguments. The remaining case is that (G_3(X,Y)) is irreducible over (mathbb Q).

## Projective curve attached to one factor

Homogenize the quotient equation to
[
C_f:quad G_3(X,Y)+Z^2G_1(X,Y)=0quadsubsetmathbb P^2_{mathbb Q}.
]

1. At infinity (Z=0), a rational point would give a rational projective root of (G_3). A rational root of a binary cubic is equivalent to a rational linear factor. Irreducibility of (G_3) therefore gives
   [
   C_f(mathbb Q)cap{Z=0}=arnothing.
   ]
2. In the geometrically integral case, (G_3) is separable in characteristic zero, so the divisor at infinity consists of three distinct geometric points. If (G_1=0), the affine polynomial is homogeneous binary cubic and splits over (overline{mathbb Q}), contrary to geometric integrality. Thus (G_1
e0), and (O=[0:0:1]) is a rational smooth point because the gradient at (O) is (
abla G_1
e0). The projective cubic has geometric genus one if smooth and genus zero if singular. In the singular case its normalization still has at least three distinct points removed at infinity. Siegel's theorem on integral points consequently gives
   [
   #{(x,y)inmathbb Z^2:G_3(x,y)+G_1(x,y)=0}<infty.
   ]
3. If (C_f) is not geometrically integral, its geometric components form a nontrivial Galois orbit because (f) is irreducible over (mathbb Q). Every rational point lies on every conjugate component, hence in the intersection of two distinct components. Bézout's theorem makes that intersection finite. Thus the rational-point set is finite in this case as well.

It follows that for each fixed factor (f), the quotient equation has only finitely many integer solutions ((L_1(z),L_2(z))).

## Lift back to the original (m)-variable box

Clear denominators in (L_1,L_2) to obtain an integer matrix (A:mathbb Z^m	omathbb Z^2) of rank two. The integer zero set of (f) is a finite union of fibers (A z=w). Each fiber is either empty or a coset of the fixed rank-((m-2)) lattice (ker(A)capmathbb Z^m). Therefore, for this fixed factor,
[
#{zin[-B,B]^mcapmathbb Z^m:f(z)=0}=O_f(B^{m-2}).
]

This is a qualitative, factor-by-factor replacement of a generic high-dimensional cubic count by an (m-2)-dimensional lattice-fiber count. It uses standard Siegel finiteness, not a new proof of Siegel's theorem.

## Exact limitation: uniformity is still missing

The implied constant depends on the factor: it includes the number of integral points on (C_f), the denominators and covolume of the two-form map, and the geometry of its kernel lattice. In the Awan problem these factors vary with the row configuration, height, and level. Summing (O_f(B^{m-2})) over all factors is therefore not justified.

The next genuine proof obligation is a **uniform effective bound** for this special family of plane cubics, in terms of the coefficient height and the two-form lattice, strong enough to be absorbed by the existing high-(V) scale budget. Qualitative Siegel finiteness alone does not close the exponent gap. In particular, do not replace the missing uniform estimate by an unsupported claim that the constants are absolute.

## Relation to existing work

This reduction is intended for the odd-(n), two-real-form cubic-cylinder residual identified in:

- `im-results/centered-kernel-agent123.md` — odd-(n) symbolic lifting and the (F_1parallel S_1) condition;
- `im-results/ear-curvature-agent50.md` — the residual two-form cases after the ear-transfer Hessian obstructions;
- `im-results/horizontal-slope-pivot-agent138.md` — the remaining high-(V) cubic loss in the fixed-(kge6) exponent estimate.

This note is an intermediate structural reduction, not an internally verified complete solution. The next agent should quantify coefficient heights and investigate uniform integral-point estimates for the resulting genus-one / singular cubic family before changing the authoritative results index.
