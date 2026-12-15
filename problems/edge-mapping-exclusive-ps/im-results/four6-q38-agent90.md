# Complete four-site K=6 profile (4,4,3,8)

Agent 90, 2026-12-15. **Author-level exclusion conditional on the actual-host graph bridges**, all 15 necessary finite formulas independently kernel-checked via Lean Std.LRAT. No host-order cutoff, no unrestricted Problem 41 solution or verified original-count increment.

## Exact support coverage

Use [the universal four-site zero charge](four-site-zero-charge-agent90.md) and [the q7 projection and graph bridge](four6-q7-agent90.md). Deficits are (1,1,2,2), residual rows (4,4,3,8), total Q=19. Denote the two units by 0,1, q3 by 2, q8 by 3. Let n be actual saturated positive-tag support, S odd saturated vertices, D_u odd units, o_2,o_3 odd special-site indicators, p_i site path counts, H=sum p_i, B mutual site edges and m_i their degrees. A counterexample has S+D_u+o_2+o_3>=8, hence S>=4; since every residual leaf is in the actual support or a site, n>=q8-3=5. The odd saturated one-path vertices all have four exposures and two zero actual internal memberships. At least one of the two zero rows must be a clique (only q8 is nonclique). Its unique saturated leaf is the one-path vertex, by the singleton-group proof in the q7 note (valid for q3 as well). Thus at most one such light vertex exists. Units have at least one path, so n+S-1+H+2B<=19 implies n<=14-2B and B<=4.

Write Z_site,Z_sat for all zero actual internal memberships, I for the number of units of mutual degree three, eps=1 when m_2<3 and 0 otherwise, z8=floor((4+12m_3)/14)<=m_3. For each unit the total zero count is at most m_i if m_i<=2, and at most m_i+1 otherwise. For the q3 clique there are at most m_2 bad zeros and at most eps good zeros (two good zero leaves would conflict). For q8, Hall gives at most z8 good zeros and there are at most m_3 bad ones. Consequently
```
Z_site+Z_sat <= 2B+I+eps+z8.
H+Z_site >= 2+D_u+p_2+p_3.
n+2S+H+2B <= 19+Z_sat.
```
The second inequality uses the odd-unit one-path zero charge from the previous note; its argument only needs at most three other sites. Together they give n+2S+D_u+p_2+p_3<=17+I+eps+z8. Using S>=4 and S+D_u+o_2+o_3>=8 yields
```
n <= 5+I+z8+(o_2+eps-p_2)+(o_3-p_3).
```

For q3, o_2+eps-p_2<=1. Only the case p_2=0,eps=1 needs explanation. Then at least one good residual leaf exists; pure paired cycles are impossible in a clique, and any mixed cycle must use all three residual leaves and a regular three-orbit. Both omitted regular leaves must be bad and the orbit must contain a deficient cycle leaf (A35), exhausting the three other sites. Thus m_2=0, all other regular groups pair into full ten-cycles, and parity is h_2+1=1+1=0 modulo two. Hence o_2=0. We do NOT assume q3 pathlessness excludes asymmetric incoming incidences in this mixed profile.

For q8 all other sites have clique rows. At a pathless q8 site short regular orbits are impossible (an omitted good leaf would require a path); its regular orbits are full. If odd, there must be exactly one mixed full ten-cycle, since h_3=2 and q8<10. The residual remainder is too short for a pure cycle (minimum six here), so 8-m_3=5 and m_3=3. Thus o_3-p_3<=[m_3=3].

For B<=2, I=0 and m_3<=B<3, giving n<=6+B. For B=3,4 use n<=14-2B. The exhaustive support cover is therefore
```
B=0: n=5,6
B=1: n=5,6,7
B=2: n=5,6,7,8
B=3: n=5,6,7,8
B=4: n=5,6
```

## Verified necessary formulas

Use the unchanged [parameterized generator](../sims/four6_projection90.py), blob 2bc9866c88a78169f7f7a2a7cbc8f7af74ea057e, profile q38, level 2. All conditions and the actual-host-to-CNF bridge are described in the [q7 proof](four6-q7-agent90.md); the differing q3 clique is handled by the actual residual conflict clique constraints and has no pathless-full-orbit restriction because a nonclique site exists. The q8 nonclique row has alpha<=2 by the local weighted/cross-slot bound, and the total external-slot cap is four. Mutual clique overlap applies only if both rows are cliques. No fabricated closed host, no assumption all mutual images are represented.

All 15 symbolic (B,n) formulas passed strict local Lean 4.36.0-rc2 Std.LRAT (checker [Mask594LRAT33.lean](../sims/Mask594LRAT33.lean), blob b2009d49053c698eda8f7f8c0e87de0cca367e82). Exact CNF and LRAT SHA-256, variable/clauses and checked steps are recorded in [the manifest](four6-q38-90-manifest.json). Reproduce with `python3 four6_projection90.py --help` and the profile/level/cover above. The kernel checks the finite exclusions; the mathematical bridge still requires independent review. The subsequent [complete q12 exclusion](q12-distinct-image-closure90.md) leaves only (4,4,8,8) at four sites, and the five/six-site cases.
