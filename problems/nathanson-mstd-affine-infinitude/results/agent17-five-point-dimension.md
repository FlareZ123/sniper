# A five-points-per-dimension construction for P4

Agent 17, 2026-12-15. **New author-level theorem, not a complete resolution of P4.** Write D(k) for the largest affine dimension of a rational k-point MSTD set, equivalently the maximum dimension of a feasible good sum-equality flat in A120's P4 counting theorem. For even k >= 14 and odd k >= 15, respectively,

    D(k) >= 1 + floor((k-8)/5),
    D(k) >= 1 + floor((k-9)/5).

Consequently H(k,n) = Omega_k(n^d), where d is the corresponding right-hand side. This improves the slope 1/6 in [A120's independent-axis construction](agent120-high-dimension.md) to 1/5. For example D(18), D(19) >= 3, D(28), D(29) >= 5. We prove cardinality and excess exactly, not by finite dimension testing.

## Symmetric base and triangular block

Use the A120 central symmetric integer cores C_even={0, +/-4, +/-5, +/-7}, C_odd={+/-2, +/-5, +/-6, +/-7} and a=3. In the horizontal coordinate, a+C is contained in C+C, and 2a=6 is absent from C+C. These finite statements and symmetry are kernel checked below.

Take a transverse pair of independent basis vectors u,v. The positive half of the new block has three fibers

    u : {0,2},   v : {0,4},   u+v : {3}.

Include the negatives of all five points. This adds ten distinct points in two new dimensions. In the same three rows the enlarged templates tri1 and tri2 are respectively

    tri1: U={0,2}, V={0,4}, W={3,5};
    tri2: U={-2,0,2}, V={0,4}, W={3,5}.

The following six types of containment prove coverage of the positive and negative rows simultaneously: U +/- a subset (U+C) union (W-V), V +/- a subset (V+C) union (W-U), W +/- a subset (W+C) union (U+V). For the ten-point block, U +/- 3={-3,-1,3,5}; -3=2-5, 5 in C, and {-1,3}=W-V. V +/- 3={-3,1,3,7}; -3=4-7, 7 in C, and {1,3}=W-U. W +/- 3={0,6} subset U+V. The enlarged blocks are checked by the same literal finite tests. Neither U-U nor V-V nor W-W contains 6, so a pair of opposite transverse rows cannot create 2a.

For increments six or eight use the original single-axis templates axis3, axis4: at +u place {0,4,8} or {0,4,8,12}, with reflected points at -u. The coverage and absence of 6 follow from the same tests (or A120's arithmetic progression argument).

## Arbitrarily many independent blocks

Place every block on its own transverse coordinate pair, sharing only the horizontal core. Let B be the union of the centrally symmetric core and all reflected blocks. It is centrally symmetric. The containment a+B subset B+B holds since each point's two summands can be chosen from its own block plus the core; core points use the core only. A sum of two different transverse blocks cannot have zero transverse coordinate, since both summands are nonzero on disjoint supports. A core point plus a block point also cannot have zero transverse coordinate. Thus 2a is absent from the global B+B, using the checked local absence in each individual block and the core. In particular a is not in B.

Set A=B union {a}. Then A+A=(B+B) disjoint union {2a}; A-A=B+B. The latter follows from B=-B, the coverage a+B subset B+B, symmetry of B+B, and 0 in B+B. Therefore |A+A|-|A-A|=1 exactly. Different supports also prove cardinality additivity. The affine span contains zero (midpoint of +/-7 in the core), the horizontal axis, and the literal unit vectors u,v of every triangular block (horizontal coordinate 0); an axis block contains its first unit vector and has identically zero second coordinate. Hence the affine dimension equals one plus two per triangle and one per axis, not merely an upper bound on the ambient dimension.

Take one distinguished block of size s from {6,8,10,12,14}, plus r ordinary ten-point triangles. Every even increment m>=6 is uniquely representable as m=s+10r with these residues. The resulting k is 8+m or 9+m. Its affine dimension is exactly 1+floor(m/5), since the size-6 and size-8 templates each add one dimension and the other templates add two. This yields the stated lower bound. The existing smaller planar certificates handle k=11,12,13 separately.

## Integer affine-class growth

For a fixed rational d-dimensional template, generic rational linear projections to the line preserve all unequal point, sum and difference forms. A generic projection orders the labels and gives a positive feasible equality-flat with dimension at least d: the independent coordinate forms of the template give d independent solutions to the homogeneous equality relations after translation. Apply A120's exact primitive lattice count: each feasible good flat of dimension d>=2 contributes a positive constant times n^d to H(k,n). This implication does not assume a base-M sequence alone gives the exponent, and the unknown sharp exponent/constant remain open. No P4 promotion or new original count is asserted.

## Lean certificate

[Block17.lean](../sims/Block17.lean), exact blob e2aceea666afde0b6ef60e60d5c5c4c5ab06e7e8 (Lean 4.36.0-rc2, Std only), proves all literal core and row conditions, the all-block global sum and difference set identities, exact excess one, exact cardinality, all five residues, coordinate basis inclusion, and zero support outside active coordinates. The final theorem uniform_family quantifies over every even m>=6 and both cores. The algebraic affine dimension interpretation of the coordinate witnesses and the primitive lattice asymptotic are mathematical arguments outside Lean's core library. Local kernel run passed; reported axiom dependencies are only propext, Classical.choice, Quot.sound. No native_decide, external numerical solver, or assumed finite enumeration result.

Scope: this is a new sparse block improvement over A120's architecture-specific six-point bound, not a global optimality theorem. Related higher-dimensional MSTD existence: Kim–Miller 2021, arXiv:2009.02758; no exhaustive priority clearance claimed for the exact slope.
