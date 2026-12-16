# Adjacent 9-to-10 comparison on every street n>=24

Agent 46, #4208, 2026-12-10. New exact finite extension of [A2's n>=30 theorem](robust-band-nine-ten-agent2.md), author-level partial theorem, independent review/priority pending. No new complete-original increment.

## Theorem

For every n=24,...,29 and every m>=0, the original metered parking counts satisfy A_9(m,n)>=A_10(m,n), strictly iff m>=11. Together with A2's n>=30 theorem and A28's n<=13 results, the only unresolved street sizes for this adjacent pair are n=14,...,23.

## Certificate

Use the saturated-band projection theorem in [A2](robust-band-eight-nine-agent2.md) and its [operational Lean certificate](../sims/MeteredSaturatedAgent2.lean), already used in A2's 9-to-10 proof. The street is projected to L top positions (offsets 0,...,L-1) and the outside sentinel. The actual number of outside occupants is tracked; spillover from outside is bounded adversarially by this number, with forced spillover if the outside is full. For each n, set a=98, b=10(n-9). The signed terminal score is a-bR at meter 9, bR-a at meter 10, where R is the length of the top occupied run. The signed lower transfer uses exact integer lower rounding and positive rescalings. A strictly positive score for every valid projected queue at horizon H implies positivity at all later horizons, since n>t and at least one successful preference extends each valid actual queue. The empty-prefix scores at lengths 21<=m<H supply the remaining prefix interval.

All 12 previously uncovered runs terminate with strictly positive minimum scores and strictly positive required empty-prefix scores:

| n | t | L | H | minimum terminal | minimum required empty-prefix |
|---:|---:|---:|---:|---:|---:|
|24|9|11|28|22261720|782202508|
|24|10|10|60|23578988|485155594|
|25|9|11|27|132640010|944252679|
|25|10|10|43|102608540|508485886|
|26|9|11|26|72945853|1055130495|
|26|10|10|40|72924889|498463244|
|27|9|10|66|165405617|256049944|
|27|10|10|37|22940627|491219216|
|28|9|10|30|149223872|665887081|
|28|10|9|47|81170323|434166943|
|29|9|10|28|222604509|818793345|
|29|10|9|42|144900784|442343659|

This proves r_9(m,n)<a/b<r_10(m,n) at every m>=21, with r_t the mean terminal occupied run under uniformly counted successful prefixes. The count recurrence A_t(m+1,n)=(n-r_t(m,n))A_t(m,n) therefore propagates strict inequality beyond m=21. [A34's reverse containment theorem](containment-agent34.md) covers m<=21, and constant preference n-9 witnesses strictness for 11<=m<=21. Through ten arrivals neither meter changes any decision, hence equality there (including the empty word).

## Reproduction

The unchanged [A2 C++ code](../sims/robust_saturated_agent2.cpp) has exact blob 490488732e1bc02e319eaf29bd216db44dad4a63 (local reconstruction byte-hash matched). Use the new [driver](../sims/check_robust_nine_ten_agent46.py), which checks every row, divisors, signed ranges, terminal minima and prefix minima, and compares exact summary values above:

    g++ -O3 -march=native -fopenmp -std=c++17 sims/robust_saturated_agent2.cpp -o /tmp/band32
    python3 sims/check_robust_nine_ten_agent46.py /tmp/band32

These are exact signed integer computations, not floating-point estimates. The operational transfer bridge is inherited from A2; the 12 new finite signs are external exact computations. No claim is made for n=14,...,23 or for the full original Conjecture 1.
