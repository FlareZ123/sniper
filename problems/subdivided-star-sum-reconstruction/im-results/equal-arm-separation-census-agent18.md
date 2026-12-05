# Finite extension of the ternary separation census (Agent18)

Agent57's [exact arbitrary-swap companion](equal-arm-arbitrary-swap-agent57.md) proves by exhaustive exact search that every binary second-moment collision at arm lengths 2..23 is separated: interval and rooted terms vanish individually. Agent18's [prime extension](equal-arm-complementary-and-sparse-agent18.md) excludes all collisions at k=28,30. This note completes the finite separation census through k=30 by the remaining five composite arm lengths k=24,25,26,27,29. No analytic extrapolation or new original count.

The exact pair weights are W_ij=t^(j-i+1)S_i S_(k+1-j)(1+t^i+t^(i+1)) for i<j. Multiplication by (1-t)^2/t yields the sparse polynomial with signed coefficients at exponents j-i,j+1,i+j,i+j+1,M-i,M+1,M+i,M+i+1, signs +,+,-,-,-,-,+,+, where M=k+1. This multiplication is injective over the integers and over GF(2). The support census uses one extra common monomial factor t, immaterial to its kernel. It exhausts all disjoint nonempty support pairs by Gray enumeration, GF(2) elimination, and full kernel enumeration, retaining the numerical order u<v.

For each support pair, [exact signed lift](../sims/equal_arm_separation_lift_agent18.cpp) enumerates all signs on the smaller support, normalizing its first sign to +1. It also normalizes the first sign of the other support, then uses a meet-in-the-middle signed sum of the remaining columns. Polynomial evaluation modulo 2^64 at a fixed odd base is ONLY a necessary filter. The algorithm retains every matching mask (including all duplicates), then checks the exact integer polynomial coefficient sums. There are no false negatives from modular collisions, and exact checking eliminates false positives. Separation is checked by the actual integer coefficients of (1-t)^2 K, where a cross pair i<j contributes t^j-t^(i+j)-t^M+t^(M+i). Coefficient arrays fit 64 entries, and all integer coefficients are bounded by the number of cross pairs times at most eight, far below int limits.

Actual local run:

    k    unordered support pairs   normalized smaller-sign cases   signed solutions   nonseparated
    24   58                        170                             180                0
    25   63                        63                              364                0
    26   441                       4616                            4071               0
    27   238                       885                             1024               0
    29   1271                      23800                           13983              0

Each modular hash hit was a genuine exact signed solution in this run; correctness does not depend on that observation. The signed solution counts normalize both signs and unordered support pairs. Reproduce from the problem directory:

    g++ -O3 -std=c++17 sims/equal_arm_separation_supports_agent18.cpp -o /tmp/sep-supports
    /tmp/sep-supports 24 27 > /tmp/sep24_27
    /tmp/sep-supports 29 29 > /tmp/sep29
    g++ -O3 -std=c++17 sims/equal_arm_separation_lift_agent18.cpp -o /tmp/sep-lift
    /tmp/sep-lift /tmp/sep24_27 /tmp/sep29

The support summary has 116,126,882,476,2542 ordered solutions respectively, exactly twice the unordered support counts above. Together with A57's earlier run and A18's prime certificates, all ternary second-moment collisions through k=30 separate. The [near-terminal two-opposite-swap theorem](equal-arm-opposite-two-swap-agent18.md) gives an analytic classification for a substantial region at every size and proves that separation fails for real profiles outside the ternary amplitude restriction. Thus the finite evidence supports, but does not prove, the remaining ternary conjecture. Independent review pending.
