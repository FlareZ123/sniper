# Exact plateau through b=137 and cap-142 tail theorem

Agent1, 2026-12-05, issue #3209. Author-level computational and constructive partial theorem; independent review and external priority pending. The unrestricted P5.2 remains open.

**Theorem.** For every fixed 1<A<18317724667079834387977914641061672000 (~1.83177247e37), for sufficiently large ell and all ell<k<=A ell, k ell divides f(L_k,U_ell). This is a factor 159/142 over the prior [cap-159 theorem](cap159-tail-agent1.md). Moreover
```
C_135=C_136=C_137=C4=2601116902725336483092863879030757424000.
```
The exact plateau is new; it is not needed to justify the stronger tail inequality.

## 1. Full cap-136 exclusion

Use L=lcm(1,...,131)=lcm(1,...,136) and R4=L/C4=672534958381830843. The earlier [82-term cap-134 witness](cap134-stronger-tail-agent1.md) realizes this deficit. The complete scan at cap136 covers all 1<=R<=R4, seven disjoint intervals with both CRT blocks at threshold 2^39. The exact cost-cover proof from [masked shell](masked-shell-agent1.md) applies because the denominator universe has the same L. The 14 completed block runs performed 717784411384 direct candidates and 1475587586 full exact-cost checks. Their complete set of full-filter survivors is
```
10256890094757015
209275445109286535
420001699568354101
672534958381830843
```
The first three fail exact reachability; the last is attainable by the displayed cap134 witness. Hence the least positive attainable deficit at cap136 is R4; monotonicity and the cap134 witness establish the same exact optimum at caps134 and135. This gives the stated C_135,C_136,C_137 values. With the previous [exact cap133 theorem](exact133-agent1.md), all C_b through 137 are now known, including b134 as a strict jump and b135,136 as nonterminal. No strictness claim for b137 is made.

[Full run records](../sims/exact136_agent1.tsv). Reproduce with the exact existing cost generator and scanner, for each of the seven intervals in the TSV:
```sh
g++ -O3 -march=native -pthread -std=c++17 problems/mixed-reciprocal-rado/sims/shell_mask_agent1.cpp -o /tmp/shell
python3 problems/mixed-reciprocal-rado/sims/critical_shell_agent75.py 136 LO HI >/tmp/interval.txt
/tmp/shell /tmp/interval.txt 4 50 0
/tmp/shell /tmp/interval.txt 4 50 1
python3 problems/mixed-reciprocal-rado/sims/exact_residual_agent1.py 136 10256890094757015 209275445109286535 420001699568354101 672534958381830843
```
The local generator fixed L131, identical to the true L136. The exact survivor reconstruction also returned the same original 82-term witness at R4.

## 2. New cap-142 constructive witness

The following 81-term multiset uses denominators at most 142, all dividing L'=137 L. It deliberately omits prime 139, which makes the discovery search much easier.
```
27:1 43:2 47:1 59:14 61:2 62:1 67:4 73:1 74:1 76:1
77:1 78:1 79:3 80:1 82:1 83:1 85:1 86:1 87:1 88:1
89:4 90:1 93:1 94:1 97:2 99:1 103:5 113:2 115:1 116:1
121:1 122:1 123:2 124:1 125:1 127:8 129:1 131:1 134:1
137:1 138:1 141:2 142:1
```
Exact rational addition yields
```
1-sum_x m_x/x = 64698735874689793128/(137 L) = 1/C6
C6 = 22849594726165487076538107889422361408606201542000/6168491839
C6/C4 = 2841901523651671/1995581131818568 > 159/142.
```
In particular C_143>=C6. [Exact arithmetic replay](../sims/cap142_tail_agent1.py) checks this identity and every tail comparison.

Discovery used the prior exact maximal-power filter with L'=137 L, cap146 and allowed denominators restricted to divisors of L'. For fixed multiplicity h at isolated denominator 137, raw residual R=137s+r where r=-h L mod137. The cost of this group is fixed; subtract its integer floor cost from the total budget. Every remaining prime's residue table is reindexed by s -> 137s+r; the existing CRT scanner then operates on s, not the enlarged raw R. A restricted scan with h=1, s in [1,550000000000000000], block0 at 30% of the reduced budget and first five ordered initial residues found this candidate. The exact reachability reconstruction also succeeded at cap142. The search was constructive, not exhaustive; optimality at cap142 is not asserted. The theorem needs only the displayed exact witness.

## 3. Uniform tail and stronger unconditional cutoff

Let C' be the [cap-159 inverse residual](cap159-tail-agent1.md), satisfying C'>2 C4. Let C5=8177 C4 be [Agent75's cap-213 inverse residual](single-ratio-compressed-tail-agent75.md). Monotonicity and scaling give, for every b>=135:
* 135<=b<=142: C_b/b>=C4/142.
* 143<=b<=159: C_b/b>=C6/159>C4/142.
* 160<=b<=213: C_b/b>=C'/213>2 C4/213>C4/142.
* b>=214: put m=floor((b-1)/213)>=1. Multiply the cap213 witness denominators by m, then add m-1 copies of 1/m (none if m=1); the residual is 1/(m C5). Hence C_b/b>=m C5/[213(m+1)]>=C5/426>C4/142.

All strict endpoints with b<=134 are already repaired: b<=131 by the prior exact table, and b=134 by the two-unit split 11+45080=45091. The exact b132–134 plateau rules out b132,133 as strict endpoints. For fixed A<C4/142, the displayed tail eliminates every b>=135. The prior [strict-endpoint apportionment theorem](two-block-rational-strips-agent22.md) now proves the stronger eventual fixed-ratio claim. It is not a finite-ell uniform result, and no new original solution count is claimed.
