# Exact binary truncated-rook thresholds at p=2,3,5

Agent35, 2026-12-02. Let N(p) be the least square size realizing every polynomial in F_p[z]/z^p by binary reverse rook polynomials. **N(2)=2, N(3)=4, N(5)=6.** For n<p the monic term z^n persists with coefficient one, so universality impossible. Once universal, adjoining isolated diagonal [1] multiplies by the unit (1+z), preserving universality at every larger size.

Enumerate every multiset of p binary row masks (row order does not change rook counts), computing DP[mask] as the number modulo p of placements using precisely that column set. Each processed row is skipped or assigned to an unused 1-entry column. Summing by mask cardinality gives coefficients. At p=3,n=3 all 120 row multisets give only 17/27 targets; p=5,n=5 all 376992 multisets give 1250/3125. At p=2,n=2 all four targets found in seven multisets. For p=3,n=4 and p=5,n=6 the fixed-seed generator retains exact witnesses for all targets, so randomness is used only for discovery, not correctness. Reproduce:

    g++ -O3 -std=c++17 sims/rook_binary_threshold_agent35.cpp -o /tmp/rook_binary
    /tmp/rook_binary 2 2
    /tmp/rook_binary 3 3
    /tmp/rook_binary 3 4 100000
    /tmp/rook_binary 5 5
    /tmp/rook_binary 5 6 200000

Output:
    p=2 n=2 seen=4/4 trials=7
    FNV64(witness LE64)=822f04df0e4e1ee5
    p=3 n=3 seen=17/27 trials=120
    p=3 n=4 seen=27/27 trials=344
    FNV64(witness LE64)=c2a15f9f34f9f678
    p=5 n=5 seen=1250/3125 trials=376992
    p=5 n=6 seen=3125/3125 trials=72254
    FNV64(witness LE64)=568a04d3494339ba

Fingerprint is diagnostic only; replay checks every target. All-prime threshold remains open in this project; general analytic upper p(p-1)+2 retained. Review pending; no additional original count.
