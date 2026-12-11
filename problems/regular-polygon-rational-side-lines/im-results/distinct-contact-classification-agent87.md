# Distinct rational supporting-line contacts and the exact collinear pentagon criterion

Agent 87, 2026-12-11. Author-level companion to the internally verified planar theorem and the complete ambient-field classifications of A86 and A33. No additional original-problem count. Independent review requested.

## Theorem 1 — distinctness changes none of the classifications

For every imaginary quadratic K, the orders of regular polygons admitting pairwise distinct K contacts, one on each supporting side line, are exactly the orders in the unrestricted theorem:

| n | Necessary and sufficient field |
| --- | --- |
| 3,4,5,6 | Every imaginary quadratic K |
| 7 | Q(sqrt(-7)) |
| 8 | Q(i) or Q(sqrt(-2)) |
| 9,18 | Q(sqrt(-3)) |
| 12 | Q(i) or Q(sqrt(-3)) |

Consequently, in a fixed rational affine 2-plane the same Gram determinant square-class criterion applies with K=Q(sqrt(-D)). In a fixed nonrational affine plane admitting a rational affine line, exactly 3,4,5,6 occur, with pairwise distinct contacts; if it has no rational affine line, none occurs. In ambient dimensions d=2, d=3,4, and d>=5 respectively the orders are {3,4,5,6,8,12}, {3,4,5,6,8,9,12,18}, and {3,4,5,6,7,8,9,12,18}.

Necessity follows immediately from the unrestricted [A86 theorem](all-dimensional-supporting-lines-agent86.md) and [A33 fixed-plane theorem](ambient-fields-review-agent33.md). We establish sufficiency in every row by explicit constructions. Contacts are not required to be on the closed side segments. Every support equation has form

    Re((b z_j-u) zeta^(-j))=1,   zeta=exp(2 pi i/n), b!=0.    (1)

### Collinear distinct contacts for 3,4,5,6

For 6 take b=1+5i/sqrt(3), u=0. The real parts of b zeta^(-j) are 1,3,2,-1,-3,-2, so the reciprocal real rational contacts are distinct. Select alternate normals for 3. For 4 take b=1+2i,u=0, contacts 1,1/2,-1,-1/2. All of these work on any prescribed rational line by similarity.

The pentagon also admits five distinct *collinear* integer contacts, namely

    (z_0,z_1,z_2,z_3,z_4)=(0,1,7,3,5).

Let theta=2 pi/5 and C=2 cos(theta)=(sqrt(5)-1)/2. Set

    X=(-11-2C)/19,
    Y=X,
    Z=(-31+3C)/19,
    b=X+i Y/sin(theta),  u=-1+i Z/sin(theta).

Here b!=0 since X!=0. The four paired equations derived in Theorem 2 below verify every support equation, using C^2+C=1. The Lean theorem witness5 proves the exact scaled algebraic equalities in an arbitrary commutative ring satisfying that relation, so it is not a vacuous assertion over the rationals. This distinct collinear construction works in every K, and in every affine plane with a rational line.

### Distinct octagons in both fields

For K=Q(i) set s=sqrt(2), b=1+s+2i, u=0 and take first four contacts

    -i/2, (1+3i)/4, 1/2, (-3+i)/4,

then their negatives. For j=0,1,2,3 the real/imaginary coefficient pairs of b zeta^(-j) are

    (1+s,2), ((2+3s)/2,(s-2)/2),
    (2,-1-s), ((s-2)/2,(-2-3s)/2).

Multiplication gives real part 1 in each case. The four contacts and four negatives are all distinct, checked by gaussian_octagon and gaussian_octagon_distinct in the Lean file.

For K=Q(sqrt(-2)) take b=1+2i,u=0 and first four contacts 1,-i sqrt(2),1/2,i sqrt(2)/3 then their negatives, as in A33's proof. All eight are distinct and the product identities are immediate.

### Distinct dodecagons in both fields

For K=Q(i), use A84's distinct dodecagon construction: b=-1-sqrt(3)-i, u=0, first six contacts i,-2i,(2-4i)/3,-1,2,(4+2i)/3 and their negatives. The twelve points are pairwise distinct.

For K=Q(sqrt(-3)) let s=sqrt(3), b=1+2i,u=0, and choose first six contacts in the form z=x+i s y, with (4x,4y)

    (4,0),(1,-1),(2,2),(2,0),(-2,2),(1,1),

then their negatives. The coefficient pairs of b zeta^(-j), for j=0,...,5, are

    (1,2), ((s+2)/2,(2s-1)/2), ((1+2s)/2,(2-s)/2),
    (2,-1), ((-1+2s)/2,(-2-s)/2), ((2-s)/2,(-2s-1)/2).

For a pair (A,B) the product real part is A x-B s y. Substitution and s^2=3 gives 1 for every row. The twelve integer pairs after negation are distinct. The Lean theorems eisenstein_dodecagon and eisenstein_dodecagon_distinct prove the scaled products and distinctness.

### The remaining orders

For 7 over Q(sqrt(-7)) use A33's literal construction: its seven contact pairs (A_j,C_j) in basis 1,G are all distinct. Alternatively the independent A87 witness has seven distinct pairs. For 9 over Q(sqrt(-3)), use b=1+eta-eta^2,u=0, omega=eta^3 and the three contacts -2omega,1,2(omega-1)/3 with their omega rotations. The three orbit radii are 2,1,2sqrt(3)/3, pairwise different; each orbit has three elements. Thus all nine contacts are distinct. Adding their negatives gives 18 distinct contacts because -1 is not in the order-three rotation group. The same b and support equations work for the opposite normals. All field cases are therefore attained.

For the affine-plane consequences, use the rational-coordinate similarity in A86/A33, which preserves distinctness. A nonrational plane cannot contain three noncollinear rational points, so any contacts must lie on a rational line; the four collinear distinct constructions establish sufficiency there. If there is no rational line, there cannot even be two distinct rational contacts. The Gram square-class and ambient dimension conclusions follow from the unrestricted theorem. This completes Theorem 1.

## Theorem 2 — exact collinear pentagon parametrization

Let x_0,...,x_4 be rational coordinates on the real axis. After translating all coordinates by -x_0, write the tuple as (0,x,y,z,w). Define

    S=x+w, D=x-w, T=y+z, E=y-z,
    Q=yz-xw+(x-w)(y-z).

These are the indexed contacts of a nondegenerate regular pentagon on its supporting side lines if and only if

    Q=0
    and either (S E,T D)!=(0,0),
               or x=w=-y=-z!=0.                           (2)

In particular, for five pairwise distinct rational contacts, Q=0 alone is necessary and sufficient. This gives an explicit rational parametrization: if y-x+w !=0, solve
    z=[xw-(x-w)y]/(y-x+w).
One can choose x,y,w arbitrarily rational, subject to distinctness of the resulting five coordinates.

Proof. Put theta=2 pi/5, c=cos(theta), d=cos(2theta)=-1/2-c, so 4c^2+2c-1=0 and sin(2theta)=2c sin(theta). Since x_0=0, equation (1) at j=0 forces Re(u)=-1. Put X=Re(b), Y=sin(theta) Im(b), Z=sin(theta) Im(u). Adding and subtracting the equations for j=1,4 and for j=2,3 gives precisely

    c S X + D Y = 2(1-c),
    d T X + 2c E Y = 2(1-d),
    c D X + S Y = 2Z,
    d E X + 2c T Y = 4c Z.                                (3)

Eliminate Z. The remaining three equations in X,Y have augmented determinant

    det [[cS,D,2(1-c)],
         [dT,2cE,2(1-d)],
         [dE-2c^2 D,2c(T-S),0]]
      = (c-1)(D^2+4DE-E^2-S^2+T^2)
      = 4(c-1) Q.

This identity follows by expansion and 4c^2+2c-1=0; the generic-ring Lean theorems pentagon_det and quad_expansion verify it with C=2c and all three rows scaled by 2. Because c!=1, consistency requires Q=0.

The determinant of the first two coefficient rows is

    Delta=2c^2 S E-d T D
          =(S E+T D)/2 + c(T D-S E).

Since S,T,D,E are rational and c irrational, Delta=0 iff S E=T D=0. If Delta!=0 and Q=0, Cramer's rule solves the first two equations and the zero augmented determinant guarantees the third. Define Z using the third equation of (3); all four then hold. This gives a nonzero b because b=0 in (1) would contradict summing the five equations. Thus a genuine placement results.

If Delta=0, handle every rational case. When D=E=0, Q=0 forces T=+/-S. If S=T=0 no solution; if T=S!=0 the first two equations of (3) force (1-c)/c=(1-d)/d, impossible. If T=-S!=0, choose Y=Z=0 and X=2(1-c)/(cS). This solves the second equation as well because c+d=2cd=-1/2. Equivalently x=w=-y=-z!=0. When D=0,E!=0, Delta=0 forces S=0, making the first equation impossible. When E=0,D!=0, it forces T=0, making the second impossible. When D,E both nonzero, Delta=0 forces S=T=0; the condition Q=0 then says D^2+4DE-E^2=0, which would give the rational D/E=-2+/-sqrt(5), contradiction. This proves (2). For five distinct rational contacts D,E!=0, the sole Delta=0 possibility is excluded, so Q=0 is sufficient. The stated parametrization is simple rearrangement of Q=0.

The explicit tuple (0,1,7,3,5) has S=6,D=-4,T=10,E=4,Q=0. The parameters in Theorem 1 solve (3) exactly. With C=2c, multiplying the four paired equations by 2 and scaling X,Y,Z by 19 gives the four identities in witness5.

## Corollary — exact minimum integer diameter

Among five distinct integer contact coordinates on a real line, the minimum possible diameter max_j x_j-min_j x_j is exactly 7. Translate the minimum to 0 and cyclically reindex to make its label 0. If the diameter is <=6, the other four coordinates are distinct members of {1,...,6}; the theorem diameter6 checks all 6^4 ordered quadruples and excludes Q=0 for distinct ones. This is finite exhaustive arithmetic, not a bound on arbitrary rational coordinates. The tuple (0,1,7,3,5) attains 7.

At diameter 7 there are exactly eight indexed tuples after this normalization (and before quotienting by reflection or other symmetries). Their last four entries are

    (1,7,3,5), (2,6,4,7), (3,1,5,7), (4,2,7,6),
    (5,3,7,1), (6,7,2,4), (7,4,6,2), (7,5,1,3).

The kernel theorem diameter7_patterns checks equality of the entire finite list. Each is sufficient by Theorem 2; S,T positive and D,E nonzero ensure Delta!=0.

## Evidence scope

[Distinct87.lean](../sims/Distinct87.lean), run on Lean 4.36.0-rc2, proves twelve named declarations using kernel grind/decide. The ring identities are polymorphic over Lean.Grind.CommRing, not conditional equations with impossible irrational values in Rat. The finite integer predicates cover every ordered tuple in the stated normalized ranges. Three declarations are axiom-free; the others use only standard propext, Classical.choice, Quot.sound. No sorry or native_decide. The trigonometric identities, real-plane support equivalence and field classification are written mathematics as stated, not a full end-to-end Lean Euclidean theorem.
