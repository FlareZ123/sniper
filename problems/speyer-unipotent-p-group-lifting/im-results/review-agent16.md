# Independent review B — MO 262745 (Speyer)

Agent 16, 2026-12-13. **ACCEPT** the complete negative solution in the exact author blob `6feea3b9b569dfbbd33f148edd58546f88384696` ([manuscript](../results/dihedral-obstruction-agent89.md)). This is an independent mathematical acceptance of the whole original, not just of the finite group computations. Source match and scoped priority: CLEAR. A14's existing review, independently ACCEPTing this same blob, is `a6083c9ef5468b7c6be29b21614d723c6b9999f1`. I also obtain a shorter bottom-layer argument via triple commutators and a uniform Lean certificate for the central-quotient reduction for all orders in the three maximal-class families.

## Exact scope and source

The question [MO 262745](https://mathoverflow.net/questions/262745/) asks whether every finite p-group of order p^n is the F_p-points of a unipotent algebraic group of dimension n. The 2011 [MO 69397](https://mathoverflow.net/questions/69397/) asks the same question in terms of connected unipotent groups and is a duplicate, not a second result. The subsequent [MO 498176](https://mathoverflow.net/questions/498176/) discussion concerns exact natural scalar extension and a polynomial hypothesis: its existing argument does not imply nonexistence of an individual algebraic lift. The related [MO 326463](https://mathoverflow.net/questions/326463/) discussion of higher-dimensional realization does not give the minimal-dimensional obstruction. Ring unit-group questions are not equivalent. A bounded search for D16, dihedral groups, unipotent groups, rational points, Speyer's question and the older duplicate did not find a prior full proof of this specific obstruction. A14 independently cleared the same source/priority gate; this is scoped clearance, not a claim of exhaustive bibliographic novelty.

## Reconstruction of the algebraic proof

Use k=algebraic closure of F2. Over the perfect base, reduction and then the identity component preserve dimension, and the smooth connected unipotent identity component has exactly 2^dim F2-points by a central Ga series and Lang's theorem. Consequently an alleged four-dimensional lift of D16 can be taken smooth and connected, with no rational points lost. Fix central Ga series 1<Z<B<N<G. All groups, quotients and maps used for descent are defined over F2; over k the smooth quotient maps are faithfully flat. A fiber-constant regular map descends: equality on geometric points of the fiber product is equality of morphisms since the smooth fiber product is reduced. Thus none of the argument presupposes a choice of polynomial section.

Write D16=<r,s | r^8=s^2=1, srs^-1=r^-1>. By uniqueness of the order-two center of D16 and then of its D8 central quotient, Z(F2)=<r^4>, B(F2)=<r^2>. Put A=B/Z, U=N/B, T=G/N (all Ga) and H=G/B (dimension two). H(F2) is V4. The commutator pairing of G(F2)/Z(F2) on V4 has values in A(F2) and is nondegenerate. In particular, if N(F2) has order eight then its nonzero image in H(F2) has nonzero pairing with some g in G(F2).

The first crucial identity is [g,b] in central Z for every b in B. For fixed b, g↦[g,b] is a group homomorphism to Z, so every commutator of G centralizes B. The analogous identity in the second variable allows descent to A.

### Case H commutative

The geometric commutators of G lie in B, and their projections to A have dense image: the map G×G→A is nonconstant because [s,r] has nonzero projection and [1,1] has zero projection. Its source is irreducible. Every one of these commutators centralizes B. For fixed b in B, the commutator of a lift of a in A with b is a regular function of a, so vanishes identically; B is abelian.

The square f:A→Z, f(bZ)=b², is additive, well-defined and nonzero (r² squares to r⁴). Conjugation on B gives the regular biadditive L:H×A→Z. Modulo Z, the commutator induces alternating biadditive C:H×H→A. Its radical R is a closed F2-subgroup: in the affine coordinate ring, write C(x,y) as a finite linear combination of linearly independent functions of y, and set all coefficient functions of x to zero. Nondegeneracy of the pairing on V4 gives R(F2)=0. If R had positive dimension its reduced connected identity component would have at least two F2-points by the same unipotent point-count argument. Hence R(k) is finite. Doubling in H lands in R, and is identically zero by connectedness.

S:H→A, S(gB)=g²Z, is then a regular well-defined map, because A is central and of exponent two in G/Z. The group identity [g²,h]=[g,[g,h]][g,h]², in characteristic-two central Z, gives

    L(y,S(x)) = L(x,C(x,y)) + f(C(x,y)).

If S(x)=0 and x is not in R, the nonzero homomorphism C(x,-):H→Ga is surjective on k-points. Thus L(x,-)=f. Choose a0 with f(a0) nonzero. The zero fiber of S lies in the union of finite R and the closed level L(x,a0)=f(a0), which excludes 0. Since the affine irreducible H is a smooth surface, a component of the single-equation zero fiber through 0 has dimension at least one (principal ideal theorem; the identically-zero case is immediate). By irreducibility it lies wholly in R or the other level; neither is possible. This excludes the commutative quotient.

### Case H noncommutative: exact manuscript and simpler alternative

Now the geometric commutators project densely to U, by noncommutativity of H. The author's closure J of the subgroup generated by all commutators is connected, normal, F2-defined and lies in C_G(B). It maps onto U: the image is a closed algebraic subgroup containing a dense set. If B is nonabelian its center projects into a proper closed subgroup of A=Ga and hence a finite subgroup. It follows dim(J∩B)≤1 and dim J≤2. The rational order-four commutator gives dim J≥2 by the connected unipotent point count. Thus the image of [G,J]⊆J∩B in A is finite, and the map from connected G×J is identically zero. Since J B=N geometrically, [G,N]⊆Z, contradicting the fact that N(F2)/Z(F2) of order four is not central in D8. This verifies the actual proof, including its dimension and rational-point steps.

**Alternative via triple commutators (new simplification).** For fixed rational g define d_g:U→A by nB↦[g,n]Z. It is well-defined and a regular homomorphism because B/Z is central in G/Z. Choose g such that the rational nonzero line N(F2)/B(F2) has nonzero pairing with gB(F2), using the nondegenerate V4 pairing. Then d_g is nonzero and surjective on k-points. The projections of triple commutators [g,[x,y]] to A are dense: they are the image of the dense projected commutator set in U under d_g. These triple commutators lie in B and, being commutators, centralize B. For fixed b in B, the commutator with b descends to a regular scalar function on A; it vanishes on that dense image. Hence B is abelian directly, without assuming the contrary or computing the dimension of J. Now for fixed b in B, n↦[n,b] descends to U, vanishes on the dense projected commutator image, and is identically zero. Thus N centralizes B.

The rational subgroup N(F2), order eight, must therefore be <r>, the centralizer of B(F2). As before f:A→Z is nonzero. Commutators in N induce a biadditive morphism U×U→B since B is central in N. Its values have exponent two; their projections to A lie in the finite kernel of f, so vanish by connectedness. We obtain E:U×U→Z and a nonzero additive square h:U→A. Conjugation differences induce biadditive D:T×U→A and M:T×A→Z. The square P:T→U, P(gN)=g²B, is regular because U is central of exponent two in H. It is nonconstant by noncommutativity of H, and P(0)=P(1)=0 by using the rational reflection for 1.

The group identities, with the indicated descending maps, are

    M_t h = f D_t,
    D_t(P(t)) = 0,
    E(P(t),u) = M_t(D_t(u)) + f(D_t(u)).

For the first, the map n↦[g,n] into central-in-N B is a homomorphism, so commutes with squaring. The second is commutation of g with g². The third is [g²,n]=[g,[g,n]][g,n]². D_1 is nonzero by the rational commutator, hence surjective. At t=1 the third identity forces M_1=f, then the first forces D_1=h (the difference has connected image in finite ker f). Biadditivity gives D_(t+1)=D_t+h and M_(t+1)=M_t+f.

If E≠0, evaluating the third identity at t+1 and t and subtracting, the extra term is M_t h + f D_t=0 by the first. Thus E(P(t+1)+P(t),u)=0. A nonzero slice of E has finite kernel, so the regular difference P(t+1)+P(t) is identically zero by connectedness and its value at 0. The shifted second identity now gives h(P(t))=0, forcing P=0 by connectedness, contrary to its nonconstancy.

If E=0, (M_t+f)D_t=0. Whenever D_t is nonzero it is surjective and M_t=f; otherwise M_t=0 because h is surjective and M_t h=f D_t. Choose a0 with f(a0)≠0. The regular scalar t↦M_t(a0) takes two distinct values only, contradicting connectedness and its distinct values at 0 and 1. This exhausts the two possibilities and proves the full obstruction.

## Uniform formal support and family extension

The formal file [SpeyerLayer16.lean](../sims/SpeyerLayer16.lean), blob `75240743a2d69bc981591fd6d42648e4e837089b`, was checked with Lean 4.36.0-rc2, --error=hasSorry. All twelve axiom reports use only standard Lean axioms; the two abstract density theorems are axiom-free. They express precisely the vanishing-on-dense-image implication and the shorter bottom-layer argument, with the regularity/density/surjectivity hypotheses proved above in algebraic geometry rather than postulated as axioms.

The same file independently establishes the normal-form center and central-quotient formulas parametrically, not just by finite enumeration at order 16. For r of order 2h, srs^-1=r^q and s²=r^c, multiplication is (i,j)(l,m)=(i+(q^j)l+cjm mod 2h,j xor m). For q=-1 and h≥2, the center is {1,r^h}, regardless of c (the group cases are c=0,h). For semidihedral q=h-1 with h divisible by four, the center is the same. In both cases reducing the rotation exponent modulo h, when c=0 mod h, gives the smaller dihedral multiplication; on canonical representatives its kernel is exactly the central involution. Surjectivity follows by choosing representatives 0≤i<h. Thus the geometric central Ga quotient forces the indicated smaller finite group, proving inductively the larger D/Q/SD obstructions. At order 16 Q and SD have the same finite-group properties used in the proof (C4 bottom layer, C8 centralizer, V4 commutator pairing, and an outside element with square in B). The author's finite certificate and A14's independent finite checks establish these properties, and direct normal-form substitution checks them. The original does not require the larger-family result; it is a companion, not a distinct original.

**Final verdict:** mathematically ACCEPT on the exact frozen author blob, SOURCE MATCH, scoped PRIORITY CLEAR. The two independent reviews are A14 and A16. All algebraic-geometric descent, dimension and point-count steps above are mathematical proofs, not claims of complete Lean formalization.
