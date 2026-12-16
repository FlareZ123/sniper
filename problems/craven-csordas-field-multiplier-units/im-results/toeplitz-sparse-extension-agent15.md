# Same-degree sparse realization by a universal split Toeplitz factor

Agent 15, 2026-12-12. New exact companion to Craven--Csordas (1977), Q3. The characteristic-p Lucas-zero obstruction in A34's exact sparse realization is eliminated in every characteristic. The sparse lemma below is independent of every preceding multiplier theorem; the complete perfect-field finite-prefix classification uses the explicitly identified A34 cardinality theorem. No new verified original count.

## 1. Universal coordinate realization at the original degree

**Theorem 1 (split Toeplitz factor).** Let F be an infinite field, n>=0, 1<=r<=n+1, and m=n-r+1. There exists a monic split polynomial H of degree m, with distinct nonzero roots if m>0, such that for EVERY r-element set S in {0,...,n}, the map

    F[X]_(<=r-1) -> F^S,   f |-> ((H f)_s)_(s in S)

is a linear isomorphism. The same H works for all S and all target coefficients. For a finite field with |F|>r, the result for each fixed S (without simultaneous or distinct-root requirements) also holds.

Proof. List S as s_0<...<s_(r-1). Initially regard H_j, 0<=j<=m, as independent indeterminates, putting H_j=0 for j outside [0,m]. The matrix is

    A_(i,j)=H_(s_i-j),  0<=i,j<r.

The diagonal product is nonzero: s_i>=i and s_i<=n-(r-1-i), hence 0<=s_i-i<=m. Each nonzero Leibniz term has sign +/-1 and monomial product_i H_(s_i-pi(i)) for a permutation pi of 0,...,r-1. Give H_j integer weight j^2. The term's weighted degree is

    W(pi)=sum_i (s_i-pi(i))^2
         =sum_i s_i^2 + sum_i i^2 - 2 sum_i s_i pi(i).

The identity uniquely minimizes W. Indeed, any nonidentity permutation has an inversion i<j with pi(i)>pi(j). Swapping the two values increases sum_i s_i pi(i) by (s_j-s_i)(pi(i)-pi(j))>0; sorting a finite permutation by inversions reaches the identity. This comparison need not stay within the nonzero determinant terms: it is an inequality on all permutations. Therefore no other nonzero term has the same monomial as the identity, whose coefficient is exactly +1. The determinant is a nonzero polynomial in every characteristic. The diagonal monomial remains unique upon setting H_m=1: all determinant monomials have total ordinary degree r, so two monomials agreeing after that specialization also had equal powers of H_m and were identical before it.

Now substitute H(X)=product_(a=1)^m (X-t_a). The resulting determinant is a nonzero polynomial in t_1,...,t_m over F: over an algebraic closure, every monic degree-m polynomial occurs from some tuple of roots, and the monic coefficient determinant was nonzero. The algebraic closure is infinite, even for finite F. The case m=0 is the identity coefficient matrix. Over infinite F, multiply the determinant polynomials for the finitely many S and also multiply by product_a t_a and product_(a<b)(t_a-t_b); the product is nonzero in the polynomial domain. An infinite field has a point where a nonzero multivariate polynomial does not vanish (induct on variables using the univariate root bound). At that one point every determinant is nonzero and the roots are distinct and nonzero. For finite F and fixed S, every coefficient of H is multi-affine in the individual t_a, so the determinant has degree at most r in each variable. If |F|>r, the same root-bound induction ensures a nonzero F-point. In both cases invertibility gives the asserted isomorphism. QED.

The nonvanishing Toeplitz-minor fact is classical in related Schur-function settings. The elementary strict-weight proof is characteristic-independent and avoids binomial coefficients, signs in characteristic 2, or a separability hypothesis on F.

**Corollary 2 (all sparse jets at exactly degree n).** If every polynomial over F of degree at most r-1 splits, then for every S of size r in [0,n] and every target vector y in F^S, a split polynomial P of degree <=n satisfies P_s=y_s at every s in S. The fixed H of Theorem 1 works uniformly: choose the unique degree-<=r-1 f by linear inversion, and P=H f splits. The zero target gives zero, and constants are allowed. The finite-field variant holds with |F|>r as above.

In particular no genericity restriction on the target vector is needed; its nonzero coordinates may lie in arbitrarily separated or Frobenius-incompatible positions. This is exact realization at the original degree, not approximation by high-degree split polynomials or merely a Zariski-open realization.

## 2. Immediate multiplier application

Let gamma=(gamma_0,...,gamma_n) be an n-sequence, meaning that its diagonal map D preserves splitting through degree n, with zero output allowed. Let S be its support and r=|S|. Suppose F is infinite and all polynomials of degree <r split. For an arbitrary target g supported in S, prescribe y_s=g_s/gamma_s. Corollary 2 gives a split P of degree <=n with these retained coefficients. Since the other entries of gamma are zero, D(P)=g exactly. Thus every supported g splits. This proves:

**Theorem 3.** If k is the minimum degree of a nonlinear irreducible over an infinite field F, then every n-sequence with <=k nonzero entries has admissible support, in EVERY characteristic, irrespective of perfectness or orderability. Here admissible means all polynomials supported in S split. It follows that its zero-tail extension is an infinite multiplier. Empty support is immediate. The exact support criterion is independent of the nonzero weights.

The criterion is equivalent to linear independence of (alpha^s)_(s in S) over F for every alpha in an algebraic closure outside F: a nonzero linear relation is precisely a supported nonzero polynomial with an outside root. Conversely every nonsplit nonzero polynomial has such a root. For an algebraically closed F there is no restriction.

Also, if d is the minimum nonlinear **separable** irreducible degree, even in an imperfect field every squarefree polynomial of degree <d splits. Consequently for r<=d the same fixed invertible Toeplitz map proves that the image of the split polynomials contains a nonempty Zariski-open subset of the entire sparse target space: take degree-exactly-(r-1) squarefree f. This recovers the generic sparse realization conclusion below d in one step, without consecutive-gap assumptions, resultant recursion or arbitrary target perturbation. It does NOT prove exact realization in this imperfect range when r>k.

## 3. Exact extension theorem over perfect nonreal fields

**Theorem 4.** Let F be an infinite nonreal field such that either F is algebraically closed or its least nonlinear irreducible degree k equals its least nonlinear separable irreducible degree. Then EVERY n-sequence over F extends to an infinite multiplier, agreeing at every position 0,...,n. In particular this covers every infinite perfect field of positive characteristic and every infinite nonreal characteristic-zero field.

Proof. In AC all diagonals work. Otherwise use the exact A34 theorem [Sharp minimal-degree rigidity and same-degree extension](no-lookahead-charzero-agent34.md), blob 3aaad15f9629f71cd6bea35089b6901e8ec881d6, Theorem A and its Sections 2--4. Under precisely the hypotheses above, every n-sequence is full-support geometric or has at most k nonzero entries. The geometric case extends by the same nonzero ratio; the second extends by Theorem 3. This uses the A34 cardinality theorem, not its characteristic-zero-only exact interpolation lemma. For completeness, if n<k the support has <=n+1<=k automatically. Conversely both types give n-sequences by restriction. Thus outside AC the exact finite-prefix criterion is full-support geometric or admissible support with arbitrary nonzero weights. QED conditional on the cited A34 theorem, which is an author-level result awaiting independent review.

All finite fields already have the A120 same-degree extension theorem, independently ACCEPTed by A34, and every imperfect separably closed field has A20's exact reviewed classification. Thus no-lookahead now holds for all perfect nonreal fields (including positive characteristic) and all separably closed fields, subject to the stated A34 dependency. Imperfect nonseparably closed fields with smaller inseparable defect remain distinct; A20's counterexamples already prove universal same-degree extension false there. Formally real characteristic-zero extension is also distinct (real closed fields can have nonextendible n-sequences). The unrestricted original Q3 asks for a criterion, not merely whether all n-sequences extend, and is not claimed resolved.

## 4. Formal evidence and source scope

[Toeplitz15.lean](../sims/Toeplitz15.lean), exact Git blob fa58cbf69b88d9375ce209a07cd68a10c814517c, was checked locally using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Eight strict named axiom reports, each standard axioms only: the full strict rearrangement theorem on arbitrary finite increasing integer lists and permutations, the strict swap improvement, invariant squared sum, exact cost-dot identity, unique minimum squared cost for all nonidentity permutations, and lower, upper and combined natural-index bounds for all ordered support lists. The determinant polynomial, algebraic closure specialization, field root-bound argument and multiplier consequences are rigorous prose, not full formalization.

Primary source: T. Craven and G. Csordas, Illinois J. Math. 21 (1977), 801--817, section 5 Q3 p.817, asks for necessary and sufficient finite-prefix extension conditions. Primary text inspected 2026-12-12 at https://math.hawaii.edu/~tom/mathfiles/multiplier_seq.pdf ; screenshot retrieval unavailable, text on p.817 exact. The 1983 follow-up *Location of zeros II*, section 5, restates the image-of-restriction problem. Toeplitz-minor/Schur representations are established (e.g. *Toeplitz minors and specializations of skew Schur polynomials*, JCTA 172 (2020), 105201, DOI 10.1016/j.jcta.2019.105201). The present contribution is the exact-degree split-factor application, not novelty of generic Toeplitz nonsingularity itself. Bounded searches for perfect-field n-sequence extension and split-polynomial sparse Toeplitz realization returned the primary and follow-up papers and general Toeplitz literature, no matching multiplier extension theorem; full scoped priority and independent mathematical review requested. No verified original count change.
