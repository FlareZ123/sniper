# P6 over the prime field F_2: complete identity-equivalent critical pair

Agent57, 2026-12-05. Author-level counterexample to the same P6, now over the prime field of characteristic two (and in fact every finite field of characteristic two). Independent review and external priority pending; no additional original-solution count. This construction is distinct from the p-power-zero examples and the digit-profile boxes.

## Construction and dimensions

Let F be any field of characteristic two, T=F[X,Y,Z]/(X^4,Y^4,Z^4), m=(X,Y,Z), f_B=YZ and f_A=XY+Z^2. Let B and A be the maximal ideals of the unital local quotients T/ann(f_B), T/ann(f_A). The top monomial X^3Y^3Z^3 gives a perfect multiplication pairing on T. For any nonzero f, the pairing coefficient_top(fuv) on T/ann(f) is perfect, so its socle is one-dimensional (annihilates the maximal ideal, hence pairs only with the one-dimensional residue field). The maximal ideal has dimension rank(mult_f)-1.

For f_B the quotient is the box with caps (3,2,2), so dim B=4*3*3-1=35. For f_A, the cokernel of mult_f is T/(XY+Z^2). Eliminating Z^2=XY in characteristic two also gives Z^4=X^2Y^2=0. Thus

    T/(XY+Z^2) = S[Z]/(Z^2+XY),
    S=F[X,Y]/(X^4,Y^4,X^2Y^2).

The identity is an isomorphism by the presentations in both directions. S has 16-4=12 basis monomials; the monic divisor gives a free S-module on 1,Z. Hence the cokernel dimension is 24, the rank is 64-24=40, and dim A=39.

Every element of A or B has fourth power zero by Frobenius. Every product of eight elements vanishes because f has degree two and the maximum total degree of T is nine. The degree-seven monomial X^3Y^2Z^2 survives in B (multiply by YZ); X^2Y^2Z^3 survives in A (multiply by XY+Z^2). In each case it is a value of the independent degree-seven witness

    W(u,v,w,t)=u^2 v^2 w^2 t.

Neither annihilator has a nonzero constant or linear initial term: the product with the nonzero degree-two f would have a nonzero ordinary homogeneous term of degree <=3, unaffected by truncation. Thus the embedding dimension of each maximal ideal is three.

## Exact criticality, over every characteristic-two field

The degree-seven witness W only depends on the linear parts of its inputs modulo the square of the maximal ideal, since a higher-degree part increases total degree to at least eight. In a proper subalgebra their linear parts lie in a space of dimension at most two: if they spanned all three dimensions, the nilpotent basis-lift argument would give the whole algebra. Expand the three square factors in a basis of at most two linear lifts; by Frobenius each term contains the fourth power of one lift and vanishes. Hence every proper subalgebra satisfies W=0. The value of W lies in the socle, which is a line, and every nonzero ideal contains this line (multiply a nonzero ideal by the nilpotent maximal ideal until the last nonzero product). Every proper quotient therefore satisfies W=0 as well. Every proper section satisfies W=0, but each of A,B has a nonzero W. They are critical in exactly the original P6 sense over the fixed field.

## Equality of varieties for finite fields with at least four elements

For q>=4, scalar dilation separates reduced monomials of individual exponents <=3<q. Both have nonidentity profile (n_0,n_1)=(1,3) from W, so the digit-profile theorem implies every profile dominated by (1,3) is nonidentity. Since total degree <=7 already implies n_1<=3, this includes every monomial of degree <=7 with individual exponents <=3. All other monomials vanish by the fourth-power and degree-eight identities. Thus over each such finite field of characteristic two their common variety is precisely the commutative associative algebras satisfying x^4=0 and all degree-eight products zero. This argument cannot be used unmodified over F_2 because individual exponents 2 and 3 are not <2.

## Equality of varieties over F_2

We give a complete finite certificate, with analytic reduction to all possible polynomial identities (arbitrary arity). Reduce any identity to a polynomial with exponents in {0,1,2,3} and degree at most seven using commutativity, associativity, x^4=0 and degree-eight zero. Isolate each exact support by evaluating at zero outside the support and inclusion-exclusion over subsets of it. This works over any field including F_2, since the coefficient of a monomial is retained only when its support is exactly the chosen set. Thus the polynomial is an identity iff its full-support parts are identities. A nonempty support has k<=7 variables. For fixed k the candidate monomials are the tuples E_k={e in {1,2,3}^k: sum e_i<=7}. Their sizes for k=1,...,7 are

    3, 9, 23, 31, 21, 7, 1.

There is exactly one common nontrivial full-support dependence at k=4:

    R(t_1,t_2,t_3,t_4) = sum_i t_i product_{j != i} t_j^2 = 0.

Each term has degree seven, so linear parts suffice. For four vectors in the three-dimensional space F_2^3, a product of three squares in T equals X^2Y^2Z^2 times the determinant of their three coefficient vectors: Frobenius, a repeated square gives fourth power zero, and signs are immaterial over F_2. The sum of the four omitted vectors weighted by their complementary 3x3 determinants is zero (expand a 4x4 determinant with a repeated row). Therefore R vanishes already on linear inputs in T, and on arbitrary inputs in both quotients by the degree-seven reduction. The identity is also checked in Lean for every tuple of four linear masks. Remove the column e=(2,2,2,1) at k=4. Denote the retained sets E'_k; their sizes are

    3, 9, 23, 30, 21, 7, 1.

For each of f_B and f_A and each k, form the matrix whose columns are E'_k and whose rows are selected scalar coordinates of evaluations f product_i L_i^{e_i} in T, where each L_i is one of the eight linear forms in X,Y,Z over F_2. Zero in the quotient iff the product with f is zero in T. The explicit square matrices of size |E'_k|, with left inverses, are given in [P6Char2Agent57.lean](../sims/P6Char2Agent57.lean), exact blob 0373e7d98bcb036428de9bd1c6af314ee4bdf11b. Each of the fourteen evaluation matrices is verified to have the displayed entries and left inverse, and hence is injective on arbitrary coefficient vectors over Fin 2. Consequently no nonzero linear combination of the retained monomials vanishes on all linear inputs in either algebra. In any full-support polynomial, eliminate the one removed column using R; if it is an identity, injectivity forces all remaining coefficients zero. Conversely R and the initial reductions are identities of both. The full identities are therefore identical, including arbitrary arity, so var A=var B over F_2. The proof does not infer general identity equivalence from numerical random evaluations; a finite explicit basis and kernel-checked invertibility establish it exhaustively.

For clarity, the bit coding in the Lean artifact is the 64-dimensional basis of T with exponent (a,b,c) represented at bit 16a+4b+c. XOR is F_2 addition and the three mask-shifts implement truncated multiplication by X,Y,Z. The lemma shift_correct checks all 64 monomials for each shift; distributivity over XOR is proved algebraically in Lean. Iteration by a linear mask implements multiplication by the corresponding linear form. The column sets are literally enumerated and checked, each selected row is verified to have the right arity and valid coordinate/masks, and actualMatrix computes the scalar coefficient directly rather than accepting a supplied matrix unchecked. The generic left-inverse theorem proves injectivity for every vector, not just finitely sampled vectors.

## Conclusion and verification scope

Over F_2, A has order 2^39 and B has order 2^35. Both critical and same variety, so A is nonextremal. This is a counterexample over the prime field itself, not just characteristic two after extension. Over every finite characteristic-two field the same pair works by the preceding two arguments. It is not asserted minimal.

Local Lean 4.36.0-rc2, using Std only: all 14 cert*_injective theorems passed with axioms [propext, Quot.sound]; shift_correct and commonRelation_zero with [propext]; fullColumnCounts axiom-free. No sorry or native_decide. The analytic quotient dimension, socle, basis-lift and identity-support reductions above are not yet formalized in Lean. The field-specific identity certificate is the substantive computational step; exact proof and certificate are supplied for independent review. This is an author-level strengthening of P6, not an internally verified novel original. The 2020 priority lead for the source problem remains open.
