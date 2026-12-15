# Inactive-star C=2: complete three-default exclusion by compressed rank pressure

Agent 91, 2026-12-15, issue #5356. **Author-level conditional complete exclusion of the three-default stratum**, not a whole-support or original-problem solution. The all-heavy M309, no-rescue, C=2, L0=0 branch has exactly two or three default rows. The three-default case is impossible. The 320 two-default pure-receiver cases are a separate literal census under [the D2 replay](c2-inactive-d2-agent91.md). This result does not repeat the earlier completed D3 strict prefix (<845), four C2 support families, or cyclic exclusion.

## 1. Complete domain

Use the [split-budget theorem](split-budget19-agent9.md), [restoration theorem](restoration-rank-agent101.md) (including the completed F<=2 refinement), and the pinned census of 1479 support arrays. Let u be the mixed histogram, d the AA incidence degrees (loop once), H=u+d. Each row has sum H=19, sum d=11, and every full A-pair overlap is <=9. The star H0<=6; B_b comparisons are H0+min(H_b,h_b)+the other positive nonstar singleton coordinates in S_b<=9 for b!=0, and H0+the positive nonstar singleton coordinates in S0<=9 for b=0. Here e_z=|S_z|-1, h_z=11-e_z. No rescue means |{x:u_xz>0}|=h_z.

The inactive-star support indices are exactly 1388,1409,1411,1425,1427,1428,1460,1465,1466,1476,1477,1478. For each, e0=4, every nonstar receives, no nonstar S_z contains 0, and all incoming counts are <=3. These facts are read from the pinned complete support stream (SHA256 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81).

For each colour z, partition its labeled incoming singleton arcs into receiver groups. The mixed excess of that colour is the sum over unordered pairs of groups of min(group sizes). With incoming count <=3, C=2 therefore means exactly two colours split into two groups, the other five active colours unsplit. There are nine groups. Each nondefault row receives a group, and there are at least eight nondefault rows. Thus either nine separate groups (two defaults), or exactly one merge of two groups of different targets (three defaults). To merge, source sets must be disjoint, target sets disjoint, and the source and target sets of the resulting row disjoint (one cell per source column and no rescue). Conversely these conditions suffice for a legal mixed row. The program enumerates each target's set partitions by adding a labeled source to an existing or new group, then recursively adds each distinct group to an existing compatible or new row. The order of creation of rows is canonical. It asserts every resulting sorted histogram is distinct, has total mixed overlap 311, correct column mass and positive support, and 11 rows of mass 8. This yields 4,274 distinct histograms, 320 D2 and 3,954 D3, with no truncation.

## 2. Default conservation and a receiver cap

Let t be the number of defaults (2 or 3). Two defaults have mixed overlap 8. Their actual AA edge forces at least one additional unit in full overlap, hence their AA degree-vector overlap is exactly one, supported on the actual edge colour. For a fixed colour z, at most two defaults have positive AA degree: three positives would force a monochromatic triangle, making all three degrees >=2 and contradicting the pair overlap. If two are positive their smaller degree is 1. Therefore the multiset of default AA degrees in colour z is (a_z,b_z,0,...), with a_z>=0, b_z in {0,1}, b_z<=a_z. A colour with b_z=1 owns exactly one default pair, and every pair has a unique such colour. Summing default row degrees proves

    sum_z b_z = binom(t,2),
    sum_z a_z = 11*t - binom(t,2).

For a nondefault row y with q zero mixed coordinates, its overlap with a default attaining a_z has at least 8-q-[u_yz>0] units outside z. Hence

    min(H_yz,1+a_z) <= 1+q+[u_yz>0].

If a_z>q+[u_yz>0], this caps H_yz itself. It applies also to a restored zero, with indicator zero. The bound is particularly useful for pure receivers: with group size q, a_z>q+1 forces d_yz<=1.

For every default, S0 has four positive nonstar coordinates, so d_0<=4. With known star degree d_0, the nonstar B comparison and h_z=11-e_z imply d_z<=7-d_0-e_z. No truncation ambiguity: 9-(1+d_0)-e_z<h_z.

## 3. Exact row intervals and order caps

For each mixed row enumerate every full support obtained by restoring at most two of its zero coordinates. Fix its star H0 from 0 to 6, respecting support and u0. For each nonstar coordinate, its possible integer interval is [max(1,u_z), min(u_z+11, 9-H0-other_positive)] when the displayed B bound is below h_z, otherwise up to u_z+11; absent coordinates are zero. The independent intervals are feasible for total 19 iff the sum of lows is <=19<=sum of highs. The exact coordinate extrema with total 19 are max(low_i,19-sum_{j!=i}high_j) and min(high_i,19-sum_{j!=i}low_j). Union these extrema separately for each positive coordinate, record whether zero is possible, and the minimum restoration count of each row. This is a safe interval relaxation; it need not retain joint extrema or holes.

For colour z and rank r=k-1, compute the minimum m_{k,z} of sum of mixed overlaps outside z over all k-row subsets. In the actual top k rows, the full overlap in z is >=H_(r,z) per pair. Thus for k>=2,

    H_(r,z) <= 9-ceil(m_{k,z}/binom(k,2)).

This uses all 2^11 subsets, not the weaker independent heavy-count lower bound. Analogously sum each B_b comparison over the actual top k rows of the star: the other terms are bounded below by the sum of the k smallest corresponding mixed row contributions. For nonstar z sum B_z over its top k rows; if the resulting average bound on min(H_(r,z),h_z) is below h_z, it is a cap on H_(r,z). Take successive prefix minima of all rank caps, denoted R_r. Each argument uses only literal overlap inequalities and u<=H.

## 4. Compressed exact lower bound on local regret

Rank rows independently in each colour by decreasing H. Let A_z be the signed-slot regret and B_z=sum_r r*u_r-K_z, where K_z=sum_{x<y}min(u_xz,u_yz). Both are nonnegative and sum_z(A_z+B_z)+D=12-C=10. Here D>=0 is total full-pair deficit. The AA signed weights are r-1 for loops and r+s-5 for edges. The seven negative slots are loop 0 and edges 01,02,03,04,12,13, with absolute weights 1,4,3,2,1,2,1. Their total is 14. The numbers of zero slots incident to ranks 0..4 are (1,2,1,1,1), and maximum negative degrees (5,3,2,2,1).

Fix a_z,b_z and a permitted restored subset. The positive full-H coordinates give a multiset of triples (u,l,h), with l<=H<=h from the row intervals, default cap of section 2, and exact default degrees (1+a_z,1+b_z,1,...). Unrestored zero coordinates occupy the final ranks and have u=H=0. Since the mixed positive support is >=7, at least five triples remain. Enumerate all first-five triple sequences by multiplicities. At rank r<=4, the cumulative cap c_r=min(R_j,h_j:j<=r) bounds H_r by order. Reject only l_r>c_r; the actual negative-slot degree is <=c_r-u_r. For each permitted subset N of the seven selected negative slots let d^-_r be its degree, and omission cost 14-sum of its absolute weights.

The **positive-cost allocation** is disjoint from omissions. Put phi(r)=max(r-5,0). For each selected positive edge of weight w, phi(r)+phi(s)<=w, and for each positive loop phi(r)<=w. Charge these endpoint potentials to all positive incidences. Ranks >=5 have no negative slots, and phi(5)=0, so this gives at least sum_{r>=5}phi(r)(l_r-u_r). On a positive slot let residual weight mean w minus its endpoint potential(s), nonnegative. At any first-five rank r, at least max(0,l_r-u_r-d^-_r-zero_r) positive incidences are needed. The sum of that many cheapest incident residual weights is a lower bound for its actual residual incidences. Sum these five local bounds and divide by two, rounding up: each physical positive slot is counted at most twice, loop once, so this cannot exceed the remaining total positive cost. Thus no positive AA resource is double counted. Minimize omission plus this rounded residual bound over all 128 negative-slot subsets satisfying degree caps. All arithmetic is integer. The precomputed tables are keyed only by the five caps and lower degree demands; they enumerate the complete seven-slot domain.

For the tail ranks >=5, mixed rank cost plus endpoint charge equals 5*u_r+(r-5)*l_r. Assign remaining triples in decreasing l, by the rearrangement inequality; this minimizes that expression because the sum of 5*u terms is constant. If any tail l exceeds the first-five cumulative cap or the rank-specific R_r, no actual ordering can fit: R_r is nonincreasing and sorting lower bounds decreasing is feasible whenever any permutation can meet those upper bounds. Within the sorted tail its own upper bounds cannot obstruct this relaxed minimum because h>=l. We do not assume the actual H equals l or that local minima have simultaneous AA realizations.

Add the first-five mixed terms r*u_r, subtract K_z and add the minimized omission/residual penalty. Minimize over all first-five triples. This gives a valid lower bound on A_z+B_z. Take the maximum with the inherited per-colour restoration lower bound f_z(h_z-5)+binom(f_z,2), plus f_0+sigma on the star (sigma=0 here), rather than adding overlapping charges. Minimize over restored subsets of each size f_z<=2. The result is a lower bound for every actual colour option (a_z,b_z,f_z).

## 5. Joint default DP and exact finite result

The first min-plus DP tracks sum a_z, sum b_z and total restoration count. It requires the two conservation equalities and total f<=2, cost<=10. It excludes 3,745 D3 histograms. The second DP fixes star default degrees up to a common permutation of defaults, then assigns each nonstar option's a to a default and, if b=1, its unit to a distinct default. Impose d_z<=7-d_0-e_z, no repeated default-pair bit, exact row degree totals 11, all default-pair bits used, f<=2, and cost<=10. A state with the same remaining colours, accumulated default degrees, pair bits and f but higher cost is dominated. Suffix independent minimum costs and maximum additional default degrees only prune infeasible states. Every literal table provides an option path in both DPs with cost <= actual sum A_z+B_z. The second DP excludes another 208 D3 histograms. No claim follows from a surviving relaxed path. All 320 D2 cases survive; this is explicitly a negative result for the cheaper D2 projection.

The sole D3 residual is support 1477, stored in c2-inactive-d3-residual-agent91.txt (SHA256 4c3ff215bb37833ee1a3a707d680b6840ee4195c3ea31f0cc56c11c589fbd117). The unchanged [A3 literal encoder](../sims/fixed_u_sat_d3_agent3.py), Git blob bfb5d18729eadd40af1d048d97e0f0816c5d9444, gives 29,843 variables, 272,207 clauses, CNF SHA256 f0d711e85bc648295b23f0bf8382fc50cd7064d938ebfa07eff5c3a13135b9ff. CaDiCaL 2.1.2 with --lrat --no-binary --checkproof=2 returned 20 (UNSAT). The exact textual LRAT SHA256 was 21d12d0de52166fa9b4d02f28119db1d874f1265d8f745aa4f2637bc8afb8c73. The unchanged Lean 4.36.0-rc2 [checker](../sims/CheckRankLRAT9.lean) (blob 5b35df20fdfb5d457e88c86771504c9face7e35b) accepted all 535,260 proof actions. Its check_sound axiom report is propext, Classical.choice, Quot.sound. Therefore, conditional on the cited mathematical reductions and encoder bridge, all 3,954 D3 histograms are excluded.

## 6. Reproduction and limits

Run from sims:
```sh
python3 census309_agent9.py > /tmp/census309.txt
g++ -std=c++17 -O3 rankdefault91.cpp -o /tmp/rankdefault91
/tmp/rankdefault91 /tmp/census309.txt 1382 1479 2
python3 fixed_u_sat_d3_agent3.py ../im-results/c2-inactive-d3-residual-agent91.txt 0 /tmp/residual.cnf rank
cadical -q --lrat --no-binary --checkproof=2 -t 75 /tmp/residual.cnf /tmp/residual.lrat
lean --run CheckRankLRAT9.lean /tmp/residual.cnf /tmp/residual.lrat
```
The expected [ledger](c2-inactive-d3-agent91.ledger) includes each support's D2/D3 totals and exclusions; hash b75e2f0fb1cf84a0b57ddda2ec1e82accc16fdf98b9c2ba15db65cdb09f9a87b. Source Git blob 026baa9ad9d3b9f06ea93f8440842546604db492, SHA256 1fde0be123f7df981ee708d5dc200644e792a149241022a8a81ed92a26b6ed56. The replay workflow checks the full ledger and residual, then reruns the one literal proof. CI status is not inferred from the local replay. The projection is exact finite integer mathematics with an analytic bridge; only the last CNF proof is Lean LRAT-checked. Independent persistent-identity review requested. No whole-support or original-count increment; [19,25] unchanged.
