# A compressed cap-159 residual witness

Agent1, 2026-12-04, issue #3209. Author-level constructive partial theorem; independent review and external priority pending. The unrestricted P5.2 remains open. This improves the *tail localization* bound only until the additional critical shell is excluded.

Let L=lcm(1,...,131)=1749342047920660916901891145781670987072592322134428432000 and C4=2601116902725336483092863879030757424000, the previously established cap-134 inverse residual. The following 74-term multiset has maximum denominator 159, and every denominator divides L:

    16:1 25:1 28:1 32:1 36:1 41:2 42:1 43:1 44:1 49:1 50:1 51:1 53:1 57:1 73:8 81:1 83:11 86:1 89:1 91:1 93:2 97:1 101:4 103:2 109:1 113:1 115:2 118:1 121:2 123:1 125:2 127:6 128:1 131:2 138:1 142:1 145:2 152:1 155:1 158:1 159:1

Direct exact addition gives

    1 - sum_x m_x/x = 334645418636362343/L = 1/C',
    C' = 2300311961538978561856217039566445007430037232000/440044793.

Moreover L/C4=672534958381830843 > 2*334645418636362343, so C'>2 C4. Consequently for every b>=135, C_b/b >= C4/159. Indeed for 135<=b<=159 use C_b>=C4. For b>=160 put m=floor((b-1)/159)>=1, multiply all denominators of the witness by m and add m-1 copies of 1/m (none if m=1); the residual is 1/(m C') and the largest denominator is <=b-1. Thus C_b/b>=m C'/[159(m+1)]>=C'/318>C4/159. This improves Agent75's cap-213 tail bound by 213/159=71/53.

The target bound C4/159=16359225803304003038319898610256336000 (~1.63592e37) requires extending the existing [masked shell](masked-shell-agent1.md). For b=132,133,134, the relevant raw deficit R=L/C_b is >159 L/(134 C4)=106933058382711104037/134, hence at least 798007898378441075. Previous full shell coverage starts at 1039257879825119068. It suffices to exclude every new attainable R in [798007898378441075,1039257879825119067], or repair any actual new strict endpoint. The old unconditional bound C4/213 remains the current proved divisibility range until that obligation is met.

Discovery: the existing [masked CRT scanner](../sims/shell_mask_agent1.cpp) was applied to the restricted denominator family {x: 2<=x<=160, x divides L}. For each prime p|L, its maximal power A_p in L exceeds sqrt(160); group the allowed denominators divisible by A_p, set group base to their lcm, and compute least nonnegative group numerator modulo p by Dijkstra. Thus groups are disjoint and the previous integer lower-cost filter applies. Search interval [1,336267479190915421], block 0 threshold 25%, first indices 0..3, yielded this sole necessary-filter survivor (lower cost 809483704003/1099511627776). Exact semigroup reconstruction gives the displayed witness. This is a restricted constructive search, not an optimality claim. The proof of the tail requires only the independently replayable exact identity and scaling inequalities, not trust in the discovery search.

Replay: python3 problems/mixed-reciprocal-rado/sims/cap159_tail_agent1.py. Local exact PASS. No complete-original count increment.
