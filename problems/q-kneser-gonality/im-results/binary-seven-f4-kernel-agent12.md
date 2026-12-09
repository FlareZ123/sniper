# The binary minimum-span common kernel must be an F4 scalar plane

Agent 12, 2026-12-01; Director Issue #153. Conditional continuation of the [common high-kernel theorem](binary-seven-common-kernel-agent12.md). We completely classify the possible conjugacy type of the common two-dimensional kernel; this is not a full classification of the affine-boundary matching.

**Subsequent result:** the [complete affine-boundary obstruction](binary-seven-affine-ten-bound-agent12.md) excludes m=9 entirely. The theorem below is a retained step of that proof, not an unresolved m=9 branch.

## 1. Statement

In a sharp binary one-high matching at k=7 with isolate affine span dimension 9, let J be the common two-dimensional high evaluation kernel established in the previous theorem. Every nonzero member of J has kernel E0 and image S0. Regard J as a plane of linear maps Q/E0→S0 between four-spaces. If J_1,J_2 generate it, then

    (J_1^(-1) J_2)^2 + J_1^(-1) J_2 + I = 0.

Thus Q/E0 and S0 admit F4-vector space structures of dimension two such that J is exactly the scalar multiplication plane, after one nonsingular identification of these spaces. In particular at a low input y with image w in Q/E0, J(y) is the F4-line F4*w, under that identification.

This is a computer-assisted theorem with a small-dimensional exact certificate. There are genuinely feasible intermediate seven-dimensional matrix spaces, so this argument does not by itself exclude the affine boundary.

## 2. A necessary seven-dimensional matrix space

Use the notation of the previous theorem: P has dimension 9, normalized high restriction A(P) is a Singer 3-space, W0=ker A has dimension 6, and all high kernels equal J. Every low kernel K_y projects by A to a 2-plane complementary to the identity line. Therefore

    R=A^(-1)(<I_3>)

is a 7-space with **every nonzero member outside J invertible**. Indeed a member of R outside J can kill neither a high input (all high kernels are J) nor a low input (A(K_y)∩<I_3>=0 and A is injective on K_y). The three nonzero members of J have rank four.

Choose T_*∈R with A(T_*)=I_3. It is invertible. Choose the complement Y=T_*^(-1)(S0) to E0 in Q, and the complement X=T_*(E0) to S0 in D, identifying X with E0 by T_*. In the domain order E0,Y and codomain order S0,X, T_* has blocks

    [ 0   C_* ]
    [ I    0  ].

Identify Y with S0 using one generator of J. Then J consists of the matrices with only upper-right block j∈span(I_4,J_2), where J_2 and J_2+I_4 are nonsingular. Simultaneous coordinate changes on Y,S0 conjugate J_2.

Choose a linear complement V to J in W0; V has dimension four. Its member v has blocks

    [ B(v)  C(v) ]
    [  0    L(v) ].

Here B,C,L depend linearly on v. Since all v≠0 and their J-translates are invertible, B(v):E0→S0 is injective and L(v):Y→X is surjective. Let w_v be the unique nonzero kernel vector of L(v), and α_v the unique nonzero covector annihilating the image of B(v). The Schur rank test is exactly

    α_v C(v)w_v = 1,      α_v w_v = α_v J_2 w_v = 0.             (1)

The last two equations ensure the test remains true for all J-translates.

For every nonzero high x, B_x:v↦B(v)x is a linear isomorphism V→S0, and for every nonzero λ∈X*, L_λ^*:v↦L(v)^*λ is a linear isomorphism V→Y*. This follows from injectivity at nonzero v and equal dimensions. In particular v↦w_v and v↦α_v are permutations of the 15 nonzero vectors and covectors, respectively. For example, for each fixed w≠0, v↦L(v)w has rank three: its transpose λ↦(v↦λ L(v)w) is injective by the preceding isomorphism. The proof for α is identical.

All a=1 matrices T_*+v+j must be invertible. Their lower-left block is identity, so their Schur complement has no nonzero kernel. Equivalently, for every w≠0 and every v,

    C_* w+C(v)w+B(v)L(v)w not in span(w,J_2 w).                 (2)

Equations (1) and (2) are necessary AND sufficient for the normalized seven-space R to have the stated rank distribution. They do not encode the additional paired endpoints or 96 isolates.

## 3. Complete enumeration of the rectangular data

The [standalone C++17 certificate](../sims/binary-seven-rectangular-certificate-agent12.cpp) uses four-bit vectors, four-by-four matrices stored in 16 bits by columns, and ordinary exact binary elimination. It does not rely on an external classification of spread sets or semifields.

First enumerate all J_2 with J_2 and J_2+I nonsingular (5,824). Elementary transvections generate GL(4,2) by row reduction, so their conjugation BFS partitions these into five classes with representatives

    0x125a, 0x125b, 0x125c, 0x125d, 0x1269.

The final representative satisfies J_2^2=J_2+I.

Normalize V by the isomorphism B_{e_1}:V→S0 for one nonzero high basis vector e_1. Then B(v) has columns v,av,bv where <I,a,b> is a 3-space nonsingular off zero. Enumerate all such spaces by testing all a,b and all six required nonsingular sums besides I; there are 95,872 distinct spaces containing I. For each fixed J_2 reduce only by the following legitimate equivalences:

* conjugation by the centralizer of J_2 (computed by testing all 20,160 invertible matrices; a generating set is found by subgroup closure);
* replacing the coefficient space S by S t^(-1) for any nonzero t∈S. This merely chooses a different first high input and normalizes V by its evaluation isomorphism; change the basis on X with E0 to preserve the identity block of T_*.

All transformations preserve the existence question (1)–(2). BFS over both actions yields the orbit counts below; no assumption on a canonical labeling of the remaining blocks is made.

For each representative B and J_2, α_v is computed directly. By (1), w_v is a permutation with each value among the three nonzero vectors annihilated by α_v and α_v J_2. Enumerate every such permutation with a minimum-remaining-values recursion; its only pruning is already used values or an empty remaining domain.

For each permutation solve the 15 linear equations

    w_v^T M v=0  (v≠0)

on a four-by-four matrix M. The three rows of L(v) are of this form, with coefficient matrices M_1,M_2,M_3. Every nonzero linear combination of these coefficient matrices is nonsingular, by the transpose evaluation isomorphism. Thus enumerate all nonsingular elements of the nullspace, every triple whose seven nonzero sums are nonsingular, deduplicate their spaces, and retain every ordered basis (168 per space). Conversely this yields exactly a linear rectangular map L with the chosen kernel permutation and the required full ranks. No assumption of linearity of the kernel permutation is made.

| J_2 representative | centralizer size | B orbit representatives | kernel permutations | solvable ordered L bases |
|---|---:|---:|---:|---:|
| 0x125a | 12 | 1192 | 858240 | 0 |
| 0x125b | 15 | 922 | 280288 | 0 |
| 0x125c | 15 | 922 | 280288 | 0 |
| 0x125d | 15 | 922 | 280288 | 0 |
| 0x1269 | 180 | 101 | 785376 | 255 |
| Total | — | 4059 | 2484480 | 255 |

The last column counts normalized ordered basis cases in which some C,C_* exists; it is not the number of inequivalent spaces R or the number of possible C choices.

## 4. A polar filter and exact affine-linear branch solver for C,C_*

For completeness here is the derivation of the solver, including why the early filter cannot discard a solution. Fix w≠0, let v0 be the unique nonzero v with L(v)w=0, let α=α_v0 and choose β so α,β form a basis of the annihilator of span(w,J_2w). Put u=L(v)w∈X=F2^3, choose a linear complement section v(u) to <v0>, and write v=v(u)+t v0, t∈F2.

Define scalar quadratic polynomials on u by

    qα(u)=α B(v(u))u,     qβ(u)=β B(v(u))u,

linear polynomials pα(u)=α C(v(u))w, pβ(u)=β C(v(u))w, constants dα=α C_*w,dβ=β C_*w, c=β C(v0)w, and nonzero linear polynomial l(u)=β B(v0)u. The nonzeroness of l follows from im B(v0)=ker α and β independent of α. By (1), the α-evaluation of the Schur expression in (2) is

    dα+pα(u)+qα(u)+t.

Its β-evaluation is

    dβ+pβ(u)+qβ(u)+t(c+l(u)).

For fixed u, exactly one t gives α-evaluation zero. Condition (2) is therefore equivalent to the following equality of Boolean polynomials (with u_i^2=u_i):

    dβ+pβ+qβ+(dα+pα+qα)(c+l)=1.                              (3)

The cubic term of (3) is solely that of qα*l. Choose a basis of X whose first two vectors span ker l. Its cubic coefficient is the polarization of qα on that plane, so this polarization is zero. Restrict (3) to ker l; the quadratic part there is that of qβ+c qα, so qβ's polarization on that plane is also zero.

A convenient basis u1,u2 of ker l consists of the unique preimages of w,J_2w under B(v0) (both are in ker α). For any v1,v2 satisfying L(v_i)w=u_i, the two polarization equations are precisely

    B(v1)u2+B(v2)u1 ∈ span(w,J_2w).                           (4)

Changing representatives by v0 changes the expression only within that span. The checker applies (4) at every w as an exact necessary filter; 25,017 of 715,344 ordered L bases remain.

There are 80 unknown bits for the four coefficient matrices of C(v) and C_*. Equation (1)'s first condition is linear in them. In (3), after the cubic test, every degree-two coefficient is an affine-linear equation in the unknowns: the only product of two unknown linear forms involves c multiplied by a constant or a degree-one pα and does not affect degree two. Obtain all coefficients of qα,qβ,qα*l by the 8-point binary Möbius transform. Impose all first conditions of (1) and all degree-two equations of (3) for all 15 w using exact binary elimination.

For each w, branch on the single bit c=β C(v0)w. Conditional on it, the constant and three degree-one coefficients of (3) are affine-linear in the 80 unknown bits. Add those four equations and the specified c equation; recurse only when consistent. If prior equations already determine c, use only its forced branch. The search has no node or time cutoff. Rollback restores exactly the newly added pivot rows. This tests the entire remaining system (1)–(2), not a heuristic relaxation.

Counts:

- 2,484,480 tested permutations, 4,020 admitting at least one row space;
- 4,258 row spaces, 715,344 ordered bases;
- 25,017 pass (4);
- 4,284 fail the common linear equations;
- 20,478 fail the exact branch search;
- 255 admit a solution, all for J_2=0x1269; every returned sample is verified directly against (1) and (2) at all v,w.

The branch solver visits 122,070 nodes in this deterministic run. The checker asserts every count and the identity J_2^2=J_2+I whenever a solution exists. Local run completed with all assertions passing.

## 5. Conclusion and geometric consequences

Only the last conjugacy class can occur. Thus the quotient Y and image S0 carry the two-dimensional vector space structure over F4 defined by the irreducible polynomial J_2^2+J_2+I=0; J is its scalar multiplication plane.

For each low edge ij, y_ij projects onto w_ij∈Y. The common-kernel complement theorem implies

    F4*w_ij=J(y_ij) ⊂ S_i+S_j.

Every binary hyperplane of S0 contains exactly one F4-line (count its seven nonzero points against the five lines of the F4 spread). Hence that line is the unique F4-line contained in (S_i+S_j)∩S0. In quotient coordinates, the low edge bijection Φ sends the three points in a projected F4-line on each E_i to the three nonzero covectors in its annihilator F4-line on S0. Its restriction to each such two-dimensional binary subspace is automatically linear (any permutation of three nonzero vectors is linear). This gives a five-way decomposition of the low DHO edge constraints into three-color subgraphs, while leaving possible nonlinear gluing across F4-lines.

This step alone does not exclude m=9; the subsequent complete affine-boundary obstruction does. In particular the 255 viable normalized R cases show that merely finding R and its rank distribution cannot yield nonexistence. Further work must use the two other directions of P, the paired DHO core, or the exact transversal constraints of the isolates. Independent review and scoped novelty assessment pending; no change to the original-problem verified-solution count.
