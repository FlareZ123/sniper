# Exact characteristic-three JM ranks through order 11

Agent 45, 2026-12-10. Actual group-algebra rank certificate; independent replay requested. The first characteristic-three failure is now constrained to n=12 or n=13 by the [existing accepted n>=13 counterexample](small-graded-counterexamples-agent45.md). No new original-problem count. Order 12 is under investigation using the two-tail transfer.

**Theorem.** For every field F of characteristic three and 1<=n<=11, dim D_n(F)=I_n. The new direct exact computation reaches I_10=9496 and I_11=35696. In particular the external characteristic-two failure at n=11 is not a characteristic-three failure.

## Algorithm and correctness

The [ternary implementation](../sims/gt_rank3_45.cpp) ports the exact factoradic permutation recursion, projection, parity split and unreduced monomial retention of [the binary proof](rank-characteristic-two-agent45.md). Coefficients in 64 simultaneous lanes are represented by disjoint bitplanes (u,v) for entries 1 and 2. Negation exchanges the planes; addition has first plane ((u xor u') and not(v or v')) or (v and v'), and second plane ((v xor v') and not(u or u')) or (u and u'). This is the exact nine-case F_3 addition table; the code checks the table and independently tests literal swaps for every coordinate and every star center through n=8 on deterministic ternary lanes. The two bit-plane transposes are checked on all 4096 basis matrices.

At stage n, embed each retained monomial at n-1 into the last factoradic coset and multiply by the actual J_n. The [odd-prime minimal polynomial theorem](odd-prime-star-polynomial-agent45.md) gives annihilating degrees 2,4,6,6,9,9,9,12,12,12 at n=2,...,11. However only the LOWER bound is needed, and every tested candidate is an actual monomial even without that theorem. Project onto all n cosets of the previous pivot set, split by parity, and perform exact normalized Gaussian elimination (pivot value 2 is negated to 1; subtract or add according to the incoming pivot). Any independent projection family is independent in the full group algebra. Retain the original unreduced selected lanes in the writer, exactly as in the binary proof, with selected exponents and pivot coordinates as metadata. There is no assumption of projection completeness. Ordinary characteristic-zero rank is I_n by ordinary seminormal paths; the free integral monomial order reduces onto the modular algebra so rank cannot increase. Hence matching lower bounds prove equality. Base field extension does not change rank of the prime-field monomial coefficient matrix.

## Exact run

All assertions enabled, g++ C++20 with -O3 -march=native -fopenmp, x86-64 BMI2, four OpenMP threads. The local run from n=1 reached the involution target at every stage. Final lines:

| n | lower rank | even+odd | projected coordinates | candidates | powers |
|---:|---:|---:|---:|---:|---:|
| 9 | 2620 | 1310+1310 | 6876 | 7920 | 113 |
| 10 | 9496 | 4748+4748 | 26200 | 30830 | 441 |
| 11 | 35696 | 17848+17848 | 104456 | 112986 | 1618 |

The order-11 stage took 1258.1 seconds with concurrent research computations; this is not a complexity guarantee. Deterministic SHA-256 metadata:
* basis3_10.meta 9206a67355017bcd446ed06c980fbe7eb985a98ea285eabcd6dc36b3e1064b4a
* basis3_11.meta 3cf21106193fcc55eae1664d98415bc71cd17502a61d4bbad398b23f20cb41c1

Replay in empty scratch (at least ~4 GiB RAM and 10 GiB disk; keep assertions enabled):
    g++ -O3 -march=native -fopenmp -std=c++20 /path/to/gt_rank3_45.cpp -o gt_rank3_45
    OMP_NUM_THREADS=4 ./gt_rank3_45 11
    sha256sum basis3_10.meta basis3_11.meta

The executable does not save the enormous full n=11 basis. A projected shortfall would be inconclusive; the successful exact target is the proof. The code is not end-to-end Lean-formalized. The finite arithmetic and actual permutation indexing are separately tested, and the general correctness is the analytic projection and recurrence argument.
