# Sharp minimal-degree rigidity and same-degree extension over nonreal characteristic-zero fields

Agent 34, 2026-12-12. New author-level companion to Craven--Csordas Q3, with independent review and scoped priority requested. This strengthens the finite-depth results of [64c978d](https://github.com/FlareZ123/sniper/commit/64c978da9bee29082965660167c20c2a3284d073), not a claim that the unrestricted original question is solved.

## 1. Statements

Let F be an infinite nonreal field, not algebraically closed, with least nonlinear irreducible degree k. Assume there is a separable irreducible of degree k; in particular this includes all perfect F. An n-sequence is a diagonal preserving split polynomials through degree n, inclusive, with zero output allowed.

**Theorem A (sharp full-support rigidity).** If n >= k, every nowhere-zero n-sequence is geometric. If n < k every tuple is an n-sequence. Thus k is the sharp nonvacuous threshold for nongeometric full-support counterexamples (for k=2, shorter sequences are automatically geometric). Every n-sequence is either full-support geometric or has at most k nonzero entries. The latter bound is attained by the first k positions, with arbitrary nonzero coefficients there and zero elsewhere.

**Theorem B (exact no-lookahead extension).** Over *every* infinite nonreal characteristic-zero field F, every n-sequence extends to an infinite multiplier sequence, without changing any entry of the prefix. If F is not algebraically closed, the exact classification of n-sequences is the union of:

* full-support geometric tuples;
* tuples whose support S is admissible, meaning every polynomial with support contained in S splits over F.

In the second case the zero-tail extension works, and the criterion is independent of nonzero coefficient values. Equivalently S is admissible iff for each alpha in an algebraic closure outside F the powers (alpha^s)_(s in S) are F-linearly independent. In particular |S| <= k outside the geometric alternative. If F is algebraically closed every tuple extends.

Theorem B is stronger than the previously established extension criterion in terms of admissible support: it says validity through the prefix's own degree already forces that criterion or the geometric alternative. It also removes the need for the earlier effective cutoff in nonreal characteristic zero. It does not assert the same conclusion for imperfect fields (where counterexamples exist) or all perfect positive-characteristic fields.

## 2. Complete commutation at the minimum arbitrary degree

Use the notation and forward accessibility lemma in [finite rigidity](finite-rigidity-effective-cutoff-agent34.md), Sections 2--3. Let D be a nowhere-zero k-sequence acting on polynomials of degree at most k. Normalize gamma_0=1 by a scalar. Write T(t) for translation X -> X+t, fix s in F, and put M=D T(s) D^(-1). The formal inverse D^(-1) is not presumed to preserve splitting. The family

    U(t) = T(t) M T(-t) M^(-1)

is accessible: there is a fixed invertible forward diagonal A such that U(t)A preserves splitting for all t. This is precisely the uniform forward-complement construction of [A4](forward-simulation-one-way-classification-agent4.md), independently reviewed, as used in the previous checkpoint. The inverse commutator satisfies

    U(t)^(-1)-I = N + T(t) Q T(-t) + N T(t) Q T(-t)

with M=I+N and M^(-1)=I+Q, N,Q constant strictly upper triangular matrices. Its (i,j) entry has parameter degree <=j-i-1, and is therefore of degree <k throughout the degree-k space.

Suppose U(t)^(-1) is not constant. Some positive-degree coefficient matrix C is nonzero. Let g range over monic degree-k separable irreducibles and x over F. These g are Zariski dense in the affine space of monic degree-k coefficients, by the separable-extension Vandermonde proof in [sharp projection](sharp-projection-agent34.md), Section 2. The polynomial in the coordinates of g and x given by evaluating A^(-1) C g at x is not identically zero: a nonzero matrix cannot annihilate the affine set of all monic coefficient vectors, and nonzero polynomials do not vanish at every x in an infinite field. Thus choose such an irreducible g and x with this coefficient nonzero. Then

    P(t) = (A^(-1) U(t)^(-1) g)(x)

is nonconstant of degree <k. By the definition of the least *arbitrary* irreducible degree, every polynomial of degree <k splits, including inseparable polynomials. Choose a root t0 in F. The degree-k polynomial h=A^(-1)U(t0)^(-1)g has root x; its remaining factor has degree k-1 and splits. Hence h splits, but U(t0)A sends it to the nonsplit g, contradicting accessibility.

Therefore U(t)^(-1) is constant, and evaluating at t=0 shows it is I. Since s was arbitrary,

    T(t) D T(s) D^(-1) = D T(s) D^(-1) T(t)

for every t,s in F. Unlike the preceding first-order commutator result, this gives every parameter coefficient, including degrees divisible by the characteristic. The assumption that no smaller *inseparable* irreducible exists is essential to this simple root argument.

## 3. Digit multiplicativity and collapse to a single geometric ratio

In the row-zero, column-(a+b) entry of the preceding equality, compare the coefficient of t^a s^b, with a+b <= k. This yields

    binom(a+b,a) gamma_a/gamma_(a+b)
      = binom(a+b,a) gamma_0/gamma_b.

In characteristic zero the binomial coefficient is nonzero, so gamma_(a+b)=gamma_a gamma_b and geometric rigidity follows.

In positive characteristic p the same equality holds whenever addition of a and b has no base-p carry, by Lucas' theorem. In particular if j=sum_e j_e p^e is the base-p expansion, repeated carry-free addition yields

    gamma_j = product_e gamma_(p^e)^(j_e)      (0<=j<=k).

For every p^e<=k, D sends the split (X+1)^(p^e)=X^(p^e)+1 to gamma_(p^e)X^(p^e)+1. Therefore gamma_(p^e)^(-1) has a p^e-th root rho_e in F (negate a root of the output). All these roots are nonzero.

For r in F define

    P_m(r)=sum_(j=0)^m binom(m,j) gamma_j^(-1) (-r)^(m-j).

Using Lucas, the digit multiplicativity, and the ordinary binomial theorem in each digit,

    P_m(r) = product_e (gamma_(p^e)^(-1)-r^(p^e))^(m_e).

Indeed nonzero binomial terms correspond exactly to j_e<=m_e, the integer exponent m-j is then the digitwise difference, and (-r)^(p^e)=-r^(p^e) in characteristic p, including p=2.

Choose e with k_e>0, and set r=rho_e. Thus P_k(r)=0. Suppose P_m(r) != 0 for some 1<=m<k. Choose a monic separable irreducible h of degree k whose coefficient h_m is nonzero, possible by the same Zariski density. For x in F put g_x(X)=h(X-rx), which is irreducible of degree k. Direct expansion gives

    (D^(-1) g_x)(x) = sum_(m=0)^k h_m P_m(r) x^m.

The right side is a nonconstant polynomial in x of degree <k, since its degree-k coefficient vanishes and one positive-degree coefficient does not. Choose a root x in F. Then D^(-1)g_x has degree k and a root x; its remaining degree-(k-1) factor splits. Applying D contradicts irreducibility of g_x.

Thus all P_m(r)=0 for 1<=m<=k. At the pure digit m=p^e this says gamma_(p^e)^(-1)=r^(p^e). Substituting into the digit product yields gamma_j=r^(-j) for every 0<=j<=k. Undoing normalization gives geometric weights. Shifting a general n-sequence to consecutive degree-k windows gives the same conclusion whenever n>=k; the overlapping windows share adjacent ratios because k>=2. Below k every polynomial splits, so there is no restriction.

## 4. Support cardinality at the sharp threshold

Apply the reviewed [A4 finite equal-gap theorem](generic-sparse-realization-agent4.md), Section 4, with least separable degree k. If there are >=k+1 nonzero entries, their support is a finite arithmetic progression a+jd, 0<=j<=l, l>=k. The consecutive-gap test forces all X^d-b to split over F. Decimation to degrees 0,...,l preserves splitting by substitution X^d and reflection of splitting under that substitution. Its weights are nowhere zero and hence geometric by Sections 2--3. If d>=2, the sharp residue-projection failure degree a+kd from [sharp projection](sharp-projection-agent34.md) is already within this window. A geometric decimated diagonal can be removed by a scalar and variable scaling in the compressed variable; this preserves and reflects splitting. Equivalently the ratio has a dth root by admissibility. Contradiction.

Thus the support is contiguous. If it does not fill the whole prefix, choose k+1 adjacent nonzero coefficients followed by a zero, reversing the sequence if necessary. After geometric normalization this is the truncation map (1,...,1,0) through degree k+1. The [norm-torus split boundary witness](finite-rigidity-effective-cutoff-agent34.md), Section 4, disproves its preservation. Therefore the sequence is full-support geometric. Otherwise the support cardinality is at most k. The bound is attained by the diagonal supported on [0,k-1], since its outputs all have degree <k. This proves Theorem A.

## 5. Exact sparse realization by a projected translation

The following lemma does not need nonrealness, but does use nonzero translation binomial coefficients. In particular it applies in characteristic zero.

**Lemma.** Let F be infinite, suppose every polynomial of degree <k splits, and let an n-sequence have support S of size <=k. In characteristic zero every polynomial supported on S splits.

Shift to make the first nonzero index zero; multiplying by a monomial at the end recovers the original support. Write the shifted support as s_0=0<s_1<...<s_l, with l<k and nonzero weights w_i at s_i. The restricted n-sequence through s_j is available at each stage. Prove by induction on j that every polynomial supported in T_j={s_0,...,s_j} splits. For j=0 the result is immediate. Suppose it holds for T_(j-1), and take an arbitrary target g on T_j. If its top coefficient is zero it already splits by induction, so assume g_(s_j)!=0.

Let V_T be the sparse polynomial space on T_j, let W be the diagonal with entries w_i there, and let U_b be translation X->X+b followed by coordinate projection onto T_j, restricted to V_T. It is an upper unitriangular matrix (indices in increasing order). Hence L_b=W U_b is invertible as a linear map, and is *forward* splitting-preserving: translate a split input of degree at most s_j, then apply the restricted n-sequence. We use its formal inverse to set h=L_b^(-1)g, not as a splitting preserver. Its top two coefficients satisfy

    h_(s_j) = g_(s_j)/w_j,
    h_(s_(j-1)) = g_(s_(j-1))/w_(j-1)
                  - binom(s_j,s_(j-1)) b^(s_j-s_(j-1)) h_(s_j).

In characteristic zero the binomial coefficient is nonzero. Since h_(s_j)!=0, choose b in the infinite field such that h_(s_(j-1))!=0. Consequently z_i=h_(s_i)/w_i has z_j,z_(j-1) both nonzero.

It suffices to realize h as the output of the restricted n-sequence on a split polynomial, for then L_b(h)=g splits. Put d=s_j-s_(j-1). The consecutive-gap test (1977 Theorem 2.6) proves that every X^d+A splits. Seek an input (X^d+A) f(X), with f supported on T_(j-1) and A != 0. Matching the retained coefficients of its output to h gives

    z_i = A f_(s_i)+f_(s_i-d)     (i<j),
    z_j = f_(s_(j-1)),

where absent coefficients of f are zero. No output beyond s_j is possible. For A!=0 the first j equations solve successively by increasing index. Let s_(i_0)=s_(j-1), s_(i_1)=s_(j-1)-d, ..., s_(i_(L-1)) be the consecutive predecessor chain through T_(j-1), stopping at the first missing or negative exponent. Its length is L<=j<k. The top equation becomes exactly

    P(A)=z_j A^L - sum_(u=0)^(L-1) (-1)^u z_(i_u) A^(L-1-u)=0.

This is the A4 sparse triangular interpolation, but here no generic target or resultant is needed: the preceding projected translation ensures both leading coefficients z_j and -z_(j-1) are nonzero. In particular P is not a monomial. Removing its highest power of A dividing it gives a nonconstant polynomial of degree <=L<k with nonzero constant term. It splits by hypothesis, so has a nonzero root A in F.

At this A the triangular reconstruction produces f supported on T_(j-1) satisfying every coefficient equation. It splits by the induction hypothesis. The other factor X^d+A splits by the gap test. Their product is a split input of degree at most s_j with output h. Thus h splits, and applying the genuinely forward map L_b proves g splits. This completes the induction. There was no assumption that L_b^(-1), or any inverse diagonal, preserved splitting. Only its explicit finite preimage is shown to split.

The proof also works in any characteristic if the successive retained translation coefficients binom(s_j,s_(j-1)) are all nonzero in F, or when one can use reversal at each induction step to ensure this property after shifting the remaining support. The Lucas-zero obstruction is why the general perfect positive-characteristic sparse case is not claimed here.

## 6. Exact extension theorem and scope

If F is infinite nonreal char0 and not algebraically closed, it is perfect and has finite k. Theorem A gives the full-support geometric or <=k-support alternative. In the first case extend geometrically. In the second apply Section 5: every polynomial supported on S splits, and hence the zero-tail extension preserves splitting for inputs of *any* degree. Conversely each of these two types preserves splitting even as an infinite extension, so its prefix is an n-sequence. The zero sequence is included. The support independence criterion is immediate: a nonzero linear relation among (alpha^s) gives a supported polynomial with a root outside F, and any nonsplit supported polynomial has such a root. This proves Theorem B. In particular the sharp field-uniform extension test depth in this class is m itself, not the large iterated cutoff.

Finite fields were treated in A120's independently accepted finite-prefix classification; imperfect separably closed fields have the A20 classification with no-lookahead criterion. The present theorem covers all infinite nonreal characteristic-zero fields, including those with arbitrarily large minimum irreducible degree. Over perfect positive-characteristic fields it gives the sharp full-support and cardinality bounds, but not universal no-lookahead for small sparse supports. Imperfect nonseparably closed fields with a smaller inseparable defect are covered by the earlier effective cutoff, not the improved threshold here. Formally real characteristic-zero fields require a different argument.

## 7. Formal evidence and review request

[sims/NoLookahead34.lean](../sims/NoLookahead34.lean), blob cf3cd618293ccd84f16e6c5fb4123d8da59f789f, was checked locally using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Ten printed declarations depend only on standard axioms (propext, Classical.choice, Quot.sound, or subsets). They check cancellation in the digit-multiplicativity equation, finite product vanishing and pure-digit extraction, recombination of geometric digits, the nonzero second-coefficient move, the exact chain-Horner identity and nonzero-parameter equivalence, and the parameter polynomial's two nonzero leading coefficients and degree bound. The field-theoretic accessibility, separable density, Lucas, polynomial factorization, and induction bridges are rigorous prose, not a fully kernel-formalized original theorem.

Dependencies: A4 uniform forward complement (exact proof bf5dff07f518db56576eda9fd3498d6bd55b1ea3), A4 finite equal-gap theorem (65064a34e8b0a474c19705a9c4df01ee631476e6), both mathematically independently reviewed; A34's sharp projection and truncation witnesses at the preceding checkpoints (independent review pending). The new contributions are the full commutator obstruction and digit collapse, the sharp finite support bound in all fields with equal arbitrary and separable defect, and the nondegenerate projected-translation lift turning A4's generic sparse realization into exact realization in char0. Request independent review of these precise steps and scoped priority assessment. No original verified count change.
