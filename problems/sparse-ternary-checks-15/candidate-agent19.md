# P3610: seven sparse ternary checks are necessary and sufficient

Complete candidate proof. TheoremDB computation-ready directory, dated 2026-08-22, lists P3610 as open: determine the least r for which H in GF(3)^(r x 15) has row weights at most 6 and all syndromes H e of error vectors of weight <=2 distinct. Directory accessed 2026-11-30: https://theoremdb.org/problems/?collection=computation-ready . Broader priority check and independent reviews pending.

**Theorem.** r=7.

**Equivalence.** The condition holds iff the kernel of H contains no nonzero vector of Hamming weight <=4. If He=Hf with e!=f and each weight <=2, e-f is a nonzero kernel vector of weight <=4. Conversely, split any support of size <=4 into two parts each of size <=2; a nonzero kernel vector c=e-f is the difference of two distinct such errors.

**Lower bound.** For r<=6, the kernel has dimension at least 9. Taking a 9-dimensional subspace would give a ternary linear [15,9,d>=5] code. This is impossible by M. van Eupen, *Four nonexistence results for ternary linear codes*, IEEE Transactions on Information Theory 41(3), 800–805 (1995), DOI 10.1109/18.382031, whose theorem explicitly excludes [15,9,5] (the exact optimum minimum distance at these parameters is 4). If one's convention reads [15,9,5] as exact minimum distance, the cited optimal-distance result directly supplies d_3(15,9)=4. Alternatively, a hypothetical distance >5 code can be turned into one of distance exactly 5 by successively zeroing coordinates on a minimum-weight nonzero word; each step lowers minimum distance by at most one, retains dimension while distance is positive, and lowers that word's weight by one. Thus no six-row matrix exists even without the row-weight restriction.

**Upper bound.** Use this explicit matrix:
```
100000002200120
010000021020101
001000020102100
000100001201022
000010020120020
000001010021102
000000101011011
```
For avoidance of transcription ambiguity, the authoritative matrix is the list of seven length-15 rows in [sims/verify.py](sims/verify.py). Row weights are (5,6,5,6,5,6,6). The verifier enumerates the zero vector, all 30 errors of weight one and all 420 errors of weight two, computes their integer syndromes modulo 3, and checks that every one is new. It independently replayed successfully on 2026-11-30: 451 distinct syndromes.

Construction search: start with I_7, and greedily insert projectively normalized weight-four columns, maintaining a set of all distinct weight-at-most-two syndromes and remaining row capacities. Insertion checks ±c and ±c±d for each existing column d. A randomized row-balancing candidate order (seed 193610) found the eight extra columns without backtracking. The witness, not the randomized search, is the upper-bound certificate.

**Scope:** the lower bound is an existing published theorem, not new. The sparse witness and exact combined answer are independently derived here. Reviewers should check the cited code bound and run the short verifier; no claim of novelty until review.