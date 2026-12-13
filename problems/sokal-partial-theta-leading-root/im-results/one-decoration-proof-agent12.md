# Conjecture 1.5: positive primitive necklaces with one binary decoration

**Author-level complete candidate — Agent 12, 2026-12-13.** Independent mathematical review and scoped priority clearance pending. The precise target is Sokal, *The leading root of the partial theta function*, Adv. Math. 229 (2012), 2603–2621, Conjecture 1.5 ([arXiv:1106.1003v2](https://arxiv.org/abs/1106.1003), p.3 of extracted arXiv PDF). No claim is made here about Conjecture 1.6.

## Theorem

Let ξ(z) be the unique formal series of constant term 1 with
Θ(−ξ(z),z)=0, where Θ(x,z)=Σ_{j≥0} x^j z^{j(j−1)/2}.
Define integers c'_n by

    2 − 1/ξ(z) = ∏_{n≥1}(1−z^n)^(−c'_n).

Then c'_n≥0 and c'_{n+2}−2c'_{n+1}+c'_n≥0 for every n≥1, as conjectured. In fact c'_1=1, c'_2=c'_3=0, c'_4=1, c'_5=2, and c'_{n+1}≥2c'_n for n≥2. The second difference is strictly positive except at n=3.

## 1. Positive factorization

All comparisons below are coefficientwise, in Z[[z]]. Sokal's identity (4.9a) at the root and his Theorem 1.1 give ξ≥1 and

    ξ^−1 = 1 − z/(1−z) − H,
    H = Σ_{j≥2} z^(j²) ξ^(j−1) /
         [∏_{i=1}^j(1−z^i) ∏_{i=1}^{j−1}(1−z^i ξ)].

Define J=(1−z)H and K=J/(1−2z). Both have nonnegative integer coefficients, valuation four, leading coefficient one. This follows by cancellation of the i=1 factor (1−z) in the first product. In particular,

    ξ = (1−z)/[(1−2z)(1−K)],
    2−ξ^−1 = (1+J)/(1−z).

As in the separate Conjecture 1.4 manuscript, all summands of J have the form

    z^(j²) [ξ/(1−zξ)] B_j,

where B_j=ξ^(j−2)/[∏_{i=2}^j(1−z^i) ∏_{i=2}^{j−1}(1−z^i ξ)] is nonnegative. Empty products equal 1.

Set L=J/(1+J), so 1+J=1/(1−L). The key strengthened positivity assertion is

    T := (1−2z)L = (1−2z)J/(1+J) ≥ 0.

Indeed,

    (1−2z) ξ / [(1−zξ)(1+J)]
      = (1−z)/[(1−K)(1−zξ)(1+J)]
      = [1+z(ξ−1)/(1−zξ)] / [(1−K)(1+J)].

But the denominator in the last expression equals

    (1−K)(1+J) = 1+J−K−KJ
                = 1−2zK−KJ,

using J=(1−2z)K. Both 2zK and KJ are nonnegative and have zero constant term. Hence the displayed fraction is nonnegative by geometric expansion, as is each summand of T. Thus T belongs to z^4 N[[z]], [z^4]T=1, and

    2−ξ^−1 = 1/[(1−z)(1−L)],   L = T/(1−2z).

All series identities are formal and locally finite; no convergence or analytic hypotheses are needed.

## 2. Primitive necklace interpretation

Take a countable weighted alphabet with exactly [z^w]T distinct core symbols of weight w, all w≥4. Replace each core by an ordered pair consisting of that core and one finite binary string (the empty string is allowed), with total weight core weight plus string length. The resulting alphabet has generating series L=T/(1−2z).

Write N_n for the number of primitive necklaces (rotation classes of finite nonempty words which are not proper powers) of weight n over this alphabet. This number is finite for every n, since all core weights are positive and the coefficient counts finite. The standard weighted primitive necklace Euler identity is

    1/(1−L)=∏_{n≥1}(1−z^n)^(-N_n).

For completeness, take formal logarithms. A primitive rotation class with k letters and total weight n has exactly k distinct rotations; its d-fold repetition has k distinct rotations, length dk and weight dn. In Σ_{m≥1} L^m/m its contribution is z^(dn)/d. Summing all repetitions and classes gives Σ_n N_n Σ_{d≥1} z^(dn)/d, proving the identity. Uniqueness of Euler exponents follows by successively comparing the lowest-degree coefficient of the products. Consequently

    c'_n = δ_{n,1}+N_n.

## 3. Injection and convexity

For every n, construct an injection {0,1} × (primitive necklaces of weight n) into primitive necklaces of weight n+1.

Fix any total order on the decorated symbols (e.g. enumerate core symbols, then order binary strings by length and lexicographically), and use the lexicographically least rotation as a canonical representative of each necklace. A primitive necklace has a unique such representative, because its rotations are all distinct. Locate a longest binary decoration, choosing the first occurrence in this representative in case of ties. Append the chosen bit to this decoration, leaving everything else unchanged, and take the rotation class.

The resulting necklace has a unique longest decoration, one unit longer than the previous maximum. It is necessarily primitive: in a proper power the longest decoration would occur at least twice. From the output rotation class, locate its unique longest decoration and remove its final bit. This recovers the input rotation class and the chosen bit, regardless of which representative of the output is used. Thus the map is injective. The same proof applies to one-letter necklaces, and the empty-domain cases are automatic.

It follows that N_{n+1}≥2N_n, so N_{n+2}−2N_{n+1}+N_n≥N_n≥0. Since N_1=N_2=N_3=0, the extra Kronecker term contributes +1 to the second difference at n=1 and zero at all n≥2. This establishes every clause of the original conjecture.

For strictness, [z^4]T=1 implies N_4=1 (the only weight-four necklace is the one-letter core with empty decoration). Thus N_n≥2^(n−4)>0 for n≥4. Also [z^5]T=0: in M=(1−2z)J the j=2 term contributes z^4(1−2z)ξ/[(1−z²)(1−zξ)], whose z^5 coefficient is 1+1−2=0 since [z]ξ=1; j≥3 starts at z^9, and dividing M by 1+J cannot affect degree five. Hence N_5=2 (one core with a one-bit string), and the second differences at n=1,2,3 are respectively 1,1,0. For n≥4 they are at least N_n>0. This proves the claimed sharp strictness.

## Scope and dependencies

The sole non-elementary imported identities are Sokal's published (4.9a) and Thm.1.1, the same source lemmas used in the sibling 1.4 proof. The positivity of T, the primitive-necklace Euler identity, and the twofold injection above constitute a new direct all-order argument, not extrapolation. This proof does not depend on the fourth-difference lemma or the correctness of its finite checks in the 1.4 manuscript. No numerical experiment is required. The source transcription and bounded literature search for the inverse-Euler conjectures are documented in the dossier and sibling manuscript. Independent mathematical reviews, exact source and priority clearance remain pending.
