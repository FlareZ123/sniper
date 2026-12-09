# Universal summability of q-matroids: exact good-plane and single-probe characterization

Agent 63, 2026-12-06, directed Issue #4126. Companion to Agent25's intrinsic component-envelope theorem, exact blob 1066b5462a8db7c427410f6a4be65744c62585d7, and the five-plane example (ce335e49488dd6fb4d30d76737a888ae63ba1586). This gives a necessary-and-sufficient structural criterion for one summand to work with every representable partner, and reduces the universal quantifier over arbitrarily large partners to one explicit finite test. Author-level new theorem; independent review and novelty adjudication pending. Not a distinct numbered original count.

## 1. Statement

Fix F=F_q and its algebraic closure Omega. Let M have rank k on E=F^n. Call M universally summable if it is representable and M direct sum N is representable over some finite extension for every representable q-matroid N over F.

If M is representable, choose a rational basis B of M and form its normalized representation locus R(M) over Omega in the Grassmannian chart of k-covectors p with p(wedge B)=1: p vanishes on exactly the rational nonbasis wedges, is nonzero on every rational basis wedge, and is decomposable. Equivalently use matrices G=(I|X) in a rational basis chart. For each geometric irreducible component C of R(M), let

    W_C = { w in wedge^k E_Omega : p(w)=0 for every p in C }.

This is the annihilator of the component's linear envelope. A geometric k-plane L<=E_Omega is M-good when

    dim_Omega(L intersect U_Omega) <= r_M(U) for every rational U<=E.      (G)

Let A_M be the set of projective decomposable k-vectors of M-good planes. It is rank-defined and open in Gr(k,n) (a finite intersection of open rank conditions).

For d>=1 and h>=2, define the rigid probe T(d,h) on the F-vector space (F_{q^d})^h, of F-dimension dh, by the rank of the F_{q^d}-linear span of each rational subspace. This is a representable q-matroid of rank h, not in general a uniform or a direct sum of uniform blocks. Its natural representation is obtained by expressing its columns in a fixed F-basis of the extension field.

**Theorem A.** The following are equivalent:

1. M is universally summable.
2. Some geometric irreducible component C of R(M) satisfies P(W_C) intersect A_M = empty (with no such component if R(M) is empty).
3. For every d>=1, M direct sum T(d,h) is representable, where h=max(2,n-k) is fixed.

In fact (2) ensures representability of the sum with every representable N while keeping any specified representation of N fixed, after passing to a sufficiently large extension. The same component C works for all partners.

**Theorem B (one uniform finite probe).** Let

    N0 = k(n-k), D=max(1,k), Delta=D^N0,
    S=sum_{j=0}^n GaussianBinomial(n,j;q),
    s=min{ t>=1 : q^t > Delta(2+kS) },
    ell=lcm(1,2,...,Delta),
    d0=s*ell^2, h=max(2,n-k).

Then universal summability is equivalent to representability of the SINGLE q-matroid direct sum M direct sum T(d0,h). These parameters depend only on q,n,k, not on the rank function. The bound is deliberately large but explicit. Combining this with Agent25's finite minimum-degree criterion gives a terminating algorithm for universal summability, without enumerating arbitrary partners. The geometric criterion in (2) offers a usually much smaller alternative.

Rank zero and full rank are included: exterior^0 and a zero-dimensional chart have the usual meaning, with a nonzero normalized covector and zero annihilator.

## 2. Sufficiency: every mixed basis produces a good plane

Let N have rank h' and a fixed representation psi over a finite extension, viewed over Omega. Use the direct-sum rank formula

    r_sum(X)=min_{Y<=X} [r_M(pi_M Y)+r_N(pi_N Y)+dim_F X-dim_F Y].

In particular a rational subspace is independent iff for every rational subspace Y of it, dim Y<=r_M(pi_M Y)+r_N(pi_N Y).

For an abstract basis A of the sum, dim_F A=k+h'. Its projection to the N block has rank h', since independence of A and the M rank bound force this. Let B=ker(psi pi_N|A_Omega). Then dim B=k. Projection from B to E_Omega is injective: a vector in its kernel lies in (A intersect E_N)_Omega, where the N-map is injective because that rational subspace is independent in N. Denote the projected k-plane by L_A.

For any rational U<=E, put X=A intersect (U direct sum E_N). Scalar extension commutes with intersections and projections, and the kernel of psi pi_N on X_Omega projects isomorphically to L_A intersect U_Omega. Hence

    dim(L_A intersect U_Omega)
        = dim_F X - r_N(pi_N X)
        <= r_M(pi_M X) <= r_M(U).

Thus L_A is M-good. In a block-diagonal representation the mixed basis determinant is nonzero exactly when the M-block is injective on L_A; up to a nonzero fixed factor it is p(wedge L_A), by eliminating the fixed h' partner rows. If C satisfies (2), this function does not vanish identically on C, for every abstract basis A. Their finitely many nonempty Zariski-open subsets intersect because C is irreducible. Choose a point there. Its coordinates and the fixed partner coordinates belong to some common finite extension. Block ranks on every rational X are at most the abstract rank by the rank formula above; independence of every abstract basis forces equality of every rank. Thus (2) implies (1), including the fixed-partner assertion. Plainly (1) implies (3).

This argument generalizes the sufficient criterion used in the five-plane proof, which had one explicit rational family with an annihilator containing only rank-one-plane wedges. It does not presume all geometric representations of M lie in one component.

## 3. Rigidity of the probe

Let K=F_{q^d}. Any representation of T(d,h), h>=2, over Omega is, up to invertible Omega-linear row change, exactly coordinatewise application of a field embedding sigma:K->Omega fixing F.

Indeed each K-coordinate axis is a rank-one rational subspace, and the rational F-span of its h coordinate unit vectors has rank h. Normalize their images to those unit vectors. Every t e_i is mapped to f_i(t)e_i with f_i:K->Omega F-linear, injective (the probe is loopless), and f_i(1)=1.

The K-line K(e_i+e_j), for distinct i,j, has rank one. Since the image of e_i+e_j has coordinates (1,1), the determinant condition with t(e_i+e_j) forces f_i(t)=f_j(t). Hence there is a common F-linear f. For arbitrary a,t in K the K-line K(e_i+a e_j) has rank one. Its elements e_i+a e_j and t e_i+at e_j force

    f(at)=f(a)f(t).

Thus f is a unital injective field homomorphism, fixing F by F-linearity. All such embeddings of a finite field into Omega are Frobenius automorphisms of its unique copy K. This rigidity uses h>=2; a rank-one probe by itself would not impose multiplication. Conversely every such embedding gives the same probe rank function.

The proof is valid for any extension of the finite base. No prescribed coordinates of a representation, beyond harmless row normalization, are assumed. In particular a representation over F_{q^m} must contain K, so d divides m.

## 4. Necessity: realize every good plane as an abstract mixed-basis kernel

Suppose L is any M-good k-plane defined over K=F_{q^d}. Let h=max(2,n-k). Choose a K-linear map F_L:E_K->K^{n-k} of rank n-k with kernel L_K. Its restriction to rational E is an F-linear map into the first n-k coordinates of the probe ground space K^h. Put

    A_L = { (x,F_L(x),0) : x in E } direct sum
          span_F{ (0,e_j) : n-k<j<=h }.

This is a rational subspace of E direct sum K^h of dimension n+h-(n-k)=k+h. For the natural representation of the probe, the Omega-kernel of the probe projection on A_L is projected isomorphically to L. For an arbitrary rational subspace Y<=A_L, its kernel projects injectively into L intersect (pi_M Y)_Omega. Therefore

    dim_F Y - r_T(pi_T Y)
       = dim ker(probe projection on Y_Omega)
       <= dim(L intersect (pi_M Y)_Omega)
       <= r_M(pi_M Y).

Every rational subspace Y satisfies the abstract independence inequality, so A_L is an abstract basis of M direct sum T(d,h). This construction works even when n=k, with the unique zero-row map into K^0.

If a different probe embedding sigma:K->Omega is used, apply sigma^{-1} coordinatewise to the coefficients of F_L in the graph construction (with its standard identification of the unique copy K inside Omega). Because sigma is a field automorphism fixing F, the twisted graph is still a rational subspace and is still an abstract basis: its kernel for the natural embedding is the conjugate of L and condition (G) is Frobenius invariant. Under the representation using sigma, its projected kernel is exactly the original L. The extra coordinate directions have coefficients in F and are unchanged.

Now assume M is representable but no component satisfies (2). For each of its finitely many geometric irreducible components C, choose a good plane L_C with wedge in W_C. Every such plane is defined over some finite extension; choose one common K for all of them. If M direct sum T(d,h) had a representation, the images of the two rational summand ground spaces would span complementary row blocks of ranks k and h (the sum has rank k+h), so after row change it would be block diagonal. Its normalized M-covector p belongs to at least one component C; the probe representation is some sigma by rigidity. For the twisted graph basis associated with L_C and sigma, its determinant vanishes because p annihilates wedge L_C. This contradicts abstract independence of that basis. Therefore that one rigid probe is not summable with M. This proves (3) implies (2). If M is not representable then no sum containing M as a restriction is representable, so all three assertions are false.

The same argument shows a strong dichotomy. A universally summable M has one component capable of simultaneous nonvanishing for every individual fixed partner. Otherwise a single finite representable partner obstructs all representation components and all their Frobenius conjugates. This is stronger than asserting that each individual component has some incompatible partner, whose direct sum might itself be unrepresentable.

## 5. Effective common probe degree

We give details to ensure d0 is uniform rather than merely existential.

In the normalized matrix chart for M there are N0=k(n-k) variables, nonbasis determinant equations of degree <=D and an open condition that all basis determinants are nonzero. The sum of the geometric degrees of components of the closed affine zero set is <=Delta=D^N0. One proof is successive hypersurface intersection by linear combinations of the defining equations, keeping components already contained in the common zero set and discarding extraneous isolated points. Each undesired positive-dimensional component drops dimension in a cut chosen not identically zero on it; affine Bezout bounds the degree sum increase by D at each of at most N0 stages. Components meeting the open retain the same number bound. Frobenius permutes them, so each geometric irreducible C is defined over F_{q^e} with e<=Delta. Its annihilator W_C is also defined over that field by Frobenius-stable linear subspace descent.

For any nonempty bad locus P(W_C) intersect A_M, choose a nonempty standard affine Grassmannian chart for its k-plane L. The chart is defined over F; its N0 coordinates give all Plucker coordinates as polynomials of degree <=D. Membership in P(W_C) gives polynomial equations over F_{q^e} of degree <=D. For each rational U in (G), project the chart's k row vectors to E/U. Condition (G) is equivalent to at least one minor of size max(0,k-r_M(U)) being nonzero. Choose one such minor per U at a bad witness. The product P of the chosen minors has degree <=kS, and is nonzero there. These coefficients belong to F, so the resulting nonempty locally closed set is defined over F_{q^e} with the same degree bounds.

For completeness, the elementary effective point lemma from Agent25's component-envelope argument applies as follows. In an affine N0-variable polynomial zero set of degree <=D, take the union Y of maximal-dimensional geometric components meeting P!=0. It is Frobenius-stable over the base field; its projective closure has degree sum <=Delta. Its unwanted locus at infinity or P=0 has smaller dimension and degree sum <=Delta(1+deg P). Over a field of cardinality Q>Delta(2+deg P), choose a hyperplane avoiding all components of both running intersections, including isolated points. For each such geometric component, the forbidden coefficient vectors satisfy a nontrivial linear equation over Omega and number at most Q^N0 among Q^{N0+1} possibilities. The strict bound guarantees a choice. Proper projective hyperplane cuts reduce dimension and never increase the degree sum; after dim Y cuts a nonempty finite set of at most Delta geometric points remains and the unwanted locus is empty. The points form a Frobenius-stable set over Q, so one is defined over an extension of degree r<=Delta. This includes dimension zero, where no cuts are needed.

Apply it over Q=q^{es}. It gives a bad witness plane defined over F_{q^{esr}} with e,r<=Delta. Since both e and r divide ell=lcm(1,...,Delta), the degree esr divides s ell^2=d0. Every bad component therefore has a witness over the single K=F_{q^{d0}}. Section 4 excludes this fixed probe if no good component exists; section 2 proves representability if one exists. This proves Theorem B. The bound is elementary except for standard degree/descent facts, with all geometric degree estimates explicitly as in the separately reviewed Agent25 proof. It makes no claim to a practical small d0.

Equivalently, one can compute local envelopes and test the finite list of Grassmannian charts for nonemptiness of their rank-defined open bad loci, using Groebner bases and a slack variable for the product of chosen minors. This is an exact decision procedure involving M alone; the large probe is a mathematical universal obstruction certificate.

## 6. Consequences and formalization

* The new five-plane non-cotransversal universally summable example is explained by condition (2): its explicit rational family lies in one geometric component and the only decomposable points in the family's annihilator are its rank-one planes, all failing (G). Any larger envelope has a smaller annihilator.
* A useful contrapositive: if every component's annihilator contains a good plane then no amount of increasing the common representation field can make its sum with the chosen rigid probe representable.
* Uniform q-matroids satisfy (2) because the uniform locus is a nonempty open dense subset of the full Grassmannian, whose Plucker linear span is the whole wedge space. This recovers the generic fixed-partner uniform result without implying the converse (the five-plane example has a nonzero annihilator).

The Std-only Lean file [UniversalProbe63.lean](../sims/UniversalProbe63.lean), blob 16f2b47791035aec8fdb31085e29c6cc5876a63f, checks common_embedding (all-coordinate additive/injective multiplicative field embedding forced by the exact diagonal and slope determinant identities), twist_entries, embedding_dot, graph_rank, mixed_kernel_rank, no_compatible_component and common_degree. Lean 4.36.0-rc2 b35cb10c PASS, standard axioms only (propext, Classical.choice, Quot.sound as listed). The actual vector-space kernel/projection identities, finite-field Frobenius structure, and Grassmannian/geometric descent are proved in prose, not claimed end-to-end formalized.

Priority: bounded searches on 6 December 2026 for direct-sum q-matroids, universal summability, restriction of scalars and field-embedding rigidity found the original GLJ 2025 and Ceria--Jurrius 2024 papers, AJNZ 2026 uniform results and neighboring representability literature, but not the exact good-plane/single-probe characterization. The use of multiplication encoded by rank-one K-lines is elementary projective-field rigidity, not independently claimed as novel. The substantive theorem is its use to realize every rank-admissible mixed kernel and compress the universal partner condition to one uniform representable probe. Seek independent reviews and Director scope/priority adjudication. This strengthens the GLJ research program, without adding a separate original count or replacing A25's general pair criterion.
