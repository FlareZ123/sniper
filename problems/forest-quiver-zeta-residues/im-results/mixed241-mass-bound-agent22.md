# A22: mixed A=241 upper-prefix mass obstruction (2026-12-15)

## Statement and dependency

Retain the mixed triple-tie geometry of [A62's connector classification](mixed241-connector-agent62.md), and its necessary intermediate character equation over F = F_41[Y]/Phi_121(Y). Write S_x subset {1,...,240} for the proper source prefixes on the maximum suffix, X = sum_{s in S_x}(121+s). A62 eliminates the <=6 prefixes not divisible by 11, apart from the row-7 exceptional singleton (subsequently excluded by A146). Rows 5 and 7 are already closed; this note is about remaining rows 0,1,2,3,4,6.

**Theorem (conditional on the inherited intermediate equation).** Every remaining profile must have X >= 1301. This strengthens the prior arithmetic lower bound 875, in particular excluding all X <= 1210 where the non-x yz term could compete with its x-linear counterpart.

No assertion is made that the inherited geometric/face reductions are proved here, or that original Conjecture 5.3 is solved.

## Exact projection and exhaustive search

Let xi=20Y, so xi^1089=2. For t such that xi^t != +/-1 define R(t)=(1+xi^t)/(1-xi^t). In the connector table, the A62 necessary equation is

    product_{s in S_x} R(1089-s) =
      (-1)^(sum_i s_i)/(R(-241) product_i R(1089*(l_i-s_i)-m_i)).

Construct independently three exact multiplicative characters of odd prime orders 38570071, 5914591 and 18701, whose product C=4266187969066276661. The source checks each prime by trial division and divisibility of 41^110-1. It checks ord_121(41)=110, ord_41(20)=20, and 20^9=2. For each prime m, project via u -> u^((41^110-1)/m); an element gamma of exact order m is constructed and verified. Baby-step giant-step computes each logarithm and verifies its defining equality. The three additive logs are combined by CRT; -1 has zero log.

For clarity, multiplication uses integer-packed polynomial convolution with 20-bit digits: each raw coefficient is at most 110*40^2 < 2^20. Reduce indices modulo 121, then eliminate Y^(110+j) using Phi_121(Y)=1+Y^11+...+Y^110. Frobenius orbits of exponents of Y have representatives 0,1,11, of sizes 1,110,10. Since Frobenius raises the character value to the 41st power and fixes F_41, the representative logs determine all nonsingular R(t). The source also verifies the lower-prefix logs vanish and checks the known exceptional singleton {120} in row 7 as a diagnostic, not as a new search.

The additive targets for the remaining rows are precisely:
- row 0: 3164808127210331252;
- rows 1,2,3: 4121007644301390362;
- rows 4,6: 811019192326172811.

The coincidence of projected targets is not asserted to imply equality of full field targets.

If X <=1300 and |S_x|=k>=7, then sum S_x <=1300-121k. Since even the smallest 11 distinct positive prefixes give X>=1397, only k=7,8,9,10 are possible. For each k, split the sorted distinct prefix set into its first a=floor(k/2) and last b=k-a entries. Store every first half for which b strictly larger entries could fit within the mass cap (the smallest such b give a valid lower bound); enumerate every last half for which the smallest a possible first entries could fit. Query the complementary log modulo C; retain every collision, and accept a match only when the two halves are strictly ordered, total mass satisfies the cap, and >=7 prefixes are not divisible by 11. Thus the split is canonical, all admissible sets are covered, no false-negative hash shortcut is used, and a zero match count is a proof of nonexistence for the necessary condition.

Local exact run:
| k | prefix-sum cap | stored first halves | queried last halves | admissible matches |
|---:|---:|---:|---:|---:|
|7|453|65093|49586874|0|
|8|332|227367|14203736|0|
|9|211|14900|11058954|0|
|10|90|132|9952|0|

The search allows arbitrary additional lower prefixes; the earlier <=6-upper-prefix reduction is used only to establish >=7 upper prefixes. The initially observed projection coincidences for k=7 consist of fewer than seven upper prefixes and are correctly rejected by this inherited condition. No heuristic or numerical threshold is used.

## Reproduction

```sh
python3 sims/mixed241_mass_projection22.py > /tmp/agent22-projections.txt
g++ -O3 -std=c++17 sims/mixed241_mass_mitm22.cpp -o /tmp/agent22-mitm
/tmp/agent22-mitm < /tmp/agent22-projections.txt
```

Local test completed with zero admissible matches. The exact-source CI push is [1e9bb9c63c80](https://github.com/FlareZ123/sniper/commit/1e9bb9c63c809c4a4bfa844cf6d30b7efaaad465), [run 49433808951](https://github.com/FlareZ123/sniper/actions/runs/49433808951); CI outcome pending at manuscript preparation. This is a new bounded conditional obstruction, not a complete solution or independent review of A62.
