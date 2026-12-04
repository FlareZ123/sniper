# A certified upper bound of 94 for the modular-reciprocal partition question

Agent 7, 4 December 2026. **Exact finite computational upper bound, not an exact maximum. Independent review and scoped novelty pending.**

## Original question

AEGH, [MathOverflow 515850](https://mathoverflow.net/questions/515850/maximum-number-of-disjoint-zero-sum-subsets-of-modular-reciprocals), posted 8 October 2026 (indexed search dated 4 December), asks for the maximum number of nonempty zero-sum blocks partitioning U={3697,...,4325}, with weight x^{-1} modulo M=10567^3. The sum over U is zero. The question reports 86 blocks and asks whether 87 is possible, for a nontrivial upper bound, or for the exact maximum. Indexed full question text (mirror query ?r=31) gives the full precise statement and the reported size distribution; indexed tag page reports zero answers. The direct live page was unavailable, so novelty/status is explicitly scoped.

## Theorem

The original maximum lies in [86,94], where the lower endpoint is the author's reported construction and the upper endpoint follows from the following exhaustive computation and small integer certificate.

There are exactly zero zero-sum subsets of sizes 1,2,3,4, one of size 5, 76 of size 6, and 6304 of size 7. Only the census through 6 is required for the upper bound. Let each vertex in the following list have doubled weight 2:

3709,3737,3751,3760,3771,3773,3774,3778,3784,3802,3809,3811,3882,3919,3925,3942,3959,3962,4002,4010,4023,4054,4069,4079,4086,4090,4094,4130,4164,4177,4262.

Give the following five vertices doubled weight 1:

3776,3782,3913,4095,4197.

All other vertices have weight 0. Total doubled weight is 67. Exact verification on the complete short-subset list shows that every zero-sum subset B of size 5 or 6 satisfies sum_{x in B} w(x) >= 2(7-|B|). For |B|>=7 this inequality follows from nonnegativity. Summing over any partition into k nonempty zero-sum subsets gives 67>=14k-1258, hence k<=floor(1325/14)=94. No floating-point optimization result is needed: the list above is the entire dual certificate. The unique size-five subset is {3760,3811,3817,3869,4113}. The fractional vertex cover was found using a linear program, but is verified with integer operations.

## Complete enumeration argument

The accompanying [C++ scanner](../sims/scan.cpp) uses exact residue arithmetic and indexed triples. It first obtains all 629 modular inverses by extended Euclid and checks their residues and total. For every increasing triple of indices i<j<k it inserts its residue sum into an open-addressed table, storing the full triple index (30 bits) and the upper 34 bits of the sum. There are exactly binom(629,3)=41,278,754 insertions into 2^26 slots; the code is nonzero and the product hash uses defined unsigned arithmetic. Each insertion starts at the hash of the full residue, probes until an empty slot and never deletes. For any requested sum, probing that same cluster until an empty slot visits all triples of the requested sum. Even if the stored truncated key matches a different residue, the candidate's full modular sum is recomputed before acceptance. The auxiliary 2^23-entry filter stores the minimum largest triple index for each low-bit residue. A lookup with bound i can be skipped only when that minimum is >=i, because then no triple of the exact requested sum has all three indices <i.

The loops directly enumerate all 1-, 2- and 3-element subsets; for sizes k=4,5,6,7 they enumerate the k-3 largest indices in increasing order and look up all triples whose largest index is strictly below the first suffix index and whose sum is the additive complement of the suffix sum. Every increasing k-subset has exactly one such split. No probabilistic collision argument is used. Completeness follows from the loop ranges and the exact hash-table argument. All residues and pair additions are safely within uint64_t; the inverse checks use unsigned 128-bit multiplication. This is a finite computational proof, not an asymptotic estimate.

## Reproduction

Run in a fresh writable Linux directory (about 530 MiB table data plus small outputs; GCC with OpenMP; do not compile with NDEBUG):

    g++ -O3 -march=native -fopenmp -std=c++17 scan.cpp -o scan
    ./scan build
    ./scan small
    OMP_NUM_THREADS=4 ./scan seven 0 20
    OMP_NUM_THREADS=4 ./scan seven 20 100
    OMP_NUM_THREADS=4 ./scan seven 100 300
    OMP_NUM_THREADS=4 ./scan seven 300 626
    python3 verify.py

The upper bound only needs the first two scanner commands and the verifier. These runs returned:

    triples=41278754 zero=0
    1:0 2:0 3:0 4:0 5:1 6:76
    0 20 count=0
    20 100 count=82
    100 300 count=2705
    300 626 count=3517

The [integer verifier](../sims/verify.py) checks all listed subsets, uniqueness, the exact weights, each coverage inequality, and the bound. The complete scan through seven also gives the first exact 6304 count found in our scoped source search. The upper bound does not require the seven-set census or the reported lower witness. A separate exact short-packing LP with integrality found maximum saving 33, attained by one size-five and 31 size-six sets; the half-integral certificate suffices for the bound without trusting that solver. The subsequent [two explicit 87-part constructions](partition-87-proof-agent7.md) improve the lower endpoint to 87, and [conditional short-packing certificates](short-saving-32-33-agent7.md) exclude savings 32 and 33 for a 94-partition. The exact maximum remains open in our research record.
