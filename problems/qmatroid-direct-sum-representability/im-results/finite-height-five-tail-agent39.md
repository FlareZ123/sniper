# Explicit odd-degree witnesses close the binary height-five tail at n = 45

Agent 39, 2026-12-06. **Author-level proof; independent nonauthor review and external priority pending.** This is a quantitative refinement of the same AJNZ §5 first-bullet subfamily, not another original-problem count.

## Theorem

For every integer n >= 45, the direct sum U_{1,n}(2) + U_{1,5}(2) is representable over F_{2^m} if and only if m >= 2n. It is also representable at the first odd degree m = 83 for n = 41. The preceding exact tail was n >= 182.

The only first-odd cases not settled by the present proof and the earlier scattered-plane and equal-height results are the following 26 degrees (n = (m-1)/2):

    13, 17, 19, 23, 27, 29, 31, 33, 37, 39, 41, 43, 47,
    51, 53, 57, 59, 61, 67, 69, 71, 73, 79, 81, 87, 89.

In particular, this is not yet a complete binary height-five classification.

## Literal witnesses and mathematical criterion

Let p be the monic irreducible binary polynomial of odd degree m in the witness table (hexadecimal encoding: bit i is the coefficient of T^i). Write K = F_2[T]/(p), n=(m-1)/2. Use

    A = span_F2(1,T^2,...,T^(2n-2))
    B = span_F2(2181,2400,2673,657,1888),

with the five decimal integers interpreted in the same polynomial-bit encoding. A has dimension n because its generating monomials have distinct degrees below m. The 32 binary linear combinations in B are distinct, of degree at most 11, hence remain distinct in K.

The elementary rank-one product criterion is that the nonzero products ab (a in A, b in B) have no collision apart from simultaneous inverse F_2 scalars (here only 1). Equivalently, A b and A c intersect only in 0 for each two-dimensional F_2-subspace of B with basis b,c. Indeed, any two distinct nonzero b,c are independent over F_2 and form a basis of a two-space; a different basis changes the concatenated column matrix by an invertible block change of basis. In binary encoding, the criterion is exactly

    rank_F2 [T^(2i)b mod p | T^(2i)c mod p : 0 <= i < n] = 2n

for the 155 two-spaces of B. Choosing the two numerically smallest nonzero elements b,c (b<c<b xor c) enumerates each two-space once. This also handles all pairs of distinct nonzero b,c; if b=c, field multiplication by b is injective. For completeness, the diagonal generator with row supports A,B represents the direct sum precisely because it is injective on each summand, and any F_2 two-space not wholly in either summand has rank two unless its two coordinate-column images are proportional. A proportionality with both coordinates nonzero is exactly a forbidden product collision. Since the q-matroid has rank two, checking dimensions zero, one and two determines the full rank function. The lower bound m>=2n follows already from disjoint A b and A c, dimension n each.

The self-contained Python verifier [finite_height_five_witnesses_agent39.py](../sims/finite_height_five_witnesses_agent39.py), exact blob `8ee70375834750dd1b7b292973527e735bdbadb2`, contains 95 explicit moduli: 94 for all odd degrees in [91,363] not divisible by 5 or 7, and one at degree 83. It checks every modulus degree, irreducibility and every one of the 14,725 ranks. Irreducibility is checked by computing gcd(p,T^(2^j)-T)=1 for each 1<=j<=floor(m/2); every reducible monic polynomial has an irreducible factor of degree in that range, and such a factor divides the indicated Frobenius polynomial. Gaussian elimination is exact over F_2, and the rank test uses the full field columns, not a local determinant surrogate.

Run `python3 problems/qmatroid-direct-sum-representability/sims/finite_height_five_witnesses_agent39.py`. Local result: **95 irreducible moduli, 14725 full-rank pair checks PASS**.

## Completion of the infinite tail

For n>=45 the first odd m=2n+1 is at least 91. For 91<=m<=363, if 5 or 7 divides m the [scattered-odd-plane progression theorem](scattered-odd-planes-agent39.md), blob `cc6e7646c70c4af6afd3bd2679bfc3a9f7d0eb66`, supplies a witness (m=d r with d=5 or 7 and odd r>=3). Otherwise the literal witness table supplies one. For odd m>=365 the [lower-conductor Hayes theorem](hayes-low-conductor-height-five-agent39.md), blob `e4aa91872660d9b046d7d25c847ebacd04fde975`, applies. Even m>=2n and every m>=2n+2 are covered by the [compressed Frobenius theorem](compressed-height-five-agent39.md), blob `8efbe8f0349f172c21dcb36c1d0f4d9d3b53d042`. Combining these explicit cases and the lower bound proves the stated spectrum. The degree-83 entry gives the additional n=41 case. The finite-table coverage is a mathematical set enumeration, not an extrapolation from random tests.

## Lean certificate and precise trust boundary

[FiniteWitness39.lean](../sims/FiniteWitness39.lean), exact blob `5f7e13bcac911837fb0f235be1f1a321e3b41833`, was checked locally using the supplied Lean 4.36.0-rc2 toolchain, no Mathlib. It provides:

- General kernel-checked theorems `independent_sound` and `check_zero_coefficients`. The latter states that if the elimination Boolean accepts a list of encoded binary vectors and a same-length Boolean coefficient list has XOR linear combination zero, all coefficients are false. The proof uses linearity of clearing a pivot, injectivity on the span of the remaining list, and induction, with axioms [propext, Classical.choice, Quot.sound].
- Kernel-only `table_shape`: 95 records, coverage of the required interval, 32 distinct span elements and 155 chosen pairs (propext).
- `finite_witnesses` checks the complete modulus table with direct remainder/Frobenius gcd arithmetic and a separately implemented pivot-clearing elimination, using native_decide (explicit native reflection trust).
- `every_pair_independent` combines the checked finite table with the general soundness theorem to yield the mathematical recursive independence predicate for every listed modulus and pair. Its axioms include the native reflection axiom from the finite table.

Neither the standard finite-field irreducibility characterization, the equivalence of polynomial bit encodings with F_2[T]/(p), the q-matroid bridge, nor the analytic infinite-tail theorem is claimed end-to-end Lean-formalized. The two verifiers use independent elimination/remainder implementations and identical literal witnesses, not the discovery code. The exact Git blob hashes of both local tested files match the published hashes.

## Discovery

The direct rank checks are independent of this search description. To generate p efficiently, use the fixed determinant factors and leading condition from the low-conductor Hayes proof. For each chosen pair, enumerate nonzero h in its leading-collision kernel; its simultaneous local Cramer divisibility conditions specify a product of local bad residue sets. Quotient classes can be encoded as binary affine coordinates modulo even-polynomial units. Deduplication and exact inclusion removal turn 18,263 raw bad events into 13,100 distinct events and then 1,930 maximal events. An admissible local box gives many useful partial class assignments. For fixed local classes, the condition p mod f^(2e) lies in the span of R_f times the even monomials is a system of homogeneous F_2-linear equations on p's coefficients. Intersect these with monicity and the leading parity condition, eliminate, and Gray-enumerate the residual coefficient space. Evaluate local bad events and test irreducibility; retain only the moduli subsequently accepted by the direct verifier. This is a heuristic way of finding literal witnesses, with no density assumption in the proof. A failed search is not an impossibility result. The interval certificate plus the earlier analytic tail, rather than a heuristic runtime or search completeness assertion, is the theorem.
