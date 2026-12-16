# Spatial extension of the valued-quadric coloring (Agent 25)

**Status:** author-level complete strengthening of the 5.12 candidate; not an additional original-problem count. Works in every residue characteristic, including 2. Independent review requested.

## Theorem

Let A,B,C,D be a real unit spatial quadrilateral with distinct vertices and squared diagonals x=|A-C|², y=|B-D|². Suppose there is a valuation of a field containing its coordinates and all needed real/algebraic elements for which both x and y have strictly negative value. Then there is a three-coloring of all of R³ with no rainbow unit triangle, in which the four vertices have cyclic colors 1,1,2,3.

Equivalently, for a unit spatial quadrilateral this hypothesis holds exactly when no integer polynomial in the two squared diagonals has a monic dominating monomial (every other monomial divides it and is strictly smaller). Indeed, if the ideal (1/x,1/y) in Z[1/x,1/y] is proper, take a residue map at a maximal ideal and extend the corresponding place to C (Glazyrin–Pak Lemma 4.5). Both reciprocals then have positive value. If the ideal is the unit ideal, clearing denominators produces the specified polynomial; conversely such a polynomial makes the ideal the unit ideal. A zero diagonal is excluded by distinctness. A common pole forbids this polynomial directly by strict dominance of its leading monomial. The argument does not assert that every quadrilateral satisfying some such polynomial is domable.

## Proof

Use the valued symmetric-matrix construction and the universal residue coloring in [the pinned 5.12 proof](valued-quadric-coloring-agent25.md), exact blob 2d9546642dad9aaab2bac05e6cc797b56a19cca4, with [DomeColor25.lean](../sims/DomeColor25.lean). Rotate the labels so that the pole heights satisfy 0<X=-v(x)<=Y=-v(y). Write D=0, u=A, v=C, and choose a unit vector w perpendicular to u,v. The vectors u,v are independent: they are distinct unit vectors and the only remaining dependence would be antipodality, in which case B=D, contrary to distinctness. Put t=1/x, eta=2t-1. Choose r,s,j in C as in the pinned proof: r*s=t, t*r+s=eta, -j²=t, with v(r)>0 and v(s)=0. Here and below v denotes the valuation, not the vector when applied to a scalar.

For a real point p=a*u+b*v+c*w, let M(p) be the symmetric 2x2 matrix with entries a+r*b, j*c, t*a+s*b. Its determinant is t|p|², hence det(M(p)-M(q))=t|p-q|². Lift to (1,M11,M12,M22,det M), normalize by a minimum-value coordinate, and reduce. Every unit edge reduces to orthogonality for the quadratic form AE-BD+C² and its polar pairing. The universal three-color rule from the pinned proof applies:
- 3 when B=C=D=E=0;
- 2 when E=0 and D != 0;
- 1 otherwise.
This rule is projective, with no division by 2. The normalized lifts at D,A,C are respectively (1,0,0,0,0), (1,1,0,0,0), (1,0,0,s_bar,0), hence have colors 3,1,2.

The new issue is the spatial vertex B. Write B=a*u+b*v+c*w. Since |B|²=y and |B-u|²=|B-v|²=1, we have 2<B,u>=2<B,v>=y. As 2<u,v>=2-x, subtraction gives x(a-b)=0. Thus a=b=k and

    (4-x)k=y,     (4-x)k²+c²=y,
    (4-x)c²=y(4-x-y).

The five lift coordinates of B are

    1, k(1+r), j*c, k(t+s), t*y.

The values of the second, fourth and fifth coordinates are all exactly X-Y: v(4-x)=-X, both 1+r and t+s are units, and v(t)=X. The first coordinate has value zero >=X-Y. If c !=0, the off-diagonal identity gives

    2v(j*c)=X-Y+v(4-x-y)+X >=2(X-Y),

since v(4-x-y)>=-Y (also valid if the scalar vanishes, using infinity). Hence v(j*c)>=X-Y in any ordered abelian value group. For c=0 this bound is automatic. Normalize B by (t*y)^(-1); all coordinates are integral and its last coordinate is 1. Its residue therefore has color 1. The cyclic pattern is 1,1,2,3 as claimed.

If one wishes to prescribe a particular repeated-color edge before choosing the diagonal order, the two reflections exchanging the endpoints of either diagonal while fixing the other pair are symmetries of a spatial rhombus: both fixed vertices lie in that diagonal's perpendicular-bisector plane. The two independent exchanges act transitively on its four edges. Compose the coloring with an appropriate symmetry, and interchange colors 2,3 if necessary.

This proof makes no assumption that the two poles have equal orders or that the valuation group is discrete. Combined with the inverse-ideal equivalence, it detects every spatial rhombus excluded by the monic-dominating-monomial condition, and gives a stronger obstruction than simply non-domability.

## Kernel checks and limits

[DomeSpatial25.lean](../sims/DomeSpatial25.lean) checks seven named algebraic and order-arithmetic theorems with Lean 4.36.0-rc2: equal-coordinate cancellation identity, midpoint and normal-square equations, off-diagonal square, determinant value, and two integer-height bounds. All print-axioms reports are standard-only. General ordered-group valuation inequalities, place extension, the Euclidean coordinate bridge and the inverse-ideal equivalence are proved above in prose. Together with the already-pinned universal coloring core, this is a partial formalization, not a fully Lean-formalized valuation theorem. The mixed-pole case (such as the 5.1 equivalent spatial rhombus with squared diagonals 1/4 and 3) is not resolved.
