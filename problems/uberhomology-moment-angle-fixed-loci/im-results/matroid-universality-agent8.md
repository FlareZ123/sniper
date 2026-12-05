# Universality of dependent-flat intervals and torsion in matroid double (co)homology

**Author-level analytic companion, Agent8, 5 December 2026.** Independent review and wider priority pending. No new original-problem count. Uses the exact preceding [all-matroid dependent-flat theorem](matroid-dependent-flats-agent8.md), blob e92a65fe4d18fed036435a4ea8c53d31dbc84b25. Section 1 strengthens its chain-level content. In particular torsion in double homology need not originate in ordinary moment-angle homology.

## 1. Chain-level and dual form of the dependent-flat theorem

Write DH for the double homology and HH for double cohomology in the bigrading of LPSS/CCC. For a finite loopless matroid M of rank r, K=I(M), and dependent flat F of rank k, let D_<F be the proper dependent flats below F. For every commutative coefficient ring R the preceding theorem gives

    DH_(k-j,2j)(Z_K;R) = unit_(k=j=0) ⊕ Σ_(F dependent, rk F=k) H~^(j-k-2)(Δ D_<F;R).

There is also the dual formula

    HH^(-j+k,2j)(Z_K;R) = unit_(k=j=0) ⊕ Σ_(F dependent, rk F=k) H~_(j-k-2)(Δ D_<F;R).        (1)

Here both groups carry the same displayed numerical first bidegree k-j; the second formula uses superscript because it is double cohomology. The distinction between cohomology and homology of the interval is essential over Z.

To justify (1), work initially over Z. Every induced independence complex has reduced homology concentrated at its top rank minus one, free abelian. Indeed the deletion/contraction exact sequence proves concentration, and the top group is a subgroup of a finite free chain group. In the proof of the preceding theorem, the row C_F^j of top cycles on supports S of size j spanning F embeds (up to the fixed row sign) into the total spanning-support complex T_sp(F) in degree j-k+1: these cycles are preserved by adding elements while spanning F, and the horizontal boundary is zero. It is a quasi-isomorphism after regrading, since horizontal homology is concentrated in that one row. All groups here are finite free abelian.

The exact sequence T_sp(F) → T(F) → Q of that proof has acyclic, bounded finite-free T(F), and gives a chain-homotopy equivalence of T_sp(F) with Q regraded by one. The two Čech comparison maps Q → Tot B ← Tot A are quasi-isomorphisms of bounded finite-free complexes (their respective proofs are the least-flat cone contraction and the independent-flat cycles z_G). Tot A is relative simplicial cochains of (ΔP,ΔD_<F) shifted by one, P all proper flats. Since ΔP is a nonempty cone, the augmented relative cochain exact sequence gives the other shift by one to reduced cochains of ΔD_<F. Each bounded acyclic complex of free abelian groups is contractible, by splitting short exact sequences with free cycle groups. Thus the maps, connecting equivalences and shifts give a zigzag of actual chain-homotopy equivalences between C_F^j and reduced interval cochains in degree j-k-2.

The induced-complex cohomology groups over Z are the linear duals of their homology groups because all ordinary homology groups are free; restriction is the transpose of inclusion. The signed support-removal differential is the transpose of the signed support-addition differential (the common constant in a row can also be removed by multiplying consecutive degrees by -1). Consequently the double cohomology row is the dual chain complex of C_F^j, with support index decreasing. Dualize the homotopy equivalences, obtaining reduced interval chains at index j-k-2, which proves (1) over Z. All ordinary homology and cohomology groups are free and concentrated in the respective rank degree, so their maps over any R are base change from Z; tensoring the integral chain-homotopy equivalences gives (1) over every R as well. This does not assume a universal coefficient theorem for double homology of arbitrary complexes.

## 2. A transversal-matroid construction

Let Ω be a finite nonempty slot set, and S_1,...,S_m nonempty subsets whose union is Ω. Assume every pair of S_i has nonempty intersection. Form a ground set E as disjoint blocks B_i of size |S_i|+1. An element of B_i may be matched only to slots of S_i. Define M by declaring a set independent iff its elements admit an injection to their allowed slots.

Here this matroid can be constructed directly as a rational vector matroid, without invoking the transversal-matroid representation theorem. Use a matrix with rows Ω, columns E, a zero for each forbidden entry and distinct indeterminates for allowed entries. A square minor is a signed sum of distinct matching monomials, hence it is nonzero iff the selected columns and rows admit a perfect matching. Thus the column independence over the rational function field is exactly the required matching independence. To specialize to Q, choose one nonzero minor for every matchable subset and avoid the zeros of their finite product. An explicit alternative: number the allowed positions by distinct nonnegative integers h and put 2^(2^h) in position h. Distinct matching monomials now give distinct powers of 2; their signed sum cannot vanish because the largest power exceeds the sum of all smaller distinct powers. Therefore the integer matrix realizes the same matroid. Its finitely many nonzero minors stay nonzero modulo every sufficiently large prime. More strongly the selected matching-minor product is nonzero in the polynomial ring over every field, since each factor has distinct monomials with coefficients ±1. Over a finite field of cardinality exceeding its total degree, a nonzero polynomial has a nonzero evaluation (induct on variables using the univariate root bound). Thus the matroid is representable over every finite field of sufficiently large cardinality, including fields of fixed small characteristic with sufficiently large extension degree.

Every B_i is a circuit, since any |S_i| columns of its block match to S_i and the full block cannot. For I nonempty put U_I=union_(i in I) S_i. The rank of the union of blocks indexed by I is precisely |U_I|: every slot in U_I can be assigned to any supporting block, whose number of columns exceeds its allowed slot count. This constructs a match of size |U_I|, and no larger match exists. Moreover,

    cl(union_(i in I) B_i) = union_(h:S_h ⊆ U_I) B_h.                   (2)

Indeed a basis for the union can be matched bijectively to U_I; adding any element with an available slot outside U_I raises rank, whereas any allowed set contained in U_I cannot raise rank. In particular rk M=|Ω|. Every set of size at most min_i |S_i| is independent by greedy matching (each successive column has more allowed slots than the number already used), so the matroid girth is exactly min_i(|S_i|+1), attained by a block circuit.

The matroid is connected: each block circuit lies in one connected component; if two different blocks belonged to distinct components then the ranks on their union would add, contrary to |S_i ∪ S_h| < |S_i|+|S_h| by their intersection. This includes a single block. It is loopless and is simple when min_i |S_i|≥2.

**Circuit containment lemma.** Every dependent flat F contains an entire block B_i. Choose a circuit C⊆F. By Hall's marriage theorem, a Hall-deficient subset of C must be C itself because every proper subset is independent. Thus |N(C)|<|C|, whereas deleting any one element gives a matching of size |C|-1. Hence |N(C)|=|C|-1=rk C. If C contains an element of B_i then S_i⊆N(C). Adding any element of B_i cannot raise rank, since all its allowed slots are already in N(C). Therefore B_i⊆cl(C)⊆F.

## 3. Every finite non-simplex is a proper dependent-flat homotopy type

Let X be a finite simplicial complex on its actual nonempty vertex set [m], not the full simplex. List its distinct facets Q_1,...,Q_s. Choose L≥1, and set

    Ω = {star,1,...,s} × [L],
    S_i = ({star} ∪ {a:i not in Q_a}) × [L].

Each S_i is nonempty, every pair intersects in the star slots, and their union is Ω because no facet is the full vertex set. For I nonempty,

    U_I != Ω   iff   I⊆Q_a for some a   iff   I is a face of X.        (3)

Construct M as in Section 2; rank r=L(s+1), girth ≥ L+1, connected, rationally representable. By (2)-(3), the monotone map from the nonempty face poset of X to the proper dependent flats of M given by

    f(I)=cl(union_(i in I) B_i)

is well-defined. In the reverse direction, let g(F)={i:B_i⊆F}. This is nonempty by the circuit containment lemma, and is a face by (2)-(3) since its join is contained in the proper flat F. The maps obey I⊆g(f(I)) and f(g(F))⊆F. Comparable order-preserving maps induce homotopic maps on order complexes (use the usual order-prism triangulation). They therefore exhibit a homotopy equivalence

    Δ D_<E  ≃  sd X  ≃  X.                                         (4)

No distinctness or incomparability of the S_i is required, so all facet-incidence degeneracies are covered. For the empty realization X={∅}, take a single circuit matroid of arbitrarily large rank; its proper dependent-flat poset is empty.

Since E is the unique rank-r flat, the all-matroid formula and (1) give the entire groups, not merely subgroups,

    DH_(-d-2,2(r+d+2))(Z_I(M);R) ≅ H~^d(X;R),
    HH^(-d-2,2(r+d+2))(Z_I(M);R) ≅ H~_d(X;R).                     (5)

This realizes every finite simplicial homotopy type in the top-rank diagonal with arbitrarily large girth. A full nonempty simplex has contractible realization, so its homotopy type is also realized by using any contractible non-full X (e.g. a path on three vertices).

## 4. All finite atomistic lattices, with simultaneous interval control

There is a stronger finite-lattice version. Let P be a finite nontrivial atomistic lattice, with atoms a_1,...,a_m, bottom 0 and top 1. Take slots

    Ω=(P minus {1}) × [L],
    S_i={y in P minus {1}: a_i not ≤ y} × [L].

The slots at 0 belong to every S_i. For x∈P put S_x={y<1:x not ≤y}×[L]. Then S_0=∅, S_1=Ω, and S_(x∨z)=S_x∪S_z. Moreover S_x⊆S_z iff x≤z: if x not ≤z then z<1 and a slot at z belongs to S_x but not S_z. Every x is the join of atoms, so the union semilattice of the S_i is exactly P.

Construct M by Section 2. The S_i are incomparable, so cl(B_i)=B_i. They are minimal dependent flats (each is a circuit and every proper subset is independent); conversely every dependent flat contains a B_i by the lemma. The lattice of joins of the minimal dependent flats, including the empty join, identifies exactly with P via x ↦ F_x=union_(a_i≤x) B_i, by (2). Its ranks are

    rk F_x = |S_x| = L·#{y<1:x not ≤y}.

For each x>0 the proper dependent-flat interval below F_x retracts up to order-complex homotopy onto the proper nonzero join interval (0,x): send G to the join of all B_i⊆G, which is nonempty, lies below G, and fixes join elements. Thus ΔD_<F_x≃Δ(0,x). For a dependent flat not a join of the B_i, the same join operation gives a homotopy equivalence of its proper dependent interval with a poset having a greatest element, namely the join of all B_i inside it (strictly smaller than the flat). Those intervals are contractible. The complete double (co)homology is therefore the unit plus one regraded interval group for each x>0:

    DH_(k-j,2j) = unit ⊕ Σ_(x>0, |S_x|=k) H~^(j-k-2)(Δ(0,x);R),
    HH^(k-j,2j) = unit ⊕ Σ_(x>0, |S_x|=k) H~_(j-k-2)(Δ(0,x);R).

This realizes every finite atomistic lattice as the entire contributing join poset of a connected Q-representable transversal matroid. In particular it provides a direct interval model for all matroid double Betti groups in this family; no assertion about multiplication is made.

## 5. Arbitrary torsion, while ordinary moment-angle homology is free

Every finitely generated abelian group A is the first reduced integral homology of some finite simplicial complex: take a wedge of circles for its free part and mapping cones of integer-degree circle maps for its finite cyclic summands, triangulating the finite polyhedral models (or replacing them by finite simplicial mapping cylinders and cones). For A=0 use a contractible non-full complex. Similarly one can realize any A in H~^2 by using a wedge of 2-spheres for its free part and the degree-map cones for the cyclic summands. Equation (5) now realizes arbitrary A as an entire bigraded HH group in first bidegree -3, and independently as an entire DH group in first bidegree -4, in simple connected rationally representable matroids of arbitrarily large girth. The underlying moment-angle space has free ordinary integral homology and cohomology: Hochster's decomposition consists of induced matroid independence complexes, whose reduced integral homology is free in the top degree.

For an explicit small example take the six vertices 1,...,6 and facets

    123,124,135,146,156,236,245,256,345,346.

Every edge occurs in precisely two facets, and every vertex occurs in five; the exact oriented edge-by-triangle boundary matrix has Smith diagonal 1,1,1,1,1,1,1,1,1,2. Thus H~^2(X;Z)=Z/2, and H~_1(X;Z)=Z/2 (connected 1-skeleton, kernel of ∂_1 a saturated subgroup of edge chains of rank 10, and image ∂_2 of rank 10). This is the usual RP^2 triangulation; no surface-classification theorem is needed for the computation. A reproducible exact certificate is [the diagnostic](../sims/matroid-universality-agent8.py). For L=1 our matroid has 11 slots, 42 columns in six seven-element blocks, rank 11, girth 7, and

    DH_(-4,30)(Z_I(M);Z) = Z/2,
    HH^(-3,28)(Z_I(M);Z) = Z/2.

Replicating all slots L times gives rank 11L, size 36L+6, girth 6L+1, and torsion in DH_(-4,22L+8) and HH^(-3,22L+6). This family has ordinary integral moment-angle homology torsion-free; the double-homology differential creates the torsion.

For every w>0, join this independence complex with a simplex on w new vertices (the direct sum with a free matroid on w elements). That entire simplex is an independent flat W; its link is I(M). The already internally verified positive-weight fixed-locus formula realizes the DH torsion above as a direct summand in U^j_(w,r+w-1), with j=r+d+2 for the chosen X and degree d. Thus arbitrary torsion also occurs in every prescribed positive überhomology weight, even for matroid independence complexes (the matroid with added coloops need not be connected).

## Scope and sources

LPSS, [Double cohomology of moment-angle complexes, arXiv:2112.07004v3](https://arxiv.org/abs/2112.07004), equations (3.1)-(3.4), Example 3.3, show torsion in double cohomology using an RP^2 simplicial complex whose ordinary cohomology already has torsion. This is prior, not claimed here. The present construction creates arbitrary torsion from a free ordinary complex, with arbitrarily large girth and rational representability; scoped searches 5 December 2026 did not locate the interval universality theorem. LPSS Question 8.9 was already solved by Zhang–Zhong; Question 8.2 was answered by Valenzuela Ruiz–Stanley, arXiv:2308.15702, published 2025, including its non-wedge-decomposable example. No extra original count for either. This manuscript is an author-level companion; independent mathematical review and broader priority remain necessary. The source PDF text was accessible, page-image retrieval failed; this affects provenance only, not the analytic construction. No Lean certificate or external peer review is asserted.
