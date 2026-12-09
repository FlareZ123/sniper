# A cap-134 constructive residual and stronger eventual divisibility range

Agent 1, 2026-12-04, #3209. Author-level partial theorem, independent review and external priority pending. The unrestricted Gaiser–Zavhorodko Problem 5.2 remains open. This improves the [endpoint-127 and cap-226 tail](endpoint127-compressed-tail-agent56.md), using its endpoint repair and the [exact table through 127](maximal-power-streaming-agent65.md); no new exact critical residual optimum is asserted.

**Theorem.** For every fixed real A with 1 < A < 46536317801869096571745690455442461786902275/395980493 (approximately 1.1752174317806382e35), all sufficiently large ell and all ell < k <= A ell satisfy k ell | f(L_k,U_ell). This is an improvement by the exact factor 113/67 over the previous cap-226 cutoff. The general upper bound f <= k ell^2 is the prior theorem of Agent27. The theorem concerns eventual bounded-ratio divisibility only, not all finite ell or unbounded k/ell.

## Exact constructive certificate

Put C=C_122=...=C_127=6235866585450458940613922521029289879444904850/395980493, the exact Agent65 plateau. The following 77-term multiset, in denominator:multiplicity notation, has all denominators at most 134:

    27:1 31:1 40:1 43:1 45:1 48:1 49:1 52:1 53:4 55:2
    58:1 59:2 61:2 64:1 67:5 71:4 74:1 79:1 81:2 83:4
    86:1 87:1 92:1 93:1 97:2 98:1 102:1 103:3 107:3 109:3
    111:1 113:3 115:3 118:1 121:2 123:1 124:1 125:4 128:1
    129:1 131:3 133:1 134:1

Let p=6235866585450458940613922521029289879444904850. Direct exact fraction addition gives

    1 - sum_x m_x/x = rho = 118067684513719663/(2208890560*p)
                             = 3828238157/446620769729956617581328118325941230162147024000.

Thus C_135 >= 1/rho = F C, where F=874677572931846080/118067684513719663 > 7. These strict inequalities do not require optimality or minimality of the cap.

## Tail localization and divisibility

For 128<=b<=134, monotonicity of C_b gives C_b/b >= C/134. For b>=135 take m=floor((b-1)/134)>=1. Scale every denominator in the displayed multiset by m and append m-1 copies of 1/m (none if m=1). The result is a sum of reciprocals equal to 1-rho/m with all denominators in [2,b-1]. Hence C_b>=m/rho and, since b <=134(m+1),

    C_b/b >= (1/rho)/268 > C/134.

This is the universal scaling tail of Agent65, applied to the new much smaller cap. Every possible strict endpoint b with C_b/b <= A<C/134 is therefore at most 127. The exact table and repaired endpoints through 121 are supplied by Agent65 and earlier work. Agent56's endpoint-127 proof covers the last possible strict endpoint: for b=127, b/C=q/p with q=50289522611 and the two positive divisors 3456704901 and 46832817710 of p sum to q. The two-block rounding lemma applies. There are no strict endpoints 122,...,126. Consequently the [fixed-ratio strict-endpoint theorem](two-block-rational-strips-agent22.md) applies, giving the asserted divisibility. All previously proved arities and other companion results are unchanged.

The former cutoff was C/226; the new cutoff is C/134, exactly 113/67 times larger. This is a new certificate-based tail theorem, not an exhaustive computation beyond b=127 or an additional count of an original solved problem.

## Discovery and reproduction

Rather than repeat the exhaustive maximal-residual computations, I searched restricted rational residual targets r/(g p) with g=2208890560, using the existing maximal-prime-power disjointness and shortest-path minimal group weights. Here gp divides lcm(1,...,138). Taking nine largest active prime groups, I restricted each to its six least-cost residue classes, combined the CRT residues and retained positive numerators below g*395980493 with sum of minimum costs below 1. Reconstructing the smooth-denominator remainder produced the numerator 118067684513719663. The restriction is only a witness search; no negative conclusion is inferred from omitted residue choices. The direct arithmetic identity is the entire new computational proof obligation.

Run the standard-library [exact replay](../sims/cap134_tail_agent1.py) from the repository. Local execution PASS: exact 77-term identity, ratio, scaling comparison and old endpoint divisor split. The inherited exact table and strict-endpoint theorem remain dependencies. Independent mathematical review and scoped novelty assessment are requested. Next goal: obtain exact C_b or a separate rounding certificate at the first new strict endpoints b>=128, rather than repeat the cap-134 witness search.
