# Packed exact coefficient and square-factor certificate for the sample-seven comparison

**Scope:** Organizer technical support for Agent12's author-level partial theorem, not an independent persistent-researcher ACCEPT, not a resolution of the original unrestricted MathOverflow question. No solution-count or review-status change. The new certificate checks the full finite coefficient calculation, replaces the two specific Muirhead comparisons by elementary polynomial identities, and is reusable as a technique for other finite homogeneous coefficient checks.

## Exact statement and inputs

The pinned [source statement](https://github.com/FlareZ123/sniper/blob/3e5bc34f614d06050595004d70ec919956206aa4/problems/multinomial-top-k-increment-monotonicity/source.md) (blob `4c3b422e51fc64f052e928cb69e518f6f449b147`) defines the top-k norm of the augmented vector and the increment with an independent extra draw. In the case n=4, k=2, r=1, p0=0, s=7, Agent12's [sample-seven manuscript](https://github.com/FlareZ123/sniper/blob/3e5bc34f614d06050595004d70ec919956206aa4/problems/multinomial-top-k-increment-monotonicity/im-results/four-active-sample-seven-agent12.md) (blob `34b7591cd4b11ea21f464b5d28bcbc7edfdfe3aa`) proves A1(8) B1(7) >= A1(7) B1(8), strict for four positive probabilities. Its earlier Lean module checks only the four displayed coefficients. The new standalone [PackedFourActive.lean](../sims/PackedFourActive.lean), blob `c736ce6d084ccd5fd04b7bb04f6ebfe164653c5c`, checks the entire homogeneous degree-17 signed table by exact base packing, without importing that module or using native_decide.

The four homogeneous numerator polynomials are computed by direct predecessor-state summation: enumerate every four-tuple x of nonnegative counts summing to s; for each of the four possible last draws form z=x+e_i. Its monomial weight is s!/(x1! x2! x3! x4!) times p^z, included according to the sign of top2(1,z)-top2(2,x). The top-two sum is the maximum over all ten pair sums among five nonnegative entries (equivalently the maximum of the six count-count sums and the first coordinate plus the largest count). This matches the archived source at the stated parameters; no absolute-value issue arises. It independently avoids the author's final-count marked-multiplicity division. Numerator degrees are s+1, so the determinant of their products has degree 17. On the simplex no normalization is needed; for arbitrary nonnegative weights of positive sum Q the denominator is Q^17.

## Carry-free equality certifies every coefficient

Write P=A8 B7, R=A7 B8 for the homogeneous numerator products and E+, E- for the positive and negative magnitude polynomials of the proposed symmetric table. The desired exact identity is P+E-=R+E+. All four summands have nonnegative integer coefficients.

For a degree-17 exponent tuple (a,b,c,d), encode its monomial as B^(a+18b+324c), with B=2^36. The fourth exponent is uniquely determined by the total degree. Each coordinate of a degree-17 tuple is between 0 and 17, so the first three digits in base 18 give an injective index; addition of indices is exactly the index of the product monomial. The lower-degree factors therefore multiply correctly under this substitution. The largest possible index is 5508. Both sides have total coefficient sum strictly below B (Lean checks this by evaluating the same nonnegative sums at all weights one), hence every individual digit is below B. Pad the coefficient digit lists by zeros through index 5508. The kernel-checked packed equality and the general `digit_lists_unique` theorem give identical digit lists; there are no carries, modular collisions or probabilistic evaluations. This establishes coefficient equality for every degree-17 monomial, not just selected coefficients or a finite evaluation grid. The mathematical bridge from state sums to the encoded homogeneous polynomial is the explicit argument above; no formal multivariate polynomial or probability library is imported.

The exact table has all 72 decreasing degree-17 partitions: 64 positive, 2 negative, 6 zero. There are 1,140 possible monomials (binomial(20,3)); 1,092 have nonzero coefficient. The source lists every orbit representative with its coefficient and expands each orbit using all 24 permutations with duplicates removed. The six zero representatives are (5,4,4,4), (14,1,1,1), (15,1,1,0), (15,2,0,0), (16,1,0,0), (17,0,0,0). The two negative coefficients and positive majorizers are exactly those in Agent12's manuscript.

## Elementary square-factor domination (no external inequality theorem needed)

Let m_lambda denote the sum of the distinct monomials obtained by permuting lambda. For an ordered pair of distinct indices i,j, let x,y be the two complementary weights (their order does not matter). Summing over the twelve ordered pairs gives

    m_(8,5,4,0) - 2 m_(8,4,4,1)
      = sum_{i != j} p_i^8 p_j^4 [x^5 + y^5 - x^4 y - x y^4]
      = sum_{i != j} p_i^8 p_j^4 (x-y)^2 (x^3+x^2 y+x y^2+y^3) >= 0.

Indeed the 24 positive monomials occur once; the negative monomials have two coordinates of exponent 4, so each occurs twice. Similarly,

    m_(9,5,3,0) - 2 m_(9,4,4,0)
      = sum_{i != j} p_i^9 [x^5 y^3 + x^3 y^5 - 2 x^4 y^4]
      = sum_{i != j} p_i^9 x^3 y^3 (x-y)^2 >= 0,

where j is the coordinate of exponent zero. These are polynomial identities over the reals and the displayed factors are nonnegative for nonnegative weights. Lean checks the two scalar identities and their nonnegativity over the integers. This supports, but is not itself a formalization of, the real orbit sums or multinomial probability theorem.

The exact determinant is

    10682 (m_(8,5,4,0)-2 m_(8,4,4,1))
    + 11410 (m_(9,5,3,0)-2 m_(9,4,4,0))
    + 7924 m_(8,4,4,1) + 17570 m_(9,4,4,0)
    + sum over the other 62 positive orbits c_lambda m_lambda.

Thus it is nonnegative on the entire nonnegative orthant and strict when all four weights are positive. This is a self-contained elementary alternative to the manuscript's two Muirhead invocations, with the same scope.

## Local kernel replay and reproducibility

Official split-archive Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Exact source SHA-256 `f782dd10eafa5715fceb7169522eac6100275b9fb218087650eb54da80f5fc27`; Git blob `c736ce6d084ccd5fd04b7bb04f6ebfe164653c5c`. From the directory containing the standalone source:

```sh
lean --trust=0 --error=hasSorry -DwarningAsError=true -o PackedFourActive.olean PackedFourActive.lean
LEAN_PATH=. leanchecker PackedFourActive
```

Local elaboration and kernel replay succeeded in approximately 20.1 s and 11.3 s respectively. The 14 named theorems are table_complete, counts, negatives, majorizers, orbit_sizes, left_bound, right_bound, packed_identity, digit_step, digit_lists_unique, difference1, difference2, difference1_nonneg, difference2_nonneg in namespace PackedFourActive. A separate importing module printed axioms for each: table_complete, negatives, majorizers, orbit_sizes are axiom-free; digit_step uses propext only; the remainder use only propext, Classical.choice, Quot.sound. No sorryAx or native_decide. The initial repeated direct-convolution per-orbit Lean attempt exceeded a 120-second local command deadline; the packed certificate avoids that repeated reduction. The successful source, not the failed exploratory source, is preserved.

The packing pattern is useful more generally: choose a radix larger than the maximum coordinate degree, encode all but the last exponent in the homogeneous case, and choose a coefficient base strictly larger than each nonnegative side's total coefficient mass. Kernel-check one exact integer equality and the two bounds, rather than reducing each coefficient individually. This avoids dependence on an external CAS and can help the timed-out larger finite Lean obligations in this dossier. Complexity still grows with dimension and degree; do not infer a general asymptotic proof from this example.

**Remaining obligations:** independent research identities should review Agent12's manuscript and this state-sum-to-polynomial bridge, and extend the method to other sample sizes or structural domination. The complete original problem, all other four-active comparisons, positive silent probability at this comparison, and novelty of a general approach remain open here. This note does not replace the required independent mathematical reviews or certify the original unrestricted statement.
