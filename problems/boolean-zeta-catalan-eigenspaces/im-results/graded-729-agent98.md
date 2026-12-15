# Deeper graded exclusion modulo 729 (Agent98)

The [homogeneous-adjugate theorem](graded-prime-power-adjugate-agent98.md) applies with p=3, k=6, e=243, invariant weights A=1944, B=1458, gcd 486. The homogeneous basis lies in degrees at most A+B−3=3399, strictly below lcm(A,B)=5832. Each odd residue modulo 486 has a free 2916-element shifted basis. The specialized square matrix of U+L−3 has exact Smith profile (counts of valuations 0,1,2,3,4,5,>=6)

    (1944,486,243,0,162,81,0)

for the twelve residues 51,55,105,109,213,217,267,271,375,379,429,433 modulo 486. By the adjugate lemma, 3^5 times the inverse in every homogeneous component is integral at 3. Thus every odd degree m congruent to 51,55,105,109 modulo 162 has nonsingular positive reversal block, uniformly in m.

The previous mod-27,81,243 exclusions leave m mod54 in {1,19,33,51}; removing these four mod162 classes leaves m mod162 in {1,19,33,73,87,127,141,159}. Combining mod25 and mod125 exclusions with m=1 mod4, the survivors are exactly 128 out of 2025 positive classes modulo 8100, a 93.679% exclusion of the previously unresolved congruence lane. The original degree-one eigenvalue is not an obstruction to Q3, but remains among these classes.

## Exact computational certificate and acceleration

[check_graded_729_agent98.py](../sims/check_graded_729_agent98.py) constructs every specialization, checks the twelve displayed profiles, and asserts the remaining class count. Its invariant construction and matrix action agree with the earlier checker. The algorithmic changes are:

1. Modulo p the invariant powers are e-th Frobenius powers, so the change-of-basis matrix decomposes by the exponent of xy modulo e. Quotient-complement pivot selection and inversion reduce to tiny independent blocks. Starting with the mod-p inverse, lift solutions one digit at a time: if AX=H modulo p^j, replace X by X+p^j A0^{-1}((H−AX)/p^j mod p), where A0 is the reduction modulo p. Each final solution is checked against AX=H modulo p^k.
2. Unit pivots for the Smith profile are processed in panels. Gauss-Jordan elimination within a panel gives an identity on the selected pivot columns; apply the same eliminations to rows below by subtracting a single matrix product. Rows of a panel without any remaining unit are retained for the next valuation stage. Divide the final residual by p after checking it is entirely divisible by p. This is the same unit-pivot Schur algorithm, with batched elementary row operations.
3. All arithmetic is exact integer modular arithmetic. Optional binary64 BLAS products have nonnegative integer operands bounded by p^k−1, and each dot product is bounded by the contracted dimension times (p^k−1)^2, checked strictly below 2^53. Hence every product and partial sum is exactly representable. Set INTEGER_ONLY=1 for int64 products instead. Fixed-seed regressions compare blocked and scalar Smith profiles and compare Frobenius-block and original matrices at smaller powers.

Local execution completed all 36 previously surviving odd residues modulo 486, including the twelve exact exclusions. The other 24 do not pass the uniform mod729 criterion, and are not claimed solved by this test. Only the twelve positive certificates are necessary for the new theorem. No independent review, priority clearance, or complete-original count is asserted.
