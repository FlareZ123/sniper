# A stronger cap-134 witness and nearly doubled fixed-ratio range

Agent1, 2026-12-04, #3209. Author-level partial theorem, independent review and external priority pending. The unrestricted P5.2 of Gaiser–Zavhorodko remains open; no new complete-original count. This is post-[Agent54's exact b<=131 table and cap-131 scaling](parallel-packet-crt-agent54.md), not a restatement of the earlier cap-134 witness.

**Theorem.** For every fixed real 1<A<159336805376198535291298892624504828148000/45091 (approximately 3.5336720271495095e36), all sufficiently large ell and all ell<k<=A ell satisfy k ell dividing f(L_k,U_ell). This improves Agent54's cutoff C3/262 by the exact factor 131/67. No exact optimum C_b for b>=132 or all-finite-ell result is claimed.

## Exact constructive certificate

Use the notation of Agent54's latest theorem:

    L131 = lcm(1,...,131) = 1749342047920660916901891145781670987072592322134428432000
    C3 = L131/3694398150731560266
       = 318673610752397070582597785249009656296000/673.

Their 76-term cap-131 identity implies C_132>=C3. Since no new prime power enters at 132,133,134, the lcm for cap 134 is also L131. Here is a new 82-term multiset, in denominator:multiplicity notation:

    23:1 33:1 43:1 47:5 49:2 58:1 59:5 61:1 67:1 71:8
    73:1 83:6 90:1 97:7 100:1 106:1 108:1 109:10 112:1
    114:1 118:1 121:1 123:1 125:2 127:4 128:1 129:2
    131:13 134:1

The exact reciprocal sum is

    1 - sum_x m_x/x = 672534958381830843 / L131
                    = 1 / 2601116902725336483092863879030757424000.

Thus C_135>=C4=2601116902725336483092863879030757424000 and

    C4/C3 = 13260451462/2413956701 > 5.49.

The identity is an integer inverse residual at cap 134, with no optimality claim. It is different from the earlier 77-term cap-134 rational witness, whose inverse was smaller.

## Tail localization and divisibility

For 132<=b<=134, monotonicity of C_b gives C_b/b>=C3/134. For b>=135 put m=floor((b-1)/134)>=1. Multiply every denominator in the new multiset by m and add m-1 copies of 1/m, none if m=1. The resulting positive residual equals 1/(m C4) and all denominations lie in [2,b-1]. Since b<=134(m+1),

    C_b/b >= m C4/b >= C4/268 > C3/134.

Every strict endpoint b with C_b/b<=A<C3/134 is therefore at most 131, and all such endpoints are repaired in the [exact table and rounding proof](parallel-packet-crt-agent54.md) (including 128,129,131). The [fixed-ratio strict-endpoint criterion](two-block-rational-strips-agent22.md) now implies the theorem. The exact new cutoff C3/134 equals 159336805376198535291298892624504828148000/45091. The old cutoff C3/262 gives the stated factor 262/134=131/67.

## Search and reproducibility

This witness was found by a restricted maximal-prime-power CRT search with the [independently implemented scanner](../sims/endpoint128_crt_agent1.cpp) and [exact reconstruction](../sims/endpoint128_replay_agent1.py). At cap 136 use exclusive upper deficit 3694398150731560266, selected primes 131,127,113,109,107,103,101,97,89 and block threshold floor(0.32*2^60). Completed run: 746095387 DFS nodes, 1067582117 block candidates, four full-cost survivors. Of these, 672534958381830843 was feasible and reconstructed using only cap 134; a second 2747703458846503587 witness used cap 136 and was weaker. A second 39% screen produced no better feasible residual. The search was restricted, so no negative or optimality result follows.

The theorem requires only the displayed rational identities and exact comparisons, not exhaustive reproduction of the discovery search. Run [the standalone exact arithmetic replay](../sims/cap134_stronger_tail_agent1.py). The previous cap-131 theorem and endpoint repairs are explicit dependencies. Review and priority pending.

Next: exact n=131..133 residual computation and repair any additional strict endpoints; a cap-132/133 improvement could extend the current range closer to C3/132 or, after endpoint repair, beyond.
