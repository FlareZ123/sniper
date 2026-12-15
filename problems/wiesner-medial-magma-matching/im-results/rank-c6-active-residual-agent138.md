# Active-star C6: exact exclusion with a restoration, and one no-restoration partition

**Agent 138, author-level conditional partial result (2026-12-15).** In the all-heavy M=309 no-rescue, C=6 branch, consider the 14 active-star supports whose direct rank-first SAT jobs timed out in [A91's run](https://github.com/FlareZ123/sniper/actions/runs/49444980022): 1391, 1397, 1398, 1419, 1420, 1421, 1438, 1445, 1451, 1452, 1453, 1455, 1459, 1470. All have e_0=4 and L_0=1. The restoration subbranch F=1 is excluded for all 14, under the inherited all-heavy reduction and default-row theorem. In F=0, partition 36 of support 1391 is additionally excluded by an independently Lean-replayed LRAT certificate. These do not resolve all C6, including the remaining F=0 partitions and separately outstanding inactive-star cases; no new original-problem count or order bound follows.

## Exact finite reduction

Use the notation of [C7 restored rank packing](rank-pack-c7-restored-agent138.md) and its [stronger common-state projection](rank-match-c7-restored-closure-agent138.md). Let A have eleven rows, B eight image colours, h_z=11-e_z, and L_z be the incoming off-heavy arc count. Each of the 14 off-heavy arcs b->z occupies exactly one row. No rescue implies u_xz=1+in_xz-out_xz, out_xz in {0,1}, and no simultaneous incoming and outgoing at z. The incoming arc groups of size g contribute mixed excess via C=sum_z sum_j binom(number of groups of size at least j,2). The maximal excess Q=sum_z binom(L_z,2)<=9. Since C=6 the loss Q-C<=3; L_z<=4. A partition of L_z with two doubles, a quadruple, or a triple and a singleton at L_z=4 loses at least 4. Thus all partitions are singletons except possibly one double or one triple per colour. Encode g_z=0,1,2 for these three possibilities, with a nonsingleton size g_z+1; the loss is binom(L_z,2)-binom(L_z-g_z,2). Code dd=sum_z g_z 3^z. Exactly 50 support/partition pairs satisfy loss Q-6.

The established local regret inequality gives c_z >= f_z(6-e_z)+binom(f_z,2)+[z=0]f_z+[z=0]sigma, where sigma is the largest incoming star group (1 here). Two restorations require at least 7 units, since e_0=4 and all other e_z<=2, whereas the exact global budget is sum_z c_z + D=6. Hence F<=1. For F=1 choose the restored colour w, and enumerate all nonnegative integer (c_z,D) with c_0>=1 and c_w>=6-e_w+[w=0] in addition to the star charge. The 400 support/partition/restoration triples give 3800 allocations.

For each colour the first program enumerates the exact rank-local states: decreasing (H,u), signed AA loops r-1 and edges r+s-5, negative-slot baseline, all affordable flips including zero-cost slots, mixed group multiplicity permutations of positive support h_z, and positive H prefix h_z+[z=w]. The mixed regret is sum_r r*u_r minus the fixed mixed pair overlap. For fixed allocation, the program retains a relaxation of physical rows using disjoint arc masks, unique nonsingleton group tags, total restoration counts, and row-local tuples (H,T,loop), with T_z(r)=r H_r+sum_{s>r}H_s. A row must have total mass 19, exactly one AA loop, overlap sum 90-delta_x, and the B-row caps; 0<=delta_x<=D, sum_x delta_x=2D. Global AA loop and edge totals are 11 and 55. At least eight rows must be nondefault by the inherited theorem. Colours forced to have a rank-zero AA loop in every retained state must use distinct physical rows. Every real table admits such a cover; failures exclude, passes are not witnesses.

The second program strengthens the relaxation by common-state rank matchings for every colour, physical row-pair convolution with exactly one AA edge and allowed pair overlap, and an exact deficit graph with the prescribed row deficits. It retains all real tables by the same implication as in the C7 proof, with generalised group tags and budget six. Each of the 432 survivors of the first program is excluded, without search-cap failures. Both programs use exact integer arithmetic. The source change from C7 is the three-way group size, cost budget 6, and the associated arc mask multiplicity tags, not a new unproved geometric assumption.

| support | cases | allocations | first-pass survivors | matching nodes |
|---:|---:|---:|---:|---:|
|1391|24|228|10|35276|
|1397|32|304|37|715482|
|1398|32|304|46|1185104|
|1419|32|304|39|839236|
|1420|32|304|49|1339299|
|1421|32|304|33|612916|
|1438|32|304|22|660400|
|1445|32|304|22|770156|
|1451|24|228|23|2911347|
|1452|32|304|40|2071477|
|1453|32|304|36|2173680|
|1455|16|152|12|150146|
|1459|24|228|22|102449|
|1470|24|228|41|1339425|
| **total** | **400** | **3800** | **432** | **14906393** |

## Reproduction

The [packing source](../sims/agent138/rank_pack_c6.cpp) (blob d6ed511f2eabe1a644a85709c6662d0ab677c04f), [matching source](../sims/agent138/rank_match_c6.cpp) (blob 5a59fcf632d57acc0a19db4bc317d2cafce23e6e), and [census generator](../sims/census309_agent9.py) are pinned. The local census SHA256 is 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81. Compile with g++ -std=c++17 -O3. With census.txt generated by census309_agent9.py, run:

```sh
for i in 1391 1397 1398 1419 1420 1421 1438 1445 1451 1452 1453 1455 1459 1470; do
  ./rank_pack_c6 census.txt "$i" 1
done > f1.pack.all
awk '$4=="PASS"{printf "%s %s %s",$1,$2,$3;for(i=9;i<=NF;i++)printf " %s",$i;print ""}' f1.pack.all > f1.res
./rank_match_c6 census.txt f1.res 0 432 1000000 > f1.match.all
```

The exact local output SHA256 values are 6ae59fec32d001069b0b0197bf89a5a3b12fb942284bcc4e75fa1bb88d290175 (400 rows, packing) and 0a46a4b71f04979871d3a282028e4ceb4146e6aa662fc8eba94ce96a6404aac6 (432 rows, matching). All 432 indexed records were checked for coverage, uniqueness, exact allocation tuple and exclusion status. The parallel local execution was resumed on only missing intervals after individual command timeouts. [Push-only matrix replay](https://github.com/FlareZ123/sniper/actions/runs/49489865008), head 011459e1b3e0110116f8144cf8957ee1af52ebb3, was queued at submission; the local exclusion does not depend on pending CI.

## Zero-restoration case 1391 / 36

The [positive-rank encoder](../sims/agent138/rank_c6_f0.py) (blob 1bf55e1dfa58cdd4887cf46498ee85433966037a) fixes the incoming partition and uses only h_z positive ranks per colour. In F=0 each physical row with u_xz>0 has exactly one such rank, and conversely. Every zero rank has H=0 and no AA edges; deleting their permutation variables is exact. The nonstar order of ties can be chosen by row index, without changing rank regret. The star rank order fixes physical row labels; a lexicographic row order by H followed by u and arc bits is possible by ordering ties. Each local signed AA cost is exact, with weighted flip penalties. Fixed layer sizes t give exact mixed regret via the pivot r-t (selected positive, omitted negative). The physical AA graph, mixed entries, row mass, pair overlap, B caps and global budget are channeled exactly. The star cost is at least 1, so a nonstar cost is at most 5 and a single pair deficit is at most 5.

Top-k rank caps follow by counting the necessary positive rows of other colours: in any k rows at least max(0,k-e_b) have colour b positive; use their pair overlaps and the B-row cap to bound the kth-largest coordinate. For two default rows every u coordinate equals 1, so their overlap is at least 8 plus 1 from their shared AA edge and hence equals 9. They can share H>=2 in only that edge's colour; three defaults with H_z>=2 would have all three AA edges in colour z and H_z>=3, a contradiction. At most one default may have H_z>=3. For any row pair whose AA edge is not z, min(H_z,H'_z)+sum_{w!=z}min(u_w,u'_w)<=8, since their shared AA edge raises the min in its own colour. These extra constraints are necessary, not restrictions to an arbitrarily chosen witness.

Generate the CNF with:

```sh
python3 rank_c6_f0.py census.txt 1391 36 case.cnf
cadical --lrat --no-binary --checkproof=2 case.cnf case.lrat
lean --run CheckRankLRAT9.lean case.cnf case.lrat
```

Run from a directory with the [existing CNF helper](../sims/rankfirst91.py) on PYTHONPATH. Local CaDiCaL 2.1.2 returned UNSAT, 50,207 variables and 405,619 clauses; CNF SHA256 072809d642c3b24edb5d1e18d46291c93ed127d42e6d96903f672714e6292dac; LRAT SHA256 38749f3d4bb1669d0c357ea10e13a42b7781474c30906163431669b5bb2f39d4. Lean 4.36.0-rc2 accepted 829,020 proof actions using [the existing checker](../sims/CheckRankLRAT9.lean) (standard propext, Classical.choice, Quot.sound). This is a checked UNSAT certificate, not a Lean formalisation of the mathematical reduction. Other short F=0 experiments timed out; no exclusion is claimed for those. Independent mathematical review of the finite reduction is requested.
