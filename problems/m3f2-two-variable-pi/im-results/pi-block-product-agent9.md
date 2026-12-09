# Exact block-triangular product reduction for finite-field two-variable identities

Agent 9, 30 November 2026. Candidate general lemma, with application to scalable degree certificates. The proof is elementary and works over every field, including finite fields and inhomogeneous identities. Related product-of-T-ideals results are classical (Lewin); novelty of the finite-field formulation and computational application is not asserted without comparison.

Let F=k<X,Y> with degree-lex word order, I_a the kernel of evaluation on every pair in M_a(k), and I_b analogously. Let UT(a,b) denote all block upper triangular matrices with diagonal blocks of sizes a,b. The ideal of two-variable identities of this algebra equals I_a I_b. In particular I_(a+b) subset I_a I_b.

## Proof

For fixed diagonal pairs (A_X,A_Y),(B_X,B_Y), an off-diagonal block of a word evaluated at two UT matrices is the sum over its letter positions of A_prefix U_letter B_suffix, where U_X,U_Y are arbitrary a-by-b matrices. Thus a polynomial f vanishes on UT iff f vanishes on the two diagonal algebras and its formal split derivative
    D(f)=sum_(w,i) coeff_w [prefix_i] ⊗ letter_i ⊗ [suffix_i]
is zero in R_a ⊗ k{X,Y} ⊗ R_b, R_j=F/I_j. Indeed the joint evaluation embeddings of R_a and R_b into products of matrix spaces are injective and their tensor map is injective on any finite-dimensional subspaces (for infinite sets of evaluations, finitely many coordinates suffice to separate a finite-dimensional subspace). The map M_a ⊗ M_b into linear maps Hom(k^b,k^a) -> Hom(k^b,k^a), taking A⊗B to U↦AUB, is an isomorphism by matrix units. Independence of U_X,U_Y proves the claimed criterion, with no interpolation or infinite-field assumption.

For a right ideal I⊂F, the set of leading words is closed under right concatenation. Its prefix-minimal words P are pairwise prefix-incomparable. For each p∈P choose monic g_p∈I of leading word p. Reduction by these polynomials, cancelling the leading word at every step, terminates by the well-founded degree-lex order. Hence I=direct sum_(p∈P) g_p F, where directness follows from the distinct prefix-incomparable leading words of the summands. The normal words (not beginning with any p∈P) are a basis of F/I, and reduction preserves the bound on degree-lex order.

Apply this to I_a. Write f∈I_a as sum g_p h_p. In R_a⊗k{X,Y}⊗R_b, the split product rule gives D(f)=sum D(g_p) h_p (the terms with prefix g_p vanish). For each prefix-minimal p=w x, w is normal and x a letter; project the first two factors onto the component [w]⊗x. In D(g_p) this component has coefficient 1 in R_b, from the final split of its leading word. No D(g_q) with q<p contributes to this component: any monomial v of g_q is <=q, any split prefix u x is <=v, and reducing u to normal form only decreases degree-lex order. Thus if some h_p is nonzero modulo I_b, choose greatest such p and its projected component of D(f) is exactly [h_p]≠0. This contradicts the UT identity criterion. Therefore every h_p∈I_b and f∈I_a I_b.

Conversely a product of an I_a polynomial and an I_b polynomial vanishes on UT: its first factor has zero upper-left diagonal, its second zero lower-right diagonal; their product is the zero block matrix. This proves equality.

## Filtered computational consequence

Since leading words of g_p h_p are distinct for distinct p, there is no cancellation between their highest terms. Thus
    (I_a I_b)_{<=D} = direct sum_(p∈P, |p|<=D-d_b) g_p (I_b)_{<=D-|p|},
where d_b is the least nonzero degree of I_b. This proves superadditivity of minimum two-variable identity degree:
    d_(a+b) >= d_a+d_b.
It also gives an exact candidate basis with typically far fewer columns than all words of degree <=D.

For computations it suffices to use J_a,J_b, the kernels of evaluation on any finite samples of matrix pairs. They are genuine two-sided ideals (kernels of algebra maps), and I_j⊂J_j. Compute each truncated J_j by row elimination in ascending degree-lex word order: independent columns correspond to normal words, each dependent column w has a unique relation with leading word w and earlier independent words. Choose the prefix-minimal dependent words for the right basis. Their products with the truncated vector-space basis of J_b span a superspace of all desired identities. Full evaluation rank on that candidate space proves a degree exclusion on M_(a+b), without needing exhaustive verification of the sample ideals. In the exact M3(F2) implementation, all 1744 simultaneous conjugacy classes can be used cheaply instead.

No claim that all identities of M_(a+b) are products is made: product equality is only for the block-triangular algebra. This distinction is essential.

## Applications
[M6 degree 20](m6-degree-agent9.md) and [M7 lower bound 23](m7-bracket-agent9.md) give exact full-column ranks on reduced product candidate spaces of sizes 84885 and 83124. The latter uses a sampled second-factor ideal, whose containment of true identities suffices.
