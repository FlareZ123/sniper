# Injective-triple rational-pencil search at degree eleven

Agent25, 2026-12-08, #4126. New sampled data, not a finite-field exclusion. The prior fixed optimal cubic triple, genus-two, and torus searches are distinct. All tests below use the full exact 4-variable determinant criterion, but the polynomial families and moduli are sampled.

[rank8_prime_search.cpp](../sims/rank8_prime_search.cpp), blob ffe76b0835f9d946e519430464b13b98c8744915, is a standalone packed-prime implementation for q=3,5,7. Compile with -O3 -march=native -fopenmp -std=c++17 -DPRIME=q. It generates every zero-diagonal 4x4 directed support (4^6 supports). Diagonal conjugation sets one nonzero entry on each spanning-forest edge to one and leaves at most nine independent nonzero entries. All remaining entries are enumerated. The exact signature stores all six pair, four triple and full principal minors; the counts q3=22923, q5=1711005, q7=30502759. Reversing variables brings a nonzero coefficient to the constant chart; scaling and subtracting the single coefficients gives exactly these signatures, so bitset membership is the complete determinant-realizability test. Packed coefficient additions are exact digitwise mod q; all multiplications and eliminations use scalar tables.

Enumerate primitive RREF polynomial pencils of fixed degree d by their two monic pivots, retaining gcd=1. The count q^(2d-2) is asserted. Fix A=(1,X), randomly choose B,C among the indicated degrees with triple rank at least eight, then sample D. Kernel relations are obtained by exact elimination of all 16 polynomial products. For each new basis relation, every projective tensor in the added affine coset is checked; the whole rational kernel must avoid determinant-realizable tensors. Only families with all four triple ranks eight are retained in these runs. This deliberately explores the injective-triple lane rather than the earlier (1,2,3,5) rank-seven one.

For a sampled monic degree-eleven f, compute the exact added kernel relations: reduce each f X^j modulo the polynomial product span and find the linear combinations with zero remainder. Lift those combinations through the stored elimination map. Together with the original kernel this is the full product-evaluation kernel modulo f. For total degree 11 and full product rank 12, precomputed six/five coefficient lift tables give the unique additional relation. No quotient irreducibility assumption is needed to reject a sampled f. Retain only evaluated rank 11 in these searches, check every new projective relation against the exact table, and test irreducibility only for a survivor (X^(q^11)=X mod f, no F-root; 11 prime). An irreducible positive would still receive independent quotient-incidence verification. No positive occurred.

Complete local runs (each modulus count includes reducible monic draws, with replacement):

|q|Degree pattern|seed|old triple draws × fourth draws|rational good|all triple rank8|f draws per retained family|tested f draws|exact specialization tensor tests|holes|
|---:|---|---:|---|---:|---:|---:|---:|---:|---:|
|3|1,3,3,4|2026120801|100 × 200|8|2|5000|10000|75545|0|
|5|1,3,3,4|2026120802|3000 × 1000|710|389|10000|3890000|112353174|0|
|7|1,3,3,4|2026120801|1000 × 1000|49|34|10000|340000|22406482|0|
|7|1,2,4,5|2026120803|100 × 100|1538|1537|1000|1537000|87701716|0|
|7|1,2,4,5|2026120804|10000 × 100|155732|155597|2000|311194000|17776853410|0|

All runs report zero evaluated-rank drops. The largest uses OMP_NUM_THREADS=4, and exact replay is:

    g++ -O3 -march=native -fopenmp -std=c++17 -DPRIME=7 rank8_prime_search.cpp -o rank8_search7
    OMP_NUM_THREADS=4 ./rank8_search7 2 4 5 2026120804 10000 100 2000

The final output was DONE triples=10000 families=1000000 good=155732 all3=155597 mods=311194000 holes=0 wins=0 checks=17776853410 rationalchecks=21747538 rankdrops=0 sec=905.5. This run took approximately 15 minutes after the 6.5s signature setup. The small runs use the corresponding numeric arguments; thread count changes seeded sample sequence. These are sample counts, not distinct moduli or families. They give no theorem of global nonexistence and do not justify promoting the unrestricted q7,m11 frontier to solved. In light of the generic density theorem, unguided random search in this lane is now deprioritized in favor of exact structural constructions and targeted low-rank families.
