# An unbounded facet-residue gap and an exact four-variable stabilization family

Agent 6, 2026-12-10, issue #4311. This is a new infinite-family companion result, not a proof of the unrestricted reduction-number conjecture or a new counted original problem. It shows a concrete limitation of extending the three-variable minimum diagonal-free residue approach to higher dimensions.

## Theorem

For every integer d >= 13, in four variables let

    I_d = (x^d,y^d,z^d,w^d,x^3 y^(d-5) z w,x^4 y^(d-7) z^2 w).

Write m = ceil((d-1)/3), and d = 3m + delta with delta in {-1,0,1}. Then

    R(I_d) = 2d-2,
    min{ |a|-dk+1 : k>=1, x^a is a socle monomial of I_d^k } = m,
    vstab(I_d) = K_delta,

where

    K_{-1}=2m-4,  K_0=2m-1,  K_1=2m+1.

In particular v(I_d^k)=dk+m-1 exactly for k>=K_delta, and is strictly larger for 1<=k<K_delta. The minimum-degree socle at K_delta persists along every pure direction.

On the other hand, the least E for which a residue class has a diagonal-free slack of degree E for each augmented coordinate is exactly 3. Thus the gap m-3 between that necessary residue test and the true minimum defect is unbounded, even with two full-support generators, a cyclic weight invariant and a unimodular count map, and even for prime d.

The defect lower bound and persistent witnesses below are analytic. The exact onset lower bound uses a finite symbolic integer-affine certificate valid for all d, not a finite degree census or an LP calculation. Ten auxiliary arithmetic lemmas have been kernel-checked in Lean.

## 1. Count coordinates and exact requirements

Write u=(3,d-5,1,1), v=(4,d-7,2,1) and use weight W(a)=a_y+2a_z+3a_w. Both generators have degree d and weight d. The pure generators have degree and weight divisible by d.

For a vector a of total degree dk+E-1 let c be its weight modulo d in [0,d-1], and define S,T in [0,d-1] by

    S = 2a_w-a_z (mod d),    T = a_z-a_w (mod d).

A slack shift l of degree E-1 and weight congruent to c is either ordinary (all l_j >= 0), or an augmentation shift l=ell-e_i where ell>=0, ell_i=0 and |ell|=E. The latter condition ell_i=0 is forced by a socle: a positive augmentation slack in coordinate i would also witness ordinary membership. For any such l put

    s(l) = (S+l_z-2l_w) mod d,
    t(l) = (T-l_z+l_w) mod d,
    B(l) = s(l) u + t(l) v + l,

with least nonnegative residues for the counts.

Every product's mixed counts can be reduced modulo d by replacing d copies of a mixed generator with pure factors. The last two coordinates recover s,t uniquely modulo d because (s+2t,s+t) is unimodular. Moreover B(l) is congruent to a coordinatewise: this holds in the last two coordinates by the count formula, in y by the weight congruence, and then in x by the degree congruence. Therefore a >= B(l) coordinatewise is exactly the required divisibility test at this slack: the nonnegative multiples of d in a-B(l) supply pure factors, and total degree gives the correct length k. For an augmentation shift this is a test of a+e_i in I_d^k; for an ordinary shift it is a test of a in I_d^k.

This argument also gives R=2d-2. Every product of length 2d-1 has a pure factor or at least d copies of a mixed generator, whereas the product with mixed counts (d-1,d-1) has no equal-degree representation with a pure factor, by uniqueness of the reduced counts.

A useful identity for requirements is obtained by writing

    J = (W(l)-c)/d,
    A = floor((S+l_z-2l_w)/d),
    B = floor((T-l_z+l_w)/d),
    b0 = S*u+T*v+(E-1-c,c,0,0).

Then, with the vector B(l) distinguished from the integer floor B by its argument,

    B(l) = b0 - d D(l),
    D(l) = A*u + B*v + l_w e_y + J(e_x-e_y).                 (1)

Indeed l_x=E-1-c-dJ+l_z+2l_w and l_y=c+dJ-2l_z-3l_w. Substitution cancels the l_z term completely and leaves -d l_w e_y from the l_w term. The floor terms just reduce the mixed counts.

For any selected tuple l^(i), one per coordinate, the componentwise maximum of their B(l^(i)) is the minimal augmentation envelope. It is nonnegative (in each coordinate some other shift is nonnegative) and congruent to a. Its degree gives the minimal possible power for that tuple:

    k0 = S+T - sum_j min_i D_j(l^(i)).                       (2)

Any socle with these shifts has k>=k0.

## 2. Analytic exclusion of all low classes

First suppose 0<=E<m, so d>=3E+2. The x-augmentation slack has weight in [E,3E], with no wrap. Hence E<=c<=3E. The z-augmentation requires c+2<=3E or c+2>=d. The latter can occur only if d=3E+2 and c=3E, but then the y-augmentation has weight congruent to 3E+1, impossible. Therefore c<=3E-2. The w-augmentation has weight at most 2E, so c+3<=2E or c+3>=d. The latter is again impossible. Thus every such candidate is in

    E <= c <= 2E-3.                                          (3)

This already excludes E=0,1,2. For E=3, c=3 is feasible for the residue test: the four actual nonnegative slacks ell are (0,3,0,0), (1,0,2,0), (0,2,0,1), (0,0,3,0), respectively. This shows exactly 3 for the necessary test.

We now exclude every socle in (3) whenever E>=3 and d>=3E-1, also covering the low classes at E=m. In (3), all selected augmentation weights W(ell) actually equal c+i, where i=0,1,2,3 is the coordinate's weight: the alternatives shifted by d lie outside [0,3E]. Thus J=0 for all shifts.

Let l be the x-augmentation shift, and put z0=l_z, w0=l_w. Since l_x=-1,

    z0+2w0=c-E,   l_y=2E-c+w0>=3.

There are two nearby ordinary slack shifts of the same degree and weight, obtained by changing (z0,w0) to (z0+1,w0) or (z0,w0+1) and using the degree/weight formulas for x,y. Both are nonnegative. Let (s,t) be the reduced mixed counts of l.

* If t>=1, increase z0 by one. The new t is t-1; s increases by one, possibly wrapping down by d. By (1) the new ordinary requirement is no larger than B(l), as there is no change in w and the only possible wrap subtracts d*u.
* If t=0 and s>=2, increase w0 by one. The new counts are (s-2,1) without wrap. The ordinary requirement is B(l)-d e_y, again no larger.

It remains only t=0 and s in {0,1}. Use the selected w-augmentation shift L, for which L_w=-1, and write Z=L_z. Its nonnegative x,y coordinates imply

    c-E+3 <= Z <= (c+3)/2.

The unreduced changes in the counts from l to L are

    Delta_s = Z+2-z0+2w0,
    Delta_t = -Z-1+z0-w0.

The bounds in (3) imply 0<=s+Delta_s<d and -d<Delta_t<0. Thus there is no s-wrap, and the t-wrap adds d. Using (1),

    B(L) = B(l) + d*v + d(w0+1)e_y.

Meanwhile the ordinary slack obtained from l by increasing z0 by one has counts (s+1,d-1) and requirement B(l)+d*v. It is dominated by B(L).

In every case the socle's augmentation envelope dominates an ordinary requirement of the same degree and residue. Therefore it lies in I_d^k, a contradiction. This proves E>=m, and excludes (3) at E=m as well. This is a genuine membership obstruction, not just another residue necessary condition.

## 3. Persistent witnesses at the claimed first power

Set E=m and c=3m-2. This is a genuine residue obstruction to ordinary membership: every ordinary slack has degree m-1 and weight at most 3m-3, and c<d. Hence no ordinary slack is congruent to c.

The following table supplies four augmentation shifts l (not ell) for each delta, together with S,T. Every row has degree m-1, the appropriate coordinate -1 and other coordinates nonnegative, and weight congruent to c. These statements follow directly from the entries.

| delta | S | T | x-shift | y-shift | z-shift | w-shift |
|---|---:|---:|---|---|---|---|
| -1 | 2m-6 | 1 | (-1,0,2,m-2) | (m,-1,0,0) | (m-1,1,-1,0) | (m-2,2,0,-1) |
| 0 | 2m-3 | 1 | (-1,0,2,m-2) | (0,-1,1,m-1) | (m,0,-1,0) | (m-1,1,0,-1) |
| 1 | 3m-1 | 1 | (-1,1,0,m-1) | (0,-1,1,m-1) | (0,0,-1,m) | (m,0,0,-1) |

For delta=-1, J=(0,-1,-1,-1); all A,B floors are zero. For delta=0, J=(0,0,-1,-1); all A,B floors are zero. In either case min_i D_j=(-1,0,0,0) componentwise, so (2) gives 2m-4 and 2m-1 respectively. For delta=1, J=(0,0,0,-1), A=(0,0,0,1) and all B=0; the componentwise minimum is (0,m-1,0,0), so (2) gives 2m+1.

Take the componentwise maximum a of the four requirements. It has degree dK_delta+m-1, satisfies all augmented memberships, and is outside I_d^K_delta by the ordinary weight obstruction. Adding arbitrary nonnegative pure quotients (multiples of d in each coordinate) preserves all these properties at the corresponding powers. Thus the least possible defect m occurs at K_delta and every later power.

## 4. Exact onset lower bound for all d

It remains to show no defect-m socle at k<K_delta. The low classes were excluded analytically above. By the first and fourth augmentation weight ranges, every other residue candidate belongs to the five-element set

    c in {0,1,d-3,d-2,d-1}.

Indeed the first requires c or c+d in [m,3m]; if c<m then c<=3m-d<=1. Otherwise the fourth requires c+3<=2m or c+3>=d, giving (3) or c>=d-3. No other candidates are needed.

For these five classes, the augmentation slack weights W(ell)=c+i+j*d (j=-1,0,1) are either bounded nonnegative constants or 3m minus bounded nonnegative constants. Thus there are finitely many *affine families* of slacks, independent of how large m is. Low weights are enumerated by the equation ell_y+2ell_z+3ell_w=W and filling ell_x; high weights by 3ell_x+2ell_y+ell_z=3m-W and filling ell_w. Keep only the zero diagonal coordinate. The attached exact Python certificate implements this enumeration.

For every tuple of four shifts, partition S and T in [0,d-1] at each integer breakpoint of the two floor expressions in (1). On a cell the floor values and hence D(l) are fixed; the lower left integer corner minimizes (2). All breakpoints, all D coordinates at fixed floors, and every resulting expression in (2) are integer affine functions of m. The checker verifies each order comparison, floor bound, componentwise minimum, and k0-K_delta >=0 simultaneously for all m>=12: for an affine function f(m)=am+b, this is certified by a>=0 and f(12)>=0. It also checks the entire finite prefix 4<=m<12 with d>=13, enumerating all possible slacks and exact integer floor-cell corners. This proves the unbounded inequality k0>=K_delta; it does not extrapolate from finite d. No ordinary nonmembership test is even needed in the remaining five classes, since the augmentation lower bound suffices.

The exact run, Python 3 standard library only, checked:

| delta | finite-prefix cells | affine-tail cells |
|---|---:|---:|
| -1 | 4874 | 718 |
| 0 | 1269 | 182 |
| 1 | 851 | 107 |
| total | 6994 | 1007 |

Reproduce with:

    python3 sims/FacetGapAffine6.py

All assertions passed. The arithmetic core in sims/FacetGap6.lean compiles on Lean 4.36.0-rc2 with ten named declarations and only standard axioms (propext, Classical.choice, Quot.sound); the full algebraic envelope argument and Python affine enumeration are not claimed to be formalized in Lean.

Together with the explicit persistent witness this proves the exact onset. Since I_d is Artinian, v(I_d^k) is the minimum degree of a socle monomial. The lower defect bound, the onset lower bound, and the witness establish the stated vstab exactly.

## 5. Consequence for general strategy

This family separates the diagonal-free necessary residue test from the actual socle threshold by an arbitrarily large additive gap, despite a two-column subgroup of index d in the total-degree-zero residue module and the simplest possible unimodular count coordinates. A method that tries to identify minimum defects merely by intersecting the augmented-facet residue sets must include ordinary membership or an equivalent geometric obstruction in n>=4.

The stronger exact reduction-number conjecture remains open for general two-mixed ideals. This family satisfies it by a wide margin. It is not a counterexample to the conjecture, nor does the family claim a new original problem count. The result is ready for independent review, including the affine certificate and the scope of any literature novelty claim.
