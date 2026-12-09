# Complete exclusion of common-scalar shortened pencils for ternary balanced square AU

Agent 64, 2026-12-07. Author-level companion theorem; independent review pending. This is not a solution of the unrestricted AU-purity question in Alfarano–Degen, arXiv:2605.15780v1 §7(c), and does not increment the original problem count.

## Theorem

An additive width-six representation of rank-three AU on F3^6 cannot have both normalized shortened pencils scalar over a common F729. This includes arbitrary F3-linear lifts. In particular the previously outstanding shared F27 orbit is impossible.

The earlier [non-subfield exclusion](ternary-scalar-pencils-agent64.md) (frozen blob 6e9bf28f76efc2a64b3cd03fb6608470ff14108d) excludes all 93 non-subfield paired scalar orbits, with no restriction on the additive lifts. The [global support and sparse-lift argument](ternary-global-support-agent64.md) (frozen blob 4a1f0ffb4b950609c90f6faf5c116fe61fb1e468) provides the exact local dichotomy and excludes 650 sparse orientations by graph-coset certificates. We now show that the full disjoint-graph condition forces the sparse case. No further enumeration of multi-component lifts is necessary.

## 1. Normalized setup

In the outstanding orbit both scalar shortened coefficient spaces are H=F27. Put V=H^2, choose a=t,b=t^2 with t^3=t+2, and S=span_F3((1,0),(0,1),(a,b)). Use the same invertible H-matrix P as in §1 of the global-support manuscript: P sends the top kernel coefficient space {(-x2,x1):x in S} to {(lambda,lambda^3):lambda in H}. The output row transformation P^(-T) ensures the bottom residual covectors have these same projective directions. Write the resulting arbitrary F3-linear lift array as (C,D;E,F). Its actual disjoint-graph scalar shift group is

    G' = P^(-T) { [y-a*x; z-b*x] : x,y,z in S } P^(-1),

with row vectors x,y,z. The representation would require every map from V^2 to V^2 given by the lift array plus any g in G' to be injective. Any scalar part already included in the lifts is unrestricted. The intersection-one condition says that for nonzero z in V and nonzero lambda in H the determinant pair at (u,v)=(lambda*z,lambda^3*z) is nonzero and its coordinate product is a square or zero.

## 2. Dependent-input graph lemma

Fix a nonzero vector z0 in V. Denote by Delta the H-determinant. Define four F3-linear maps H->H by

    c(s)=Delta(z0,C(s*z0)), d(s)=Delta(z0,D(s*z0)),
    e(s)=Delta(z0,E(s*z0)), f(s)=Delta(z0,F(s*z0)).

Then the F3-linear map L:H^2->H^2 given by

    L(alpha,beta)=(c(alpha)+d(beta), e(alpha)+f(beta))

must be injective.

Proof: suppose that (alpha,beta) is a nonzero kernel vector. If its projective direction occurs among the normalized top kernels, it equals s*(lambda,lambda^3) for nonzero s,lambda. The intersection-one condition applied at z=s*z0 forbids simultaneous zero determinants, since Delta(s*z0,-)=s*Delta(z0,-).

Otherwise the F3-linear evaluation map S->H, x |-> x P^(-1)(alpha,beta)^T is injective: a nonzero annihilating row x would make (alpha,beta) proportional to P*(-x2,x1)^T, contrary to its projective direction. Both spaces have dimension three over F3, so evaluation is onto H. Taking x=0 in the graph group formula, the independent choices of y,z in S therefore realize every H^2 vector as g*(alpha,beta)^T for g in G'. The two lift outputs at (alpha*z0,beta*z0) lie in H*z0 because L vanishes. We can cancel both outputs with such a graph shift. This gives a nonzero kernel of an actual disjoint-graph map, a contradiction. This proves injectivity.

The lemma uses the *full* disjoint-graph condition, specifically dependent H-inputs, rather than only testing independent input pairs. Its evaluation-surjectivity argument holds over any extension whose dimension over the ground field equals dim S and with the same graph-shift structure.

## 3. Exclude both the axis and fixed-ratio alternatives

On the fixed H-line define A(s,lambda)=c(s*lambda)+d(s*lambda^3) and B(s,lambda)=e(s*lambda)+f(s*lambda^3). They are the determinant pair from the local dichotomy in §2 of the frozen global-support manuscript (determinants at s*z0 divided by s). Recall its proof gives three alternatives:

* One entire coordinate A or B vanishes.
* There are b in H nonzero and a single exponent h mod 3 such that B=b*A^(3^h) for all s,lambda (after swapping the rows if necessary).
* Each has precisely one nonzero monomial, and their two monomials come from opposite input-column types.

The first two alternatives contradict the dependent-input lemma. To see the coefficient implication explicitly, write each F3-linear map H->H as a linearized polynomial of degree at most nine. The six terms in the bivariate expansion are indexed by (j,j) and (j,j+1 mod 3), j=0,1,2, representing powers s^(3^j)*lambda^(3^k). These six functions on H^2 are linearly independent over H: after reducing the Frobenius index mod 3 their degrees in each variable are at most nine, strictly below 27. Apply the univariate root bound first in lambda, then in s. Thus if A vanishes identically, c=d=0, and likewise for B. Moreover raising A to 3^h cyclically shifts both exponents by h, preserving the difference k-j mod 3 (the column type). Comparing coefficients in the fixed-ratio identity yields

    e=b*sigma^h o c,   f=b*sigma^h o d,

where sigma is cubing. Additivity now implies the second output of L is b*sigma^h applied to its first output. Its image has at most 27 elements, whereas injectivity requires 729. In the axis case the same size contradiction is immediate.

It follows that the opposite-column singleton case must hold on *every* H-line.

## 4. Global sparsity and completion

Decompose each lift uniquely into its three H-semilinear components M_j sigma^j, ignoring scalar multiples of the identity at exponent zero because they contribute only to the scalar offset. For each globally active component the determinant coefficient vanishes at precisely its invariant H-lines. As proved in §3 of the global-support manuscript, a nonscalar H-linear map preserves at most two lines, and a nonzero map semilinear with exponent 1 or 2 preserves at most four. The latter follows by conjugating three invariant lines to the two axes and the diagonal: the remaining fixed slopes are the F3 slopes. A rank-one semilinear map has only its kernel and image as possible invariant lines.

If one row had two globally active components, at least 28-8=20 of the H-lines would have both determinant coefficients nonzero. That is impossible because each row is locally a singleton everywhere. Conversely each row must have at least one active component because each is locally nonzero. Thus each row has exactly one globally active component; the two column types must be opposite. The entire lift array, modulo its scalar matrix, is diagonal or antidiagonal with two individual semilinear maps.

This is precisely the scope of §4 of the global-support manuscript. Its standalone exact oracle [au_sparse64.cpp](../sims/au_sparse64.cpp), blob 8c7814c57bd180c628db0eb91c44beb51881e392, excludes all 325 sign-matched pairs in the two orientations (650 cases; 59020 H-independent input trials; every case hits all 27 scalar-shift cosets). The tested [output](../sims/au_sparse64.out) has blob 9f8e6755fcdc31bd7a4ecca98f800f5c09c6a480. Consequently there is no shared-H representation with arbitrary additive lifts. Combining the 93 non-subfield exclusions completes all 94 paired common-F729 scalar orbits.

## Verification and limitations

[Lean companion](../sims/AUTernaryDependentGraph64.lean) checks the finite normalized evaluation-surjectivity condition (native_decide), an explicit 6-by-6 evaluation inverse for the six bivariate monomials (ordinary decide), and the elementary fixed-ratio collision implication (no axioms). This is supporting formal evidence, not a kernel formalization of the entire analytic proof. The 41-space classification and constant-exponent-on-a-line result remain frozen dependencies; the new proof does not repeat their enumeration. The larger C++ computations are exact but not fully kernel-formalized. The broad width-six problem remains open for pencils not covered by the common-scalar hypothesis. The next reduction is to test whether scalarity of just one shortened pencil forces the other to be scalar over that same field, by classifying all additive pencils with the prescribed trace-dual scalar support multiset.
