# All derived-line groups: completion at p=2 and full orbit-order tables

A144, 2026-12-13. Author-level extension of [the derived-line theorem](derived-line-autoprojectivity-agent144.md) and [A58's all-extraspecial theorem](../results/extraspecial-all-types-agent58.md). Together they now classify the **entire orbit poset**, both group-automorphism and subgroup-lattice automorphism versions, for every prime p and every finite p-group with D=G' of order p and G^p≤D. No claim to solve unrestricted finite-group classification; independent review and external priority pending.

## 1. Complete missing 2-group family

Let p=2, V=G/D, β the alternating commutator form and q:V→F2 the square form, with polar form β. D is central and Φ(G)=D. Let rank β=2N, radical dimension d. If q vanishes on rad β, choosing basis lifts of a symplectic complement and of rad β shows G=E×C_2^d with E extraspecial: all radical lifts are central involutions, and the symplectic complement generates an extraspecial group. The previous theorem covers this case, including equality of the two orbit actions.

Suppose q is nonzero on rad β. Let R0=rad β∩ker q, dim R0=m=d−1, and choose z0 in rad β with q(z0)=1. Then V=S⊕F2 z0⊕R0 with S symplectic of dimension 2N. By adding z0 to suitable members of a symplectic basis we may take q|S hyperbolic, since β unaffected and q toggled. The basis lifts generate extraspecial plus-type E together with D; a lift z of z0 is central order four with z² generating D. Thus G is the central product of E and C4, times C_2^m. This also shows that either sign of E before central multiplication gives the same resulting type.

The induced group of automorphisms on V is exactly the isometry group of q: the basis presentation with squares and commutators in D proves all such maps lift (collect words to at most 2^(dim V+1) elements). All central D-shifts of basis lifts also lift. On S an isometry is any A∈Sp(S) lifted as
g(s)=As+(q_S(As)+q_S(s))z0+f(s),
with f:S→R0 arbitrary linear; on z0 take g(z0)=z0+b for arbitrary b∈R0, and on R0 any B∈GL(R0). This follows from preservation of radical and q, and conversely each displayed map preserves q and is invertible. The difference of the two q_S terms is linear because their polar forms agree.

A subgroup containing D is an inverse image of L≤V. A subgroup avoiding D projects injectively onto a totally singular L (q|L=0), and all complements to D in its elementary abelian inverse image are related by central D-shifts. Let ε indicate containment of D. Normalize j=dim(L∩R0) and remove the graph of L modulo R0 using all shears from S⊕F2 z0 into R0. Thus j ranges independently over 0..m. The remaining M≤S⊕F2 z0 has two forms, with ζ=1 or 0 according as it contains z0 or not.

* ζ=1: M is inverse image of U≤S, classified by symplectic type (r,s) (polar rank 2r, radical dimension s), t=r+s≤N. There are (N+1)(N+2)/2 types. These require ε=1.
* ζ=0: M is graph of a linear functional on U≤S. On this graph the quadratic form is q_S|U plus that functional, so every quadratic refinement of β|U occurs. The complete intrinsic types are (r,s,σ), σ=+ or − if quadratic form vanishes on the radical, recording the sign of its nondegenerate part, or σ=R if it is nonzero on the radical. Feasible r,s≥0, r+s≤N; plus always, minus if r≥1, R if s≥1. No ambient sign restriction since the graph functional can change it. To verify transitivity, any two such abstract forms of the same type are isometric: split nondegenerate pairs; for sign types match equal-sign quadratic bases and radical bases; for R type use a nonsingular radical vector to adjust every nondegenerate basis vector's q-value and match radicals respecting q. This isometry is in particular an alternating-subspace isometry, extends to Sp(S) by completing symplectic bases, and the lifted map g takes one graph to the other because its defining q-values agree.

For ε=0, only ζ=0 and r=0, σ=+ allowed (N+1 choices of s). For ε=1 there are (N+1)(N+2)/2 choices at ζ=1, and at ζ=0 another (N+1)(N+2)/2 plus types, N(N+1)/2 minus types, N(N+1)/2 R types. Hence **AutCl has (m+1)(N+1)(2N+3) elements**.

It is not a lattice for any N≥1. Choose a hyperbolic pair e,f in S. In V consider lines <e>, <z0+e> with distinct inverse images A,B of order four, elementary abelian and cyclic respectively. Two common upper bounds have order eight: inverse images of <e,z0> and <e,z0+f>. First abelian, second nonabelian. Both contain A and an image of B: in second, interchange e,f by symplectic isometry preserving q_S, fixing z0. Any join has order eight and must equal both distinct upper classes, impossible.

## 2. Equality of AutCl and P' for this 2-group family

D is intrinsic as meet of coatoms. Z0=Ω1(Z(G)) (the subgroup of central elements of order dividing two) is intrinsic as join of atoms whose join with every atom has rank at most two: any noncentral involution projects to a nonradical singular vector v, and there is w pairing 1 with v that can be made singular by adding z0, so lifts of v,w generate order eight. Central involutions pass.

The **full center Z(G)** is also intrinsic although it has exponent four. A cyclic order-four subgroup C is characterized by rank two and a single atom. It is central iff for every atom A not contained in C the subgroup C∨A has exactly three atoms. Indeed if central then C∨A≅C4×C2. If noncentral, choose a singular vector pairing 1 with its generator (again toggle by z0); the corresponding involution conjugates the order-four generator to its inverse, and their join is dihedral of order eight, having five atoms. Since all central elements have order at most four, the join of Z0 and all qualifying cyclic subgroups is exactly Z(G).

For H, the following labels are therefore intrinsic: ε=rank(H∩D), j=rank(H∩Z0)−ε, ζ=1 iff H∩Z not contained in Z0, a=rank H−rank(H∩Z)=dim U. If ζ=1, every projection v∈U has an involution lift in H (multiply any lift by a central order-four element of H to toggle its square). The largest rank b of an elementary abelian subgroup of H is rank(H∩Z0)+t. Upper bound: project such subgroup to an isotropic subspace of U, kernel inside H∩Z0. Lower bound: choose involution lifts of a maximal isotropic subspace basis; they commute pairwise, and include H∩Z0. The value b is intrinsic: an elementary abelian subgroup is characterized as generated by atoms and every two of its atoms having join-rank at most two. Hence t=b−rank(H∩Z0), r=a−t, s=t−r.

If ζ=0, R=H∩Z elementary abelian. q on U is well-defined by the square of a lift in H. Every singular projected vector has exactly |R| lifts of square one, nonsingular none. Thus the number of zeros including zero is (1+number of atoms of H)/|R|, intrinsic. If ε=0, U totally singular and dimension sufficient. Otherwise twice this count minus 2^a is ±2^(a−r) for σ=+/−, and zero for σ=R. This follows by splitting a nondegenerate part and the radical, multiplying their sign sums. Thus sign and r recovered in nonzero case. For σ=R, maximum totally singular dimension equals r+s−1=a−r−1: take an isotropic r-space in nondegenerate part, make each basis vector singular by adjusting a nonsingular radical vector, and add the radical's singular hyperplane; upper bound by projecting to the polar nondegenerate quotient. That dimension is b−rank R, intrinsic by the preceding elementary-abelian test. Thus r and s recovered. These are all orbit labels in §1, so no additional merging by any subgroup-lattice automorphism, and the orders coincide. Combining previous theorem, this equality holds for all 2-groups with |G'|=2, G²≤G'.

## 3. Complete quadratic embedding criterion

This also fills the previously missing orbit comparabilities in the extraspecial 2-group types. Let source quadratic space over F2 have type (r,s,σ), target (R,S,τ), where polar rank 2r/2R, radical dim s/S, sign types ± have quadratic zero on radical, R-tag has nonzero there. Assume legitimate types (minus requires positive polar half-rank; R-tag positive radical dimension).

An injective isometry exists exactly under the following table (right sides compare natural numbers, max expressions use ordinary signed differences before max):

| Source σ | Target τ | Condition |
|---|---|---|
| ± | ± | r+max(0,s−S)+[σ≠τ] ≤ R |
| R-tag | ± | r+max(1,s−S) ≤ R |
| ± | R-tag | r+max(0,s−S+1) ≤ R |
| R-tag | R-tag | r+max(0,s−S) ≤ R |

Proof: split target into nondegenerate part N' and radical Rad'. Kernel K of projection of an embedded source into N' lies in its polar radical, dim k≤s. Projection has rank 2r and radical dimension s−k. If q vanishes on Rad', K must be singular; for source sign type k≤min(s,S), for source R-tag k≤min(s−1,S). Projection is a quadratic isometry of source/K into N'. A58's quadratic feasibility in nondegenerate sign-τ ambient says r+s−k+[σ≠τ]≤R for sign type, r+s−k≤R for R-tag. Maximize k; these are the first two conditions. Sufficiency choose such K, embed quotient in N', and extend any injection of K into Rad' linearly to map whole source to Rad'; adding this component preserves q and yields injective isometry.

If q nonzero on Rad', only polar form needs preservation by projection into N': any quadratic discrepancy can be absorbed by a linear map into Rad' with prescribed q-values (q linear there and surjective). Source sign type permits k≤min(s,S−1); source R-tag permits k≤min(s,S) by choosing K and its injection with both q restrictions nonzero if k>0. Choose maximal k, embed polar source/K into N' (symplectic feasibility r+s−k≤R). The difference q_source−q_N'∘projection is linear and agrees on K with q of the chosen injection to Rad'. Extend that injection to whole source matching the linear discrepancy, using a nonsingular radical vector on complementary basis vectors. This proves sufficiency and the last two conditions; kernel dimension and projection feasibility also give necessity.

**Full 2-group orders.** In q|rad β=0 case (extraspecial × elementary), require j≤j', ε≤ε' and precisely this quadratic embedding test between projected types. For ζ=0 in central-power case the same test applies to graph types if ζ'=0. If ζ=1 then ζ'=1 necessary (ambient nonsingular radical vector cannot be removed). For any source ζ and target ζ'=1, symplectic embedding r≤R, r+s≤R+S suffices, since target contains all graph lifts of its symplectic projection. No further conditions. Proof: labels classify actual ambient orbits; an isometric embedded subspace has the source type, hence can be mapped to by ambient isometry, and radical shears align j-coordinate subspaces. For groups avoiding D, central shifts align complements when target also avoids D; otherwise full preimage contains them. This gives every comparison, not just comparable ranks.

## 4. Complete odd exponent-p² pointed symplectic order

For ℓ≠0 vanishing on rad β, prior theorem reduces to extraspecial E and independent elementary factor j. A58 classifies subspaces U of symplectic space by type (r,s), t=r+s, and relation to distinguished nonzero e, ℓ=β(e,·):
A: e∈rad U; B: e∈U nonradical;
C: e∉U, β(e,U)=0;
D: e∉U, β(e,U) nonzero but zero on rad U;
E: β(e,rad U) nonzero.
A/E require s≥1; B/D r≥1; C/D t<N. Here D-tag is not the central commutator D. The induced group fixes e; symplectic maps alone act transitively on each tag. Source rank-half/max-isotropic pair r,t and target R,T must satisfy r≤R,t≤T. Additional tests, rows source tag, columns target tag (Y=no extra test, dash=impossible, r=requires r<R, t=requires t<T):

| | A | B | C | D | E |
|---|---|---|---|---|---|
| A | Y | r | — | — | — |
| B | — | Y | — | — | — |
| C | t | r and t | Y | r | t |
| D | — | t | — | Y | t |
| E | — | r | — | r | Y |

Proof if target contains e: when target A, e radical so a marked radical source A embeds exactly by symplectic feasibility, choosing e among radical coordinates. When target B, a marked nonradical source B embeds by choosing a full pair containing e; radical source A must lie in e-perp in target, which has rank-half R−1 and max-isotropic T, and can choose e in its radical. Thus extra r<R for A into B. For outside source C,D,E adjoin e. The augmented type is (r,t+1) with e radical for C, (r,t+1) with e nonradical for D, (r+1,t) with e nonradical for E. Apply just-proved marked tests; inclusion of source follows by restricting the augmented map. Each marked embedding extends to ambient symplectic map fixing e by adapted basis extension.

If target excludes e, source must exclude it. On target let f=β(e,·), radical R0' (dimension T−R). If target C then f=0, only source C fits. If target D then f represented by a nonzero vector in nondegenerate part; ker f has half-rank R−1, max isotropic T. Source C must fit ker f. Source D can choose a full pair in nondegenerate part on which f nonzero, choose remaining pairs/isotropic directions by feasibility, with radical killed by f; thus no extra test. Source E needs a radical vector with nonzero f; its projection is nonzero, and orthogonality to that vector forces r<R. Conversely choose such a vector, use its perp (rank-half R−1, max isotropic T) and select it as source radical vector. If target E, f nonzero on target radical; normalize f=0 on nondegenerate part by shears into radical. Source C must fit ker f, half-rank R, max isotropic T−1. For D, source radical in ker f also forces t<T: when t=T, the required intersection with target radical has dimension at least t−R=T−R, hence includes whole target radical. Conversely choose kernel-compatible radical and nondegenerate source pairs, adjust one pair member by a target radical with f nonzero (preserving form); gives D. For E choose source radical intersection containing a target radical vector with f nonzero, dimension k=max(1,s−(R−r))≤min(s,T−R), possible by baseline tests and s≥1; choose remaining projected pairs/radical by symplectic feasibility. This gives E with no extra test. In all outside-target cases, a source-type subspace within target is automorphic to source by A58 transitivity; no additional embeddings assumed.

Require ε≤ε' for containment of commutator and j≤j' for elementary factor; ε=0 allows only r=0 and tags A/C. Align complements by central D-shifts. This is the entire ordinary orbit order in this family.

## 5. Complete odd central-power order

Use §3 of [previous theorem](derived-line-autoprojectivity-agent144.md), with j, ε and symplectic type (r,t) of projection M of L∩ker ℓ. Use I-tag when L⊂ker ℓ; otherwise ε=1, outside vector z0+v, coset v+M with tags 0 (v∈M), C (v∉M, β(v,rad M)=0), E (nonzero on rad M). Baseline r≤R,t≤T, j≤j', ε≤ε'. Additional tests in same notation:

| | I | 0 | C | E |
|---|---|---|---|---|
| I | Y | Y | Y | Y |
| 0 | — | Y | — | — |
| C | — | t | Y | t |
| E | — | r | r | Y |

Proof: source inside ker ℓ embeds into kernel part of target, and outside source requires outside target. For outside comparison need M⊂M' and v in target coset v'+M'. If source tag0 then target tag0 necessary/sufficient. If target 0 choose v∈M': adjoining v to M gives type (r,t+1) for C and (r+1,t) for E, hence exactly the tests by symplectic feasibility. If target C choose v' orthogonal to M', outside it; source C always realized with v=v'; E requires some w∈M' with β(w,rad M) nonzero, equivalent to embedding augmented type (r+1,t) in M'. If target E, f=β(v',·) nonzero on target radical. For source C must choose M so f vanishes on M∩rad M', since adding w∈M' changes nothing there. This means intersection dimension at most T−R−1 and is possible exactly when t<T (and baseline holds): choose k≤min(s,T−R−1) with s−k≤R−r. Then β(w,·) can cancel f on rest of rad M by nondegeneracy on target symplectic part. Source E choose intersection containing a radical vector with nonzero f, possible exactly as in pointed target E proof. This gives all tests. Radical-coordinate shears and central D-shifts again align subgroups. For P' the complete product label formula was already proved in previous theorem.

## 6. Reproducible checks and scope

[OrbitOrders144.lean](../sims/OrbitOrders144.lean) checks reflexivity, antisymmetry, transitivity and selected rank inequalities of all three comparison tables for arbitrary natural parameters; strict Lean 4.36.0-rc2 run passed eleven declarations, standard axioms only. This is a scalar order certificate, not full group formalization.

- [check_central_power2.py](../sims/check_central_power2.py) enumerates all binary subspaces and actual lifted transvection/shear orbits for (N,m)=(1,0),(1,1),(1,2),(2,0),(2,1): counts 10,20,30,21,42, one orbit per theoretical label.
- [check_quadratic_embedding.py](../sims/check_quadratic_embedding.py): all 37 legitimate target types of dimension ≤6, 31,816 subspaces, 391 positive embedding type pairs; exact equality to table.
- [check_pointed_symplectic_order.py](../sims/check_pointed_symplectic_order.py): complete subspace/representative comparison for pointed (p,N)=(3,1),(3,2),(5,1),(2,2) and central-power (3,1),(3,2); includes 2,664 subspaces and 18 types in five-dimensional F3 central-power case. Exact table equality.

These finite checks supplement the all-dimension proof. No priority claim or original count increase. The general finite-group problem outside this derived-line/Frattini-line class is not claimed solved.
