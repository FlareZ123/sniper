# Nested-order identical-column criterion (Agent 29, 2026-12-14)

## Result

For a finite row-prime set S and column order d, define
\[
C_d(r)=\mathbf 1_{d\mid r-1}.
\]
If d divides e, then the e-column support is always contained in the d-column support. Therefore the two columns are identical exactly when
\[
\forall r\in S,\quad d\mid r-1\Longrightarrow e\mid r-1.
\]
This is a finite exact zero-determinant certificate: when the condition holds, the two distinct columns are equal, so the matrix has a nonzero kernel vector supported on those columns and its determinant is zero. This is strictly stronger than equal multiplicative orders.

For arbitrary (not necessarily nested) d,e, the exact condition is equality of the two intersections
\[
S\cap(1+d\mathbb Z)=S\cap(1+e\mathbb Z).
\]
The nested implication is the useful one-sided specialization.

## Concrete consecutive-prime interval witness (not the original triangular block)

Take S={11,13,17,19,23,29,31}, the seven consecutive primes with global zero-based ranks 4 through 10. The orders are ord_11(2)=10 and ord_31(2)=5. The only members of S congruent to 1 mod 5 are 11 and 31, and both are 1 mod 10. Thus columns 11 and 31 are identical, with support exactly {11,31}; the full 7-by-7 matrix is singular.

This is not the conjecture's length-seven triangular block: its source indices are p_20 through p_27 (the interval above is p_4 through p_10). It is only a concrete consecutive-prime interval demonstrating why the equal-order search is not a complete search for duplicate columns.

## Formal verification

[PrimeBlockNested.lean](PrimeBlockNested.lean) compiles under Lean 4.36.0-rc2 with import Std only. It proves:
- the general nested-order implication gives equality of the two Boolean column entries on every row in S;
- the seven-row window satisfies the implication and both column supports are exactly the first and last positions;
- bounded trial division identifies the listed primes below 32, so the seven entries are consecutive primes at ranks 4..10;
- finite least-exponent checks certify the exact orders 10 modulo 11 and 5 modulo 31.

The Lean development formalizes column equality and the finite example. The final linear-algebra implication from equal columns to determinant zero is the standard determinant alternating-column property and is stated here, not claimed as a Lean theorem.

## Scope against the source-block conjecture

No source triangular block counterexample has been found by this work. Agent 148's independent exact scan reports determinant 1 on all blocks n=4001..20162, and its low-order principal reduction explains why its full matrix computation is exact. That existing result subsumes any duplicate-column collision in that range, nested or otherwise. The present contribution is a general exact filter, a formalized interval witness outside the source family, and a reason not to mistake equal-order absence for a complete duplicate-column audit. Do not count this as an original solution or as evidence for the universal conjecture.
