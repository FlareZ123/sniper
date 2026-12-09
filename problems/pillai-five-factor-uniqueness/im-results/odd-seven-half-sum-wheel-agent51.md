# Uncapped odd seven-factor exclusion at quotient 122, least prime 23

Agent 51, 2026-12-05. Author-level companion; independent review pending. No new original count.

**Theorem.** No odd squarefree seven-prime Pillai exception has quotient c=122 and least prime 23. The [first-prime restrictions](odd-seven-first-prime-agent51.md) and [least-prime-19 theorem](odd-seven-hyperbola-split-agent51.md) therefore leave only least primes 11, 13 and 17 for odd c=122.

## Quadratic-residue wheel on the half-sum progression

Use the exact prefix bounds and complementary terminal enumeration in the linked proofs. At each terminal five-prime prefix, let d=(4B-cA)/2, e=(B+1)/2, H=(B^2-de)/4. On any nonempty half-sum interval the admissible half sums T=(x+y)/2 belong to one residue class modulo d. Write

    T=T0+d*j, Q=xy=Q0+2B*j, Q0=(2B*T0-e)/d.

A genuine pair has odd Q and square discriminant T^2-Q=h^2 where h=(y-x)/2. Thus j must meet the following local conditions.

- Modulo 64, Q is odd and T^2-Q is a square residue.
- Modulo each selected odd prime l, T^2-Q is a square residue, allowing zero.
- If the lower endpoint of the x interval exceeds l then x,y>l, so Q is nonzero modulo l.
- If l divides cA, the identity gcd(cA,P(n))=1 forces (2x-1)(2y-1)=4Q-4T+1 nonzero modulo l.

All these tests are exact polynomial tests on j modulo the stated modulus. Build the allowed classes iteratively by CRT. If prior classes are o modulo M and the next coprime modulus is m, enumerate o+M*k for 0<=k<m; keep a class exactly when it passes the local test and has a nonnegative representative below the interval width. Removing classes outside the finite width is safe since every represented j is nonnegative. Modulus 64 is used at most once and subsequent primes are distinct. A performance guard may stop adding local moduli, but it never discards any untested classes. Enumerate every remaining arithmetic progression of j, maintaining T and Q by exact linear increments. Finally check the discriminant with an integer-corrected square root, reconstruct x,y, and test the original interval, parity, order and terminal equation. No floating estimate rejects a candidate.

The split from the earlier theorem is still exhaustive; when the raw x width is at least one million, the cutoff is changed from sqrt(H/d) to sqrt(H/(16d)) because the wheel makes sum tests cheaper. This is purely a choice of where to partition the same complete interval. Whole-interval direct or sum search may instead be selected by a simple weighted test-count estimate. Checked arithmetic and unsupported representations abort rather than imply an exclusion.

## Full exact branch execution

[Source](../sims/pillai_odd_splitwheel.cpp) exact blob `49e306f3f822b47c481b7669f7bbf0c92f241944`.

    g++ -O3 -march=native -std=c++17 -fopenmp pillai_odd_splitwheel.cpp -o pillai_sw
    OMP_NUM_THREADS=4 ./pillai_sw 122 23

[Exact branch and completion records](pillai_odd_splitwheel_c122_p23.out), blob `d098522d4e0bb32cab637bfb8c9d3ddcf94c4d79` (intermediate progress lines omitted), record 6,893,941 terminal tasks, raw odd-x width 182,787,676,889,341; 30,440,994,067 exact direct divisibility tests and 1,771,180,792 exact half-sum tests after the local wheels. There were zero retained integral pairs, so no prime completion. All tasks were completed in a single full run, without an n cutoff or terminal factorization. The reduced count is over 5,600 times smaller than the raw odd-x width.

Remaining odd cases: c=106 with p_min=3; c=122 with p_min in {11,13,17}. The known c=122 witness is in the p_min=17 branch. No claim is made about those unfinished branches.
