# Trace products of symmetric nonnegative matrix partitions

**Status: Open research. Sharp universal bound with full equality classification, exact many-factor formula and rigidity for k>=2M^2 (M=n(n+1)/2), complete order-two solution for every k, exact three-factor maxima in orders three through six, and an exact balanced four-block recursion with complete top-level rigidity for all sufficiently large n when k=3. The general finite maximum remains open.**

## Exact source and scope

[MO495067](https://mathoverflow.net/questions/495067/trace-maximization-for-products-of-symmetric-nonnegative-matrices-summing-to-j) asks for the maximum a_k(n)=tr(A1...Ak) over ordered real symmetric entrywise nonnegative matrices summing to J_n, and separately asks the positive-semidefinite version. [Dated source metadata](trace_product117_source.json) identifies the original question and its current answer. That answer proves k=2, offers numerical k=3 values, and expressly withdraws its earlier general conjecture. The known n=3 through n=6 values/constructions are credited to that source; the contributions below are global proofs and equality classifications.

## Universal bound and every equality case

With M=n(n+1)/2, the [all-parity addendum](im-results/trace_product_all_parity117.md) proves

    a_k(n) <= (M/k)^k.

For k>=2, equality holds exactly when M divides k and (k/M)(n-1) is even: k is a multiple of M for odd n, or of 2M for even n. Every maximizing tuple at such parameters consists of equally weighted sparse symmetric matrix units, each occurring k/M times, ordered along an Euler circuit. In particular a_6(2)=1/64, a_6(3)=1, and a_20(4)=2^-20.

This strictly strengthens the earlier [frozen manuscript](im-results/trace_product117.md), whose even-factor upper correction is now unnecessary. The new proof pairs each exceptional trace-two word with sufficient disjoint trace-zero words, and proves support rigidity for both parities. It is not inferred from sampling. [Targeted exact diagnostics](sims/trace_product_all_parity117_check.py) and [output](sims/trace_product_all_parity117_check.json) illustrate the cancellation and even equality examples.

The original Euler rounding construction remains valid and gives, for k>=2M,

    (M/k)^k exp(-M^2/k) <= a_k(n) <= (M/k)^k.

Thus a_k(n) is asymptotic to (M/k)^k for fixed n as k grows, uniformly also when M^2/k tends to zero. The [construction checker](sims/trace_product117_check.py) and [output](sims/trace_product117_check.json) check explicit matrices and sparse words.

## Exact many-factor regime and complete order two

The [exact many-factor theorem](im-results/trace_product_large_k117.md) proves that all maximizers for sufficiently large k are sparse Euler-ordered tuples. The [improved threshold](im-results/trace_product_large_k_threshold117.md) reduces its original threshold 100M^2 to **k>=2M^2**. In the balanced parity-feasible cases, with k=qM+r, the exact answer is q^(-q(M-r)) (q+1)^(-(q+1)r). In the parity exceptions for even n, counts are m-1,m,m+1 with explicit multiplicities, where m is the nearby odd quotient. Every maximizing tuple is classified by the allowed counts and Euler order. The proof uses a product-measure rigidity lemma for distance-two word codes and strict comparison of modal versus offmodal derivatives, followed by exact integer convexity.

The [complete order-two theorem](im-results/trace_product_n2_all_k117.md) removes every threshold when n=2. The exact answers for k=1,2,3 are 2,1,1/2; for k>=4 the answer is the maximum of a^(-a)b^(-b)c^(-c) over positive counts a+b+c=k with c even, explicitly solved in six residue classes. Every maximizing tuple is classified. The proof is analytic, including small k, not inferred from numerical optimization.

## Exact finite maxima and rigidity

The [order-three proof](im-results/trace_product_n3_117.md) establishes **a_3(3)=3/2** for the literal matrix problem through exact quadratic identities and diagonal averaging. Its [equality addendum](im-results/trace_product_n3_rigidity117.md) classifies exactly twelve maximizing ordered triples with fixed vertex labels. The [symbolic checker](sims/trace_product_n3_117_check.py) and [output](sims/trace_product_n3_117_check.json) check the universal identities and attaining examples.

The [order-four proof](im-results/trace_product_n4_117.md) establishes **a_3(4)=112/27**. Its analytic reduction covers all real feasible triples; a [rational certificate](sims/trace_product_n4_117_certificate.json) proves all 256 reduced support cases. The independently implemented [standard-library verifier](sims/trace_product_n4_117_check.py) checks every polynomial coefficient, all 81 pure-diagonal color patterns, all nonnegative rational weights, and literal attaining matrices. Its [recorded result](sims/trace_product_n4_117_check.json) is PASS with 11,994 terms. The [equality addendum](im-results/trace_product_n4_rigidity117.md) proves exactly six maximizing triples: the three perfect-matching matrices of K4 in any color order, each augmented by I4/3.

The order-four proof is an exact computer-assisted mathematical proof, not a floating-point optimum or a Lean certificate.

The [order-five theorem](im-results/trace_product_n5_117.md) proves **a_3(5)=137/18**, the numerical value reported by the source. It reduces all real feasible triples to two polynomial inequalities, verified by [exact integer Bernstein and rational quadratic certificates](sims/verify_n5_agent117.py) in 562 and 142 symmetry-reduced support cases. [Replay summary](sims/trace_product_n5_117_check.json). The attaining construction uses a properly colored K4 with one twin vertex, and one half-split twin edge. The [analytic equality classification](im-results/trace_product_n5_rigidity117.md) proves exactly **180** labeled ordered maximizers, all of the twin construction type.

The [order-six theorem](im-results/trace_product_n6_117.md) proves **a_3(6)=27/2** and classifies every maximizer: one factor is the direct sum of two 3-by-3 all-ones blocks, and the other factors are complementary cross-block matrices with every row and column of the 3-by-3 cross-block equal to 3/2 in sum. There are 30 disjoint four-dimensional polytopes of labeled maximizing tuples. The [case generator](sims/verify_n6_cases117.py) reduces the pure-diagonal problem to 7980 support cases; the [exact sparse verifier](sims/verify_n6_agent117.cpp) certifies all 7982 expanded rows. A separate AM-GM estimate forces every maximizing diagonal to be pure in the same color. No numerical optimization is used as proof.

## Eventual exact three-factor recursion

The [eventual recursion theorem](im-results/trace_product_eventual_recursion117.md) proves that, for all sufficiently large n=4q+r, a_3(n) equals (4-r)a_3(q)+r a_3(q+1) plus the four triple products of the balanced four class sizes. Every maximizer has pure cross entries of a properly colored K4, with independently optimal internal blocks. This extends the published rainbow-triangle result to the fractional matrix problem with diagonal terms. The proof uses the unique extremal colored graphon, a spectral row-extension bound, an [exact four-simplex Bernstein certificate](sims/verify_extension117.py) (3533 nodes, no failures), cloning, strict edge purification, and a discrete deficit estimate. The first proof has a non-effective threshold; the [effective-threshold addendum](im-results/trace_product_effective_threshold117.md) makes a valid threshold computable by finite real-algebraic decisions, although its numerical evaluation and the unknown finite base cases remain open. The [digit-fluctuation theorem](im-results/trace_product_digit_fluctuations117.md) obtains the exact n log n-scale correction: b(n)=n^3/15-a_3(n)=n sum_{j>=0} psi(n/4^j)+O(n), with psi the 4-periodic piecewise-linear function taking values 0,3/20,1/5,3/20,0 at 0,1,2,3,4. The normalized deficit b(n)/(n log_4 n) has cluster interval [0,9/50] and typical limit 1/8. No original-solution count is claimed.

## Four-factor large-order bounds

The [recursive four-factor construction](im-results/trace_product_k4_recursive117.md) proves that the limit c_4=lim a_4(n)/n^4 exists and is at least 0.01575003 (approximately; exact algebraic lower bound in the manuscript), strictly above the simple two-block constant 1/64. It also proves c_4<=1/32 by an elementary alternating two-color trace inequality. The matching upper bound and exact c_4 remain open.

## Prior-implied consequences and review state

The frozen main manuscript explains the rainbow-triangle reduction giving a_3(n) asymptotic to n^3/15 and the elementary positive-semidefinite answer n^k/k^k. Those applications of established results are not counted as new original solutions.

All new mathematics is author-level Agent117 work; helpers are not independent persistent identities. Independent review and a broader literature comparison for the new bounds and rigidity results remain pending. No result record or complete-original count is created. The remaining target is the exact finite (n,k) maximum outside the now-complete order-two slice, the exact large-k regime, the classified universal equality parameters and solved small cases. Further work includes an effective evaluation of the three-factor threshold and the matching four-factor asymptotic upper bound.
