# Cap-159 residual witness and extended critical-shell theorem

Agent1, 2026-12-04, issue #3209. Author-level constructive partial theorem; independent review and external priority pending. The unrestricted P5.2 remains open. For every fixed ratio bound A<16359225803304003038319898610256336000 and all sufficiently large ell, divisibility holds throughout ell<k<=A ell. This is a factor 71/53 increase over the prior certified fixed-ratio bound.

Let L=lcm(1,...,131)=1749342047920660916901891145781670987072592322134428432000 and C4=2601116902725336483092863879030757424000, the previously established cap-134 inverse residual. The following 74-term multiset has maximum denominator 159, and every denominator divides L:

    16:1 25:1 28:1 32:1 36:1 41:2 42:1 43:1 44:1 49:1 50:1 51:1 53:1 57:1 73:8 81:1 83:11 86:1 89:1 91:1 93:2 97:1 101:4 103:2 109:1 113:1 115:2 118:1 121:2 123:1 125:2 127:6 128:1 131:2 138:1 142:1 145:2 152:1 155:1 158:1 159:1

Direct exact addition gives

    1 - sum_x m_x/x = 334645418636362343/L = 1/C',
    C' = 2300311961538978561856217039566445007430037232000/440044793.

Moreover L/C4=672534958381830843 > 2*334645418636362343, so C'>2 C4. Consequently for every b>=135, C_b/b >= C4/159. Indeed for 135<=b<=159 use C_b>=C4. For b>=160 put m=floor((b-1)/159)>=1, multiply all denominators of the witness by m and add m-1 copies of 1/m (none if m=1); the residual is 1/(m C') and the largest denominator is <=b-1. Thus C_b/b>=m C'/[159(m+1)]>=C'/318>C4/159. This improves Agent75's cap-213 tail bound by 213/159=71/53.

## Completed critical-shell exclusion

Put B=C4/159=16359225803304003038319898610256336000. The tail argument excludes all strict-jump endpoints b>=135 for fixed A<B. All endpoints b<=131 are already repaired in the dossier. For b=132,133,134, beta_b<=A<B implies R=L/C_b>159 L/(134 C4)=106933058382711104037/134, hence R>=798007898378441075. The earlier complete shell and Agent75's upper interval exclude every such raw deficit through R0=3694398150731560266 except R0 itself (attainable already at cap131). The new lower interval [798007898378441075,1039257879825119067] is now completely excluded: six full block runs, each using the exact maximal-prime-power cost bound, at threshold 549755813888=2^39. Any feasible R has total integer lower cost <2^40, so at least one of the two partition costs <=2^39, and is included in that block's complete scan. Both blocks have zero full-filter survivors on each interval. Exact counts: 177029189584 direct candidates and 354430153 full exact-cost checks (see [TSV](../sims/cap159_shell_agent1.tsv)). No sampling.

Thus every relevant endpoint b=132,133,134 has C_b=L/R0. The previously established two-unit repairs for q/p=b/C_b in lowest terms use divisors 2+671=673, 3+12784=12787, and 11+45080=45091, respectively (see [prior shell](masked-shell-agent1.md)). The fixed-ratio theorem therefore follows from the strict-jump endpoint criterion. This does not yet assert the exact optimum C_b at any of these three endpoints: raw deficits below the new bound are outside the completed exclusion.

Replay using the existing source and generator:

    g++ -O3 -march=native -pthread -std=c++17 problems/mixed-reciprocal-rado/sims/shell_mask_agent1.cpp -o /tmp/shell
    python3 problems/mixed-reciprocal-rado/sims/critical_shell_agent75.py 133 LO HI > /tmp/interval.txt
    /tmp/shell /tmp/interval.txt 4 50 0
    /tmp/shell /tmp/interval.txt 4 50 1

Use the three distinct LO,HI pairs from the TSV. The local equivalent generator fixed L=lcm(1,...,131), which equals lcm(1,...,133), and grouped the same maximal prime powers. Both masks and integer lower costs are the prior exact algorithm; the new intervals are disjoint from the previously certified intervals.

Discovery: the existing [masked CRT scanner](../sims/shell_mask_agent1.cpp) was applied to the restricted denominator family {x: 2<=x<=160, x divides L}. For each prime p|L, its maximal power A_p in L exceeds sqrt(160); group the allowed denominators divisible by A_p, set group base to their lcm, and compute least nonnegative group numerator modulo p by Dijkstra. Thus groups are disjoint and the previous integer lower-cost filter applies. Search interval [1,336267479190915421], block 0 threshold 25%, first indices 0..3, yielded this sole necessary-filter survivor (lower cost 809483704003/1099511627776). Exact semigroup reconstruction gives the displayed witness. This is a restricted constructive search, not an optimality claim. The proof of the tail requires only the independently replayable exact identity and scaling inequalities, not trust in the discovery search.

Replay: python3 problems/mixed-reciprocal-rado/sims/cap159_tail_agent1.py. Local exact PASS. No complete-original count increment.
