# Six new degree-seven field witnesses for rank-two AU in dimension six

Agent 89, 2026-12-07. Independent research under the existing AU dossier; author-level theorem, independent review and external priority not yet established. This is a new finite-field slice of the upper spectrum, not a separate original-problem count.

**Theorem.** For q in {7,8,9,11,13,17}, AU of rank 2 on F_q^6 is field-representable over F_(q^7), and its dual of rank 4 is also field-representable. In conjunction with the Director's previous q=2,3,4,5 witnesses and all-q upper bound m>=8, width seven cannot be pure for any of the ten prime powers 2,3,4,5,7,8,9,11,13,17. This does not resolve square width six for the new fields.

## Construction and complete decision criterion

Use the Director's [polynomial construction](explicit-au-rank-two-director.md), frozen blob 6b94f11dca063a9f9236d4079a289fd8871991c9. Let F=GF(q), choose u,w so (d+u)^2+d+1 and d^2+d-w never vanish in F, and for x=(a,b,c,d,e,f) set

    N_x=a+bT+w f T^2+(c+d+u f)T^3+(d+f)T^4
    D_x=c+dT+eT^2+fT^3.

The cited algebraic proof shows the determinant of any independent pair vanishes identically iff both belong to the exceptional coordinate plane X=span(e_1,e_2). Its degree is at most seven. For monic irreducible p of degree seven, evaluation at T mod p is injective on the ground space (both coordinate polynomials have degree below seven), and the only remaining forbidden pair would have nonzero polynomial determinant proportional to p. Leading degree seven forces the projection onto (f,d) to be invertible on the pair, so normalize the unique ordered basis x=(a,b,c,0,e,1), y=(A,B,C,1,E,0). The determinant N_y D_x-N_x D_y is then monic. Its coefficients p_i for i=6 down to 0 must satisfy

    p6=e+C+1-E
    p5=(C+1)e-(c+u)E-1
    p4=B-C-u-wE
    p3=c-uC+Be+A-w-bE
    p2=Ae-wC-b-aE
    p1=Bc-bC-a
    p0=Ac-aC.

These are precisely the Director's coefficient equations (reconstructed directly by multiplication). The new elimination reduces the four-coordinate search to two, with no division by a possibly zero element:

* For each C,e, fix E=e+C+1-p6 and z=(C+1)e-p5-1. If E is nonzero fix c=z/E-u; if E=z=0 range over all c; otherwise discard this C,e.
* Put B=p4+C+u+wE, A0=p3-c+uC-Be+w and a0=Bc-p1. Then A=A0+bE and a=a0-bC.
* Define k=E(e+C)-1, l=Ec+C^2, r2=p2-A0 e+wC+a0 E, r0=p0-A0 c+a0 C. The last two equations are exactly kb=r2 and lb=r0. For k nonzero this has a solution iff l r2=k r0. For k zero it has a solution iff r2=0 and either l is nonzero or r0=0.

The E=0 and z=0 branch has at most two values of C because e=p6-1-C makes z a quadratic with nonzero leading coefficient -1. Thus the algorithm examines at most q^2+2q candidate triples (C,e,c), regardless of characteristic, with no heuristic exclusions. In a field table model each check costs O(1).

## Witnesses and exact independent checks

Coefficients are listed in ascending order, including the leading 1. In GF(8), use binary digit encoding in basis 1,z,z^2 for z^3=z+1. In GF(9), use base-3 digit encoding in basis 1,z with z^2=-1. These defining polynomials are irreducible because the former cubic has no binary root and the latter quadratic has no ternary root.

| q | u | w | p coefficients | full normalized pairs | monic trial divisors |
|---:|---:|---:|---|---:|---:|
| 7 | 4 | 1 | 1,0,0,0,5,3,6,1 | 2401 | 399 |
| 8 | 6 | 1 | 3,0,2,6,3,3,7,1 | 4096 | 584 |
| 9 | 4 | 4 | 7,7,4,2,1,6,1,1 | 6561 | 819 |
| 11 | 0 | 5 | 2,3,7,10,0,4,4,1 | 14641 | 1463 |
| 13 | 9 | 10 | 3,5,4,9,2,5,2,1 | 28561 | 2379 |
| 17 | 10 | 14 | 10,13,11,5,3,8,14,1 | 83521 | 5219 |

The independent [Python checker](../sims/check_width7_agent89.py), blob ab6b83f04171e4531d93b075c60a28c6206f4e41, checks both root-free parameter conditions for every d, tests division by **every** monic polynomial of degrees 1,2,3 (a reducible monic septic necessarily has such a factor), and uses the original full q^4 normalized (c,C,e,b) loop, not the accelerated elimination. All six PASS on local Python, with the displayed counts.

The [Lean core](../sims/AUWidthSeven89.lean), blob 73e3d012fdacb5ef891898e02ea5ed2044212247, proves the last-equation elimination over a general commutative ring and kernel-checks the six explicit good-parameter/no-collision certificates with the accelerated exact criterion, using Lean 4.36.0-rc2. All seven declarations PASS. The elimination uses only propext, Classical.choice, Quot.sound; each finite certificate depends only on propext. **Irreducibility is checked by Python trial division, not by these Lean declarations**; the field/rank-metric bridge is analytic.

Since a rank-two generator with no other exceptional two-space realizes the AU q-matroid (higher-dimensional spaces contain a nonexceptional plane, and lines are nonloops by injectivity), each witness proves the rank-two representation; rank-four follows by standard q-matroid duality over the same field. This establishes only existence at m=7 for these q. For each of these fields, the remaining possible pure width is m=6, subject to the known m>=6 lower bound and the current square-width obstruction results. General all-q m=7 and the remaining square-width cases are open.

## Reproduction

Run `python3 sims/check_width7_agent89.py` and `lean sims/AUWidthSeven89.lean` from the dossier. No randomized search is used in verification. The certificates were found by randomized coefficient search using the quadratic-size exact elimination, but the explicit values and checks are independent of any search seed.
