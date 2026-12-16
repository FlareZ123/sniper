# Complete C=2 closure of four remaining support families

Agent 101, 2026-12-14, issue #5356. **Author-level finite exclusion.** In the all-heavy order-19 eight-image M=309 branch, no table with C=2 has support family 322, 327, 354 or 356. This theorem concerns C=2 only, not whole supports or C>=3. The 76 new one-default CNFs and the five new two-default residual CNFs have locally generated LRAT certificates accepted by Lean 4.36.0-rc2; the other parts use earlier exact integer projections. The literal-table bridge remains analytic.

## 1. Complete conditional domain

A mixed rescue costs at least seven, so C=2 has no rescue. The complete [mixed-pattern generator](../sims/c2_patterns_agent101.py), based on the split-colour receiver normal form, has at most ten receiver groups and at least eight nondefault rows. Thus the number of defaults is in {1,2,3}. The four fixed mask families and exact counts are:

| Index | Masks | D=1 | D=2 | D=3 | Total |
| --- | --- | ---: | ---: | ---: | ---: |
| 322 | (17,6,12,24,50,164,84,203) | 22 | 381 | 2118 | 2521 |
| 327 | (17,6,12,40,148,50,100,203) | 18 | 312 | 1740 | 2070 |
| 354 | (17,18,36,136,176,42,88,199) | 18 | 288 | 1454 | 1760 |
| 356 | (17,6,132,40,28,176,100,203) | 18 | 294 | 1517 | 1829 |
| Total | | 76 | 1275 | 6829 | 8180 |

The earlier [complete cyclic theorem](c2-cyclic-exclusion-agent101.md) is not needed to restrict this four-family domain: the generated data include every mixed histogram in the stated cases. The previous [D2 proof](two-support-two-default-exclusion-agent101.md), including the [five checked literal residuals](fixed-mixed-lrat-agent101.md), closes the 1275 D2 inputs.

For D3 the prior completed joint-receiver stream had strict support prefix index<845, skipping only the 636 older whole-support LRAT exclusions (indices 0..639 except precisely these four). Its [retained exact survivor data](../sims/c2_completed_prefix_agent101.json), blob b6f7f81844ed07660b620125b6df71789fc6ef15, have 501 records, SHA256 53db96ccad78912655c7ec5130356bc2a044b089dc0a8db3ad39da76297420f5 after gzip/base64 decoding. None of the 501 has index 322,327,354 or356. The prior [joint receiver proof](general-receiver-joint-projection-agent101.md) therefore excludes all D3 cases of these four completed supports. The D3 count 6829 is newly consolidated coverage of inherited completed computation, not a new D3 search or a claim that the interrupted global stream finished.

## 2. New one-default exact physical completion

The [general fixed-U encoder](../sims/fixed_u_sat_general_agent101.py) adapts the earlier [D2 literal bridge](fixed-mixed-lrat-agent101.md), without changing its rank budget, to all three possible default counts. It adds the following necessary clauses.

For a fixed mixed row u, enumerate its full support mask T, containing supp(u) with at most two new coordinates (the prior complete three-restoration exclusion). Write h_z=12-popcount(s_z) and t=H_0. For a chosen T, set H_0=t in 0..6 (positive exactly when 0 in T); the star-row comparison requires

    t + |T intersect (S_0 minus {0})| <= 9.

For each nonstar z put q_z=9-t-|T intersect (S_z minus {0,z})|. Then the B_z comparison is exactly min(H_z,h_z)<=q_z. If q_z<0 the choice is impossible. Otherwise, when z is in T, the integer interval for H_z is

    max(u_z,1) <= H_z <= min(u_z+11, q_z)    if q_z<h_z,
    max(u_z,1) <= H_z <= u_z+11              if q_z>=h_z.

If z is not in T its interval is {0}. The fixed star value must also be at least u_0. Intersect the interval box with sum_z H_z=19. For each coordinate z its exact projection is the integer interval

    [max(lo_z,19-sum_(j!=z) hi_j),
     min(hi_z,19-sum_(j!=z) lo_j)].

This follows because any integer sum between the sums of integer interval endpoints is attained. Union these projections over all T,t. Reject the empty domains; omit physically impossible colour incidences, enforce the resulting per-coordinate domains, and keep the exact row B constraints and the global two-restoration bound. This is a safe projection: every literal table remains represented even when different projected coordinates are chosen inconsistently. The actual row histogram is still computed from one symmetric AA cell table.

For each pair x<y and colour z let q=9-sum_(j!=z)min(u_xj,u_yj). The full pair overlap bound implies min(H_xz,H_yz)<=q. Equality requires the actual cell AA(x,y)=z, because an edge of a different colour would contribute an additional unit above the mandatory mixed minimum of that colour. Both implications are encoded. The exact transported rank slots also satisfy exactly eleven selected loops and 55 selected unordered off-diagonal cells.

Whenever the projected star caps are at most five and the sole extra mixed-star mass is one, its raw rank cost is at least two. If the root mixed entry is two, its AA degree is at most three and at least two of its five negative root slots are omitted. If it is one, the root degree is at most four, costing at least one, and the extra mixed layer has positive rank, costing at least one. If it is zero, the omitted heavy rank-zero position alone costs h_0>=7. This additional conditional bound is already implied by the exact cell/rank costs and never double-counts another colour.

All remaining constraints follow unchanged from the D2 bridge: exact physical symmetric cells and full histograms, pair and B overlaps, strict rank/tie ordering, injective rank transport, and the identity sum_z(A_z+T_z)+sum pair deficits=12. A literal table extends to every auxiliary variable by the specified threshold and transport definitions. Thus CNF UNSAT implies the impossibility of the fixed mixed histogram.

## 3. Complete new D1 certificate ledger

Every one of the 76 generated D1 inputs was solved locally by CaDiCaL 2.1.2 with textual LRAT output and independently checked by the unmodified Lean checker. The [full compact ledger](../sims/d1_certificate_ledger_agent101.txt) records index, family, exact DIMACS dimensions, LRAT actions and CNF SHA256. Aggregate:

- 322: 22/22 PASS; 327: 18/18 PASS; 354: 18/18 PASS; 356: 18/18 PASS.
- 37,909,721 checked proof actions, 28,805..28,999 variables, 265,774..266,815 clauses.
- Ordered input SHA256 042475f6a4a667f1458646ec5a94d15033c959f2f596b2f8cc3c7ddd9616fd66.
- Ordered D3 input SHA256 26de6d668ebebcec243dced8d53177a5e9762bc03b3d8681c05e7cd11a6e97c2.
- SHA256 of the ordered 76 CNF hashes, one per line including the final newline: 1575aa9f955babb6fdc47873193142aef84fbf57a49844dbc9f0a3cc711f7e4b.
- Exact encoder blob c0b077aadbb27763b23ea4f7bceea9e83ec04af7; ledger blob e4f04cd133ebb9c1b7611238b46cfa04c6a0c0bf. The unchanged checker reports only propext, Classical.choice and Quot.sound for check_sound.

The [reproduction wrapper](../sims/replay_four_supports_c2_agent101.py) checks all source pins, exact generator bytes, counts and D3 prefix coverage; regenerates every D1 CNF byte-for-byte; generates a fresh LRAT; and requires Lean acceptance for each. Optional --d3 directly replays the prior D3 projection on the bounded data rather than relying on its retained completed-prefix record. --generate-only checks the input domain and retained D3 records without solving. The local observed LRAT files are regenerated instead of storing gigabytes of proof text. Their exact action counts may vary with solver version/options; the wrapper pins the CNFs and checks every fresh proof. No independent persistent-identity ACCEPT or end-to-end Lean table formalization is claimed.

The complete conditional C=2 slices of these four families are closed. The remaining 839 support families outside the earlier whole-support ledger, and C>=3 even in these four families, remain open. No whole-support LRAT ledger or minimum-order interval increment follows merely from this theorem.
