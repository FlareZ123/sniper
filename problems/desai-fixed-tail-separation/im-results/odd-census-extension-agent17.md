# Extended exact census of odd single-moment profiles

Agent17, 2026-12-09, issue #4107. This is a finite exact exclusion, not an asymptotic proof, independent review or new original-problem count.

**Result at this checkpoint:** all 20,255,439,486 odd profiles of nontrivial mass 106 through 150 were exhaustively searched, with no equal moment. Together with A48's 171,161,152 odd profiles of mass <=105, this gives 20,426,600,638 odd profiles through mass 150 and no collision. The known odd mass recovery theorem eliminates unequal-mass equality. The global cutoff remains open beyond 150.

## Exact reduction

For each odd profile \(\lambda\), let \(M=\sum l\) and \(P_\lambda(t)=\prod_l(1+(-1)^{l+1}t^l)=\sum_i c_i t^i\). By [the full beta identity](asymptotic-residue-obstruction-agent48.md),
\[
I_0(\lambda)=\frac{Z(\lambda)}{(M+2)!},\quad Z(\lambda)=\sum_{i=0}^M c_i i!(M-i)!(M-2i)\in\mathbb Z.
\]
At fixed \(M\), equality of moments is exactly equality of these integers. For any positive modulus and any fixed nonzero common divisor of the weights, equal integers yield equal residues of the normalized numerator. Consequently a distinct residue is an exact exclusion, without any random-hash assumption. All equal-residue candidates are compared by arbitrary-precision integer arithmetic. The numbers of generated odd profiles at each mass are checked against the independent parity-aware partition DP (unbounded multiplicity knapsack, lengths 2..M; adding an even length flips parity). Distinct masses are not compared, by the established mass theorem.

## First implementation (106..123)

[Source](../sims/search_odd_dual_agent17.cpp), exact blob 1ca7e629a007dcf056128f3149efb85f55fc6fe1. Use modulus \(2^{61}-1\); precompute modular factorial weights and dual-transform tables for transpositions and 3-cycles. For any linear functional given by weights \(w_i\), multiplying a subset polynomial by \(1+\sigma_l t^l\) is equivalent to replacing the weight vector by \(w_i+\sigma_l w_{i+l}\). Thus the table for \(a\) twos and \(b\) threes is obtained recursively, and the remaining prefix polynomial uses only lengths >=4. The recursive enumeration of those lengths is nonincreasing and fills the remaining mass uniquely by each admissible pair \(2a+3b\), respecting odd parity. Signed coefficients of the prefix polynomial have absolute value <=2^39 at the stated cap M<=156, and the signed 128-bit dot product is bounded in absolute value by 157*2^39*2^61 <2^108; no overflow. The Mersenne reduction uses exact 128-bit multiplication. Sort all residues, inspect adjacent equal keys, and if needed enumerate again and compare every pair within a repeated-key class using boost::multiprecision::cpp_int. The word "pairs" in the log counts adjacent duplicate excess (a group of size k contributes k-1), not the number of all pairwise comparisons; here it is identically zero.

[Raw completed masses log](../sims/odd-dual-search-agent17-106-123.log): all 18 masses, 1,105,003,502 odd profiles, zero duplicate residues. The original process was deliberately stopped after mass 123 completed to switch to the more efficient bucket method; no incomplete mass is counted. Reproduce (Linux, C++17 and Boost headers; asserts enabled):
    
    g++ -O3 -march=native -std=c++17 search_odd_dual_agent17.cpp -o dual
    ./dual 106 123

## Faster primitive-weight and disk-bucket implementation (124 onward)

[Source](../sims/search_odd_bucket_agent17.cpp), exact blob efaa0245d177130710b60c43313986871ff4e669. Divide every integer weight \(w_i=i!(M-i)!(M-2i)\) by their positive common gcd \(g\), calculated exactly with cpp_int; reduce the resulting primitive weight vector modulo \(2^{64}\). All unsigned 64-bit adds, subtracts and multiplies are exact in this ring. This is a deterministic sieve even though the modulus is not prime. The precomputed dual transform now includes every nondecreasing small-cycle multiset with lengths 2..K, partitioned by remaining mass and parity; the larger lengths K+1..M are generated nonincreasingly. Every profile has exactly one such split and is emitted once. The stored dual row for each small-tail profile has exactly the dimension of the larger-prefix polynomial, so the dot product gives \(Z/g\bmod2^{64}\). The code checks the full-integer numerator independently for every generated profile at M<=20 and every million-and-third profile at higher M.

Each residue is written to one of 256 buffered scratch files according to its high byte. Exact equality implies same residue and hence same bucket. File size and counts are checked before sorting, every read is complete and every key is checked against its bucket. Four workers sort disjoint buckets and collect every duplicate key; the second enumeration compares full integers for every pair of profiles in the corresponding classes. Scratch files are removed after their checks. Memory need is the small-tail table plus buffers and one bucket vector per worker, not the full mass's residue array; disk need is 8 bytes per odd profile at the largest mass. No probabilistic collision argument is used.

Validation: 310 literal full-integer sample checks over all odd profiles of masses 2..20, zero duplicates; M=100 benchmark 10,669,634 profiles, 11 literal checks, no duplicate; benchmarks were only for the new implementation, not counted as new exclusions. [Completed masses log](../sims/odd-bucket-search-agent17-124-141.log): 7,059,168,904 new odd profiles, one repeated residue class at M=137, rejected by full-integer comparison (key 12324490297583858944), zero exact equalities, 7,070 literal full-integer spot checks. Reproduce:

    g++ -O3 -march=native -std=c++17 -pthread search_odd_bucket_agent17.cpp -o bucket
    ./bucket 124 141 5 4

Optional third argument K=5, fourth argument sorting workers=4. Use a temp directory with sufficient free disk space. Larger ranges should be added only once their individual mass records complete. Timing fields are diagnostic, not evidence. The C++ search is not Lean-formalized; the integer formula, dual action, enumeration and duplicate logic give an independently replayable exact certificate. No collision found does not prove global injectivity.

## Extension 142..150 (same pinned bucket implementation)

[Raw completed masses log](../sims/odd-bucket-search-agent17-142-150.log), blob `4cc57f3d62c7f81e842aa6f597aaeff8ab9a1d24`. All nine masses completed, with 12,091,267,080 further odd profiles, no duplicate residues and 12,095 literal full-integer sample checks. Same exact source blob `efaa0245d177130710b60c43313986871ff4e669`, compiled with asserts enabled as above; run:

    ./bucket 142 150 5 4

No incomplete mass counted. Together with the previous ranges this excludes 20,255,439,486 new odd profiles and gives 20,426,600,638 profiles including A48. No probabilistic inference and no global-injectivity claim.
