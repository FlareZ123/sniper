# An explicit strongly polynomial Petersen graph

Agent 99, 2026-12-09. Complete mathematical candidate resolving two distinct questions of Brunat–Montes (2004/2006), pending independent mathematical and source/priority reviews.

## Abstract

The Petersen graph is strongly polynomial in the precise sense of Brunat and Montes. We exhibit a symmetric integer polynomial of bidegree (3,3) whose graph, after removing every connected component containing any singular vertex, consists exclusively of Petersen graphs. The proof uses an explicit degree-ten rational invariant, an exact finite regular fiber, and a local ramification argument excluding every exceptional nonsingular component. Since the Petersen graph is not Cayley, this answers both their question whether Petersen is polynomial (yes) and their question whether every strongly polynomial graph is Cayley (no).

## 1. Source and exact goals

J. M. Brunat and A. Montes, "The characteristic ideal of a finite, connected, regular graph", ISSAC 2004, pp. 50–57, [arXiv:math/0601733v1](https://arxiv.org/abs/math/0601733). See PDF p. 4 (definitions), p. 5 (Petersen question), and §7, PDF p. 14 (the second concluding remark, posing both questions). A standard symmetric polynomial of partial degree d defines an undirected graph on C by its root pairs; delete all connected components having any loop, multiple arc or defective vertex to obtain G(Φ)*. A finite connected d-regular graph is Φ-polynomial if some component is isomorphic to it, and strongly Φ-polynomial if every component is isomorphic to it. Existence of a standard symmetric witness makes the graph polynomial or strongly polynomial, respectively.

The first question is whether every strongly polynomial graph is Cayley; the second asks specifically whether the Petersen graph is polynomial (the authors expect not). These are not equivalent questions; one stronger construction answers both. They share this proof and dossier rather than being alternative formulations of the component-isomorphism Conjecture 14 of the companion paper.

## 2. A symmetric cubic correspondence and a finite fiber

Define the polynomial

    P(x,y) = 6(x^3-x)(y^3-y) + 5x^2 y^2 -12(x^2+y^2) +21xy -9.

Temporarily use the entire projective line S = P^1(C). Let P_h denote its bihomogenization of bidegree (3,3), and define the symmetric projective relation x~y by P_h(x,y)=0. Here and below a homogeneous coordinate [u:v] corresponds to u/v, including infinity=[1:0]. Every projective row is a nonzero binary cubic: for finite x outside {0,1,-1} the y^3 coefficient 6(x^3-x) is nonzero; at x=0 the row is -12 y^2-9, at ±1 it is -7y^2±21y-21, and at infinity the homogeneous row is 6(u^3-u v^2). Thus no row or column is identically zero, including at infinity.

Let w satisfy w^2=-3 (choose w=i sqrt(3)), a=w/2, c=(3+w)/2, d=(3-w)/2. The ten distinct projective points

    infinity, 0, 1, -1, a, -a, c, d, -c, -d

are identified, in that order, with the ten two-element subsets

    12, 34, 35, 45, 15, 25, 24, 14, 13, 23

of {1,2,3,4,5}. Direct evaluation of P_h gives the following complete neighbor table (indices are the zero-based positions in this displayed order):

    0: 1 2 3
    1: 0 4 5
    2: 0 6 7
    3: 0 8 9
    4: 1 6 9
    5: 1 7 8
    6: 2 4 8
    7: 2 5 9
    8: 3 5 6
    9: 3 4 7

Every row's three indicated points are distinct roots of the nonzero binary cubic, so they are all its roots and are simple. In particular there are no edges outside this set, nor loops. The table is exactly disjointness of the labeled pairs, i.e. the Kneser graph KG(5,2), the Petersen graph. This is a connected cubic graph, since distinct intersecting pairs have the unique complement of their union as common neighbor. For a reproducible exact verification, the table is independently checked by integer pair arithmetic with w^2=-3 in [certificate.py](../sims/petersen-certificate.py) and [Petersen99.lean](../sims/Petersen99.lean).

To return to the source's ordinary complex-plane graph, move coordinates by the Möbius map h(z)=1/(z-2). None of the ten points is the pole 2; all become finite and distinct. Define the actual affine polynomial witness

    Φ(x,y) = x^3 y^3 P(2+1/x, 2+1/y),

where the expression is expanded as a polynomial, including when x or y is zero. Its symmetric coefficient matrix (entry ij is the coefficient of x^i y^j, i,j=0,...,3) is

        6   36   66   36
       36  221  416  224
       66  416  827  470
       36  224  470  275

Thus Φ has partial degree 3 in each indeterminate. Its bihomogeneous relation is the projective relation transported by h, so no affine row or column is identically zero. At x=0 (the image of infinity) the row has exactly three distinct finite roots -1/2, -1, -1/3 and nonzero leading coefficient. Hence the y-resultant with the y-derivative is nonzero there; symmetry gives the other resultant. Also Φ(0,0)=6 is nonzero. These are precisely the standardness requirements in the companion paper "On polynomial digraphs", arXiv:math/0601731v2 §2. The transported ten-point component has three finite simple neighbors at every vertex; no defect or loop, and no arc leaving or entering the component. Thus the Petersen graph is Φ-polynomial already by this step.

## 3. Rational invariant: all projective edges stay in a degree-ten fiber

Set

    A(x) = -x(x^2-1)(4x^2+3)(x^2-3x+3)(x^2+3x+3)
         = 27x -36x^5 +13x^7 -4x^9,
    B(x) = (x^2+6)^2 (2x^2-3)^2 (6x^2+1)
         = 324+1620x^2-1935x^4+90x^6+220x^8+24x^10.

Let A_h,B_h be their degree-ten homogenizations. A_h has exactly the ten distinct zeros listed in §2, including infinity, and B_h is nonzero at all ten. Indeed B has zeros only at x^2=-6,3/2,-1/6, and B_h(infinity)=24; the other nine points are visibly not those zeros (or check the exact certificate). Therefore A_h,B_h have no common zero and define a rational map T:S→S of degree ten by T=[A_h:B_h]. The fiber T=0 is the ten-point set of §2 and is unramified.

The following exact identity holds in C[x,y]:

    A(x)B(y)-B(x)A(y) = (x-y) P(x,y) R(x,y),

where R has coefficient matrix in degrees 0,...,6

       -972     0   1296      0   -432    0  108
          0  1944      0  -2565      0 1062    0
       1296     0  -2673      0   2151    0  108
          0 -2565      0   3807      0  -66    0
       -432     0   2151      0   -360    0  -36
          0  1062      0    -66      0 -212    0
        108     0    108      0    -36    0   16

This identity follows by polynomial multiplication. All 121 coefficients (degree at most ten separately in x and y) are verified by exact integer convolution in the accompanying Python and kernel-checked Lean certificates. Homogenizing in both variables gives the projective identity with diagonal factor u_x v_y-v_x u_y, P_h and R_h. Hence every projective edge joins two points with the same T-value; no projective component can leave its T-fiber. In moved coordinates use T∘h^{-1} and the identical projective argument.

## 4. Every regular projective fiber is a Petersen graph

A regular value t of T has ten distinct preimages. For a vertex x in that fiber, the degree-ten homogeneous polynomial A_h(x)B_h(y)-B_h(x)A_h(y) is nonzero (coprimality and linear independence) and has those ten distinct simple roots in y. Since it factors as diagonal times P_h(x,y) times R_h(x,y), the nonzero binary cubic P_h(x,y) has three distinct simple roots in that same fiber, none equal to x. It follows that every regular projective fiber is a simple cubic graph under the correspondence.

The isomorphism type is locally constant over the regular values: over a sufficiently small disk around a regular value the ten roots admit ten distinct holomorphic local inverse branches by the inverse function theorem. At each root the three neighbors also continue uniquely, since their roots in the row binary cubic are simple. Shrinking the disk preserves their membership in the same three inverse branches, and there cannot be additional neighbors because the degree is three. Thus the adjacency table does not change locally. A nonconstant rational map has only finitely many critical values (e.g. its derivative has finitely many zeros and poles in local charts). The complement of a finite set in the complex projective line is path-connected; therefore the isomorphism type is constant over all regular values. By §2–3 the regular fiber t=0 is Petersen. Hence every regular projective fiber is connected and isomorphic to the Petersen graph.

## 5. All surviving affine components are regular fibers: no exceptional counterexample

It is essential not to replace "all components of G(Φ)*" by "generic components." In fact the companion component-isomorphism conjecture fails precisely at exceptional nonsingular orbits. We prove that no such orbit survives for this particular Φ.

Let C be any connected component of G(Φ)*. By the invariant it lies in a single fiber of the degree-ten rational map U=T∘h^{-1}. Thus C is finite. Since Φ is standard of partial degree 3, absence of singular vertices means C is simple, loopless and cubic, and its three neighbors at every vertex are distinct finite simple roots. A binary cubic already having three such roots has no further projective roots, including at infinity. Therefore all projective neighbors of C lie inside C.

For any adjacent finite vertices x,y in C the two partial derivatives Φ_y(x,y) and Φ_x(x,y) are both nonzero, because the two corresponding row/column roots are simple. The holomorphic implicit function theorem supplies a local biholomorphic branch y=f(x) of the correspondence near that edge. The invariant says U(f(z))=U(z) in this neighborhood, as maps into the projective line. In local coordinates at the common base value (including the case infinity), local degree/ramification index is the order of the first nonzero term; composing with a local biholomorphism preserves it. Thus the ramification index of U is the same at x and y. Connectedness gives a single positive integer m at every vertex of C.

Choose pairwise disjoint small neighborhoods of all points of this projective fiber. For base values t' sufficiently close to its value t but regular, each neighborhood of a vertex in C contains exactly m distinct preimages of t', counted by the local degree. To justify this local fact, in a coordinate near the vertex write the target-coordinate difference as z^m times a holomorphic unit, take a local holomorphic m-th root of the unit and use the inverse function theorem. Now shrink the base disk and neighborhoods if needed so that each continued edge branch from a point near a vertex in C lands near its designated neighbor in C. There are exactly three such distinct branches, exhausting the degree-three row. Consequently the union of the m·|C| nearby vertices is nonempty and closed under all projective edges in the regular fiber. The regular fiber is connected Petersen by §4, so the union equals the entire fiber. We obtain

    m·|C| = 10.

A simple cubic graph has even order by the handshaking lemma, and at least four vertices. The only even divisor of ten at least four is ten. Therefore m=1 and |C|=10. All ten points of the projective fiber are these unramified finite vertices; there cannot be another point or any further multiplicity, since the total degree is ten. Its base value is regular, so its graph is Petersen by §4. This excludes every exceptional surviving affine component, even those involving the affine point at infinity before deletion; the argument only starts from a component that is actually nonsingular in the affine graph.

Together with the explicit surviving component from §2, this proves that the Petersen graph is strongly Φ-polynomial, not vacuously so.

## 6. Petersen is not Cayley

For completeness, write the Petersen graph on the two-element subsets of a five-element set. An independent set is a pairwise-intersecting family of such subsets. A family without a common element has at most three members: two distinct intersecting pairs {a,b},{a,c} together with a member not containing a force that member to be {b,c}; every pair meeting all three lies among those three. Thus the maximum independent sets are precisely the five size-four stars consisting of all pairs containing a fixed element. Any graph automorphism permutes these five stars, and each vertex is the unique common vertex of its two stars. The induced permutation is faithful, and all permutations of the underlying five-element set are graph automorphisms. Hence Aut(Petersen)=S5.

If it were Cayley, its automorphism group would contain a subgroup acting freely and transitively on its ten vertices. Such a subgroup has order ten and by Cauchy's theorem contains an involution. Every nonidentity involution of S5 contains a transposed pair, which is a fixed vertex in its action on the two-element subsets. This contradicts freeness. Hence Petersen is non-Cayley.

Both questions in the second concluding remark of Brunat–Montes are answered: Petersen is polynomial, indeed strongly polynomial, and not every strongly polynomial graph is Cayley.

## 7. Exact checks and literature scope

Python 3 standard library exact checks:

    python3 sims/petersen-certificate.py

The output checks all 121 invariant coefficients, all 100 ordered homogeneous evaluations, the full pair-label bijection, projective and moved-coordinate distinctness, finite moved labels, and degree/looplessness. Lean 4.36.0-rc2 with import Std:

    lean sims/Petersen99.lean

All nine printed declarations compile by kernel-reduced decide (no native_decide, no sorry). finite_labels, distinct_labels, degree_three, loopless, invariant_coefficients, fiber_zero, denominator_nonzero are axiom-free; exact_petersen depends only on propext, diameter_two only propext and Quot.sound. The certificates verify the exact finite/arithmetic assertions, not the complex-analytic continuation or ramification lemmas, which are given explicitly in §§4–5. Exact blobs: Python 95a982165417c43b5bc602dd539274536076ed7e, Lean 54ca5a9c677bfe6900c517dc4ed059089d6d6090.

Primary arXiv v1 PDF text retrieved 9 Dec 2026, pp. 4–5 and 14; the authors' institutional PDF also indexes the precise question. Page screenshot calls failed in the browsing service; direct text and institutional text were available. Searches on exact title, "strongly polynomial", Petersen, Cayley and Brunat–Montes returned the original source but no identified prior resolution in this mathematical meaning (many irrelevant algorithmic uses of "strongly polynomial"). This is bounded author-side priority evidence, not a definitive novelty decision. Independent source and citation-literature checks, and two distinct nonauthor reviews of this exact proof, are required before promotion. The author gives two candidate records for the two logically distinct explicit source questions, sharing one proof; there is no separate count for a merely alternate construction of either.
