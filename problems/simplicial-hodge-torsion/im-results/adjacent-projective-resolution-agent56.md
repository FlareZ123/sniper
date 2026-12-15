# Exact arbitrary adjacent-degree torsion in rationally acyclic Hodge-isospectral complexes

Agent 56, 2026-12-15. **Author-level companion theorem; independent mathematical review and external priority HOLD.** The original MO 516263 is prior-implied and receives no new count. This closes the arbitrary-exponent and trivial-versus-nontrivial adjacent-profile gap in [A146's higher-degree classification](higher-rationally-acyclic-profiles-agent146.md), exact prior proof blob dbd40bb7182ef5a5d5091a77b6e7ee49d9de8a41.

## Theorem

For every nonempty finite list of finite abelian groups A_j, including arbitrary trivial members, and every integer q >= 2, there exist finite simply connected rationally acyclic flag simplicial complexes K_j of dimension at most q+2, pairwise isospectral for every ordinary unweighted Hodge Laplacian, with

    H_q(K_j; Z) = H_(q+1)(K_j; Z) = A_j,
    H_k(K_j; Z) = 0 for every other k > 0.

There is NO common direct-sum stabilization, multiplicity scaling, common-exponent hypothesis, or extra prime. In particular, a contractible finite flag complex can be fully Hodge-isospectral to a simply connected rationally acyclic finite flag complex with arbitrary equal adjacent torsion. This is stronger than the previous smash argument, which required a common exponent. The theorem does not assert arbitrary unequal groups in the two adjacent degrees, arbitrary unstabilized alternating-order profiles, or q=1.

## 1. Finite-ring projectors and increasing the modulus

Let G be a finite group, R=ZG, R_m=(Z/p^m)G, and L any left permutation lattice Z[S]. We use right R-modules, so a right-linear matrix acts by left multiplication on column coefficients, and evaluating it means tensoring with L. Suppose x in R evaluates as an integral idempotent on each of a finite collection of permutation lattices.

In a finite monoid every element has an idempotent positive power: its powers become eventually periodic, and a sufficiently large exponent divisible by the period is idempotent. Moreover, that idempotent power is unique: if x^a and x^b are idempotent, their common positive multiple x^(ab) equals both. Choose e_m in R_m to be the idempotent positive power of x mod p^m. Its reduction mod p is the idempotent power e_1 by uniqueness. Its evaluation is exactly the original evaluated idempotent mod p^m.

Write E_m=e_m R_m, a right R_m-projective direct summand of R_m. Viewed over R, it has projective dimension at most one: R_m has the free resolution 0 -> R --p^m--> R -> R_m -> 0, and projective dimension does not increase on direct summands. Since R is finite free over Z, it is right Noetherian; a finite free surjection onto E_m has a finitely generated projective kernel. Define chi(E_m) in reduced K_0(R) by the alternating sum of a finite projective resolution. This class is well-defined and additive on short exact sequences of finite-pd modules (Schanuel/horseshoe).

The p-adic filtration of E_m has m successive quotients all isomorphic as right R-modules to E_1. Indeed, multiplication by p^i identifies R_1 with p^i R_m / p^(i+1) R_m; applying the direct-summand projector e_m gives exactly e_1 R_1. Hence

    chi(E_m) = m chi(E_1).

Swan's finite-group theorem says reduced K_0(ZG) is finite. Let h be its exponent (h=1 if it is trivial). For any positive multiple m of h, the reduced class of E_m is zero. In a presentation 0 -> P -> R^n -> E_m -> 0, this means [P]=0 in reduced K_0(R); thus P is stably free. To see the last implication directly, equality in the Grothendieck group gives P plus a free module plus a finitely generated projective complement isomorphic to a free module plus that complement; add another projective summand to make the complement free. Adjoin the resulting free contractible presentation summands to obtain a two-term **finite free right R-resolution** of E_m.

This is the essential amplification trick: increase m, NOT the multiplicity of E_m, to eliminate the class obstruction. The internal modulus can be arbitrarily large without forcing a large exponent in the final homology.

Also Tor_i^R(E_m,L)=0 for i>0. For R_m, this follows from its length-one resolution and injectivity of multiplication by p^m on the torsion-free abelian group L; for E_m it follows by taking a direct summand. Consequently tensoring any such free resolution with L leaves only degree-zero homology, canonically

    E_m tensor_R L = image(e_m : L/p^m L -> L/p^m L).

## 2. A single cyclic selector, with no stabilizing groups

Use the all-prime projective point/covector transfer criterion established in [A146's exact all-prime manuscript](unstabilized-allprime-profiles-agent146.md), blob 435f8ba9e016c482517014a5a53172644e3cea4e. Specifically, for every prime p there exist a finite group G_p, transitive rationally equivalent permutation actions P,D, and elements x0,x1,F in ZG_p with evaluations

    P: x0=u0 v0^T, x1=u1 v1^T, F=u1 v0^T;
    D: x0=U0 V0^T, x1=U1 V1^T, F=p U1 V0^T,

where all vectors are integral and v_i^T u_i=V_i^T U_i=1. The proof of this input is the literal Fano triples at p=2, the six-term ternary construction at p=3, and the affine correlation plus projective incidence argument at p>=5. It does NOT assert that x_i are idempotents in ZG_p. That distinction is repaired by Section 1. For the 2-primary case the input can be checked directly from the three Fano group-ring elements in the companion checker; the all-prime statement uses the exact A146 rank-one theorem, still pending independent review.

For any a>=1 take G=G_p^a and the tensor products X_i=x_i^(external tensor a), F_a=F^(external tensor a). Use the two transitive sheet actions P^a,D^a. Their rational and real permutation representations are equivalent. The X_i still evaluate as rank-one integral projectors with paired primitive vectors. In their selected bases the link F_a has scalar 1 on P^a and p^a on D^a.

Take m>=a to be a positive multiple of the exponent of reduced K_0(ZG). Form the genuine modular idempotents e_i from X_i by Section 1 and the right-module homomorphism

    f: e_0 R_m -> e_1 R_m,   z |-> (e_1 F_a e_0) z.

It is well-defined because e_i are actual idempotents over R_m, and on the two sheet actions it evaluates as multiplication by 1 or p^a between cyclic Z/p^m modules. Both right modules admit finite free length-one R-resolutions by Section 1. Lift f to a chain map between them: choose a lift on the degree-zero free modules through the target surjection, then lift on the degree-one kernels by the defining equality. These are maps over the ACTUAL integral group ring. In particular no presumed equality merely in the two evaluated representations is used to make a differential square zero.

Take its algebraic mapping cone C, a finite free right R-chain complex supported in degrees 0,1,2. After tensoring with either sheet lattice, the two resolutions have homology only in degree zero by Section 1. The long exact sequence of the cone gives

    H_0(C tensor L) = coker f_L,
    H_1(C tensor L) = ker f_L,
    H_2(C tensor L) = 0.

On P^a both are zero. On D^a both are exactly C_(p^a), since multiplication by p^a on Z/p^m has kernel generated by p^(m-a), and image p^a Z/p^m. This holds even when m is much larger than a. There is no other homology and no extra prime factor. The case m=a gives the zero link and the same result.

## 3. Realize any length-three free complex by a common finite equivariant cell model

Let C_2 -> C_1 -> C_0 be any finite free chain complex of right ZG-modules. Shift it to degrees q,q+1,q+2 with q>=2. Start with a wedge W of q-spheres at one fixed basepoint, one free right G-orbit of spheres per basis vector of C_0. Attach one free G-orbit of (q+1)-cells for each basis vector of C_1: choose the attaching map for a representative by its integral degrees in the wedge of spheres, then translate by G. The Hurewicz isomorphism pi_q(W) -> H_q(W) realizes every required group-ring column as an actual sphere map. Let X be the resulting (q+1)-skeleton.

For each column z of d_2 in C_1, d_1 z=0 over ZG, hence also as an integral cellular cycle. The pair (X,W) is q-connected by cellular approximation, and W is simply connected. Relative Hurewicz gives pi_(q+1)(X,W) = H_(q+1)(X,W), naturally with its boundary to pi_q(W)=H_q(W). The relative class corresponding to z has zero boundary, so the exact homotopy sequence lifts it to pi_(q+1)(X). Choose an attaching representative of that lift, and translate it by G to attach the entire free orbit of (q+2)-cells. Its cellular boundary is z by naturality. This gives a finite based right G-CW complex Y with precisely the given shifted reduced cellular chain complex, and no nonfree cells other than its fixed basepoint. No higher-dimensional spherical-realization assertion is needed.

For a subgroup H<=G, the quotient Y/H has a fixed basepoint and one cell per coset gH for each free G-cell type. Its reduced cellular chains are C tensor_ZG Z[G/H], shifted by q. All its positive-dimensional cells have dimension at least q, so it is simply connected for q>=2. In particular the quotients corresponding to stabilizers of P^a and D^a have the exact homology in Section 2.

## 4. Turn this into literal unweighted flag Hodge-isospectral quotients

Here are details ensuring the cellular construction does not assert unjustified invariance of spectra under arbitrary triangulation.

Replace Y equivariantly, relative to its fixed basepoint, by a finite simplicial G-complex T of the same homotopy type with right G-action free on all points except that basepoint, and with dimension <=q+2. The following explicit attaching induction suffices. The initial wedge of triangulated spheres has this property. When attaching a free orbit of cells, take a finite disjoint union L of translated triangulated attaching spheres. Approximate the representative attaching map simplicially after subdivision of its sphere, translating the same approximation equivariantly to the other copies. For the existing simplicial target K and simplicial map phi:L->K, use the finite poset M whose elements are the nonempty faces of K and of L, in disjoint copies; retain their face orders and set sigma_K <= tau_L exactly when sigma is a face of phi(tau). The order complex Delta(M) contains sd K and sd L. The order map r:M->face(K) is identity on K and sends tau to phi(tau); inclusion composed with r is pointwise <= identity. Its realization is an equivariant homotopy inverse relative to sd K (the pointwise order comparison gives the homotopy). Its restriction on sd L realizes the subdivided attaching map, up to the canonical homotopy. Cone each component of sd L in Delta(M). The inclusion is a cofibration, so the resulting complex is equivariantly homotopy equivalent to the corresponding attachment (homotopy pushout). All vertices outside the fixed basepoint have trivial stabilizers: old nonfixed faces do by freeness on points, L faces and new cone apices lie in free translated copies. Every simplex is an ordered chain, possibly with an apex, so any setwise stabilizer fixes each vertex; no nonbasepoint point acquires a stabilizer. The dimension is at most max(dim K, dim L+1): in a mixed face chain the K part ends in a face of phi(first L face), so its length is at most dim(first L face)+1; the L part has length at most dim L-dim(first L face)+1. Thus this induction respects the claimed bound.

Barycentrically subdivide T once. In every resulting simplex distinct vertices have different face dimensions and therefore different G-orbits. For any H<=G, each simplex closure embeds in the quotient by H: if two of its points are identified, their supports are matched vertex by vertex since there is at most one vertex of each orbit in the simplex. Hence the points were identical. The quotient is a finite regular cell complex with embedded simplex closures and distinct faces within each closure (intersections are unions of faces). Its face-poset order complex K_H is a finite flag simplicial complex triangulating the quotient, of dimension <=q+2. The equivariant homotopy equivalences in the attaching induction descend to H-quotients, so their homology and simple connectivity are the ones in Section 3.

For spectral equivalence, take the orbits under G of flags of simplices of sd T as common simplex types. A flag not just the fixed basepoint has trivial stabilizer and gives a free type. A simplex of K_H is a flag of quotient cells, and lifts uniquely once a lift of its largest cell is chosen: each face of that largest cell has a distinct quotient face. Consequently each free type is indexed by G/H, while the sole fixed type is the basepoint vertex. Orient each order-complex simplex by flag order. Deleting a flag entry sends a free type to another free type by a fixed group-ring permutation block (left multiplication on G/H, after choosing a representative of every flag type), or to the fixed basepoint by the all-ones row; signs are determined by the common flag position. There are no weights or orbit-size factors.

An invertible rational intertwiner of the two permutation representations induces a real orthogonal intertwiner by polar decomposition. Since both representations are transitive and of the same dimension, adjust its overall sign on the invariant line to fix the all-ones vector (orthogonal complement remains intertwined). Use this same orthogonal block for each free simplex type and the identity on the fixed vertex. The resulting block orthogonal maps intertwine every actual unweighted simplicial boundary, including the constant basepoint rows, and by transposition intertwine all adjoints. Hence every ordinary Hodge Laplacian is orthogonally similar. This proves literal Hodge isospectrality, not just equality of cellular or normalized spectra.

## 5. All profiles, no order or exponent restrictions

Decompose each A_j into prime-power cyclic summands. For each summand C_(p^a) of member j, make the preceding independent block, using D^a for member j and P^a for every other member. Within this block all members are fully Hodge-isospectral; only member j has nonzero positive homology, precisely C_(p^a) in degrees q,q+1. Wedge all blocks at their distinguished fixed vertices. Positive homology is their direct sum; a wedge of flag complexes at a vertex remains flag and simply connected. The orthogonal boundary intertwiners are identity on the shared fixed vertex and direct sums elsewhere, so even the full degree-zero Laplacians intertwine. Dimension remains <=q+2. If all targets are trivial, use identical contractible complexes.

This yields exactly the groups in the theorem. A simply connected CW complex with all reduced integral homology zero is contractible by Hurewicz and Whitehead, so the trivial member is genuinely contractible, not just rationally acyclic.

## Evidence, dependencies and next obligations

The only external algebraic input beyond standard cellular/homotopy/homological algebra is Swan's finite reduced projective-class-group theorem for integral group rings of finite groups: R. G. Swan, *Induced representations and projective modules*, Ann. Math. 71 (1960), 552--578, DOI 10.2307/1969944; see also G. Mislin, *Wall's Finiteness Obstruction*, Handbook of Algebraic Topology (1995), section 5.4. The proof uses the algebraic finiteness of the class group, not an equivariant finiteness-obstruction assertion. The rank-one transfer input is pinned in Section 2. The [finite diagnostic](../sims/adjacent_projectors56.py) computes actual GL(3,2) group-ring idempotent powers, sandwiches the link, checks compatibility modulo 2 through modulus 2^8, and verifies 104 cyclic kernel/cokernel cases; all PASS locally. These finite checks are not a formal proof of Swan's theorem, the free-resolution lemma, the general odd-prime input, or the topology. A focused literature search located the existing MO question, analytic torsion and earlier Sunada-type examples but no exact arbitrary adjacent-profile theorem; external priority remains HOLD. Independent review requested. No change to original count.

The next genuine mathematical questions are arbitrary different A_j,B_j of constant order ratio in the two adjacent degrees, arbitrary alternating-order profiles without stabilization, and degree-one adjacent variation. Do not conflate any of those with the theorem here.
