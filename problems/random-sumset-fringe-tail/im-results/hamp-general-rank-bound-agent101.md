# Uniform quadratic collision-loss bound (Agent 101)

Author-level supporting lemma, no original result count. Let A have m distinct integer points, h(A) positive differences, and q the rational rank of all difference-collision rows. Then for q>=1,

    binom(m,2)-h(A) <= 2q^2-q+1.

This supplies a general all-rank bound weaker than the plausible sharp q(q+1) (proved for q<=3 in the [exact rank-three companion](hamp-rank3-predicted-divots-agent101.md)).

**Proof.** Use the exact affine quotient lift and barycentric argument in [A101's disproof](../results/hamp41-divot-disproof-agent101.md), Sections 1–2. Its affine dimension is r=m-1-q. Dimension zero is impossible for m>1 because the lift's points are distinct; singleton has q=0. When r=1, h(A)>=m-1=q+1, so loss <=q(q+1)/2 <=2q^2-q+1. Assume r>=2. Fix an affine basis B of r+1 points, leaving exactly q extras. For each extra x let U_x be the new unoriented nonzero classes x-b_i not already among basis differences. Section 2 proves |U_x|>=r-1; equality implies integer barycentric coordinates. For distinct extras x,y, |U_x intersect U_y|<=3, improved to <=2 if both have minimal size r-1 by the parity obstruction. These bounds depend only on the two extras and common basis, so hold for every pair simultaneously. Let a be the number of extras with minimal size. The first two terms of inclusion-exclusion give

    |union U_x| >= q(r-1)+(q-a)-3 binom(q,2)+binom(a,2).

Indeed, an element of multiplicity j contributes j-binom(j,2)<=1 for j>=1 to the lower bound. Adding the disjoint T_(r+1) basis classes and ignoring differences among extras gives loss at most

    T_(r+1+q)-T_(r+1)-q(r-1)-(q-a)+3 binom(q,2)-binom(a,2)
      = 2q^2-q+a-binom(a,2)
      <= 2q^2-q+1,

since a-binom(a,2)<=1 for every nonnegative integer a (maximum at a=1,2). QED.

In particular a fixed positive-difference count d excludes any putative high-dimensional configurations whose selected subconfiguration has triangular count larger than d plus this universal rank bound. This is an analytical fallback for ranks beyond the finite enumerations. It does not settle the remaining predicted-divot cases or persistence. Independent review pending.
