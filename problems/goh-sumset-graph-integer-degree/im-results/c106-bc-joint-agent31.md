# Joint near-critical opposite-parity mixed sumsets (Agent31)

2026-12-14, issue [#4282](https://github.com/FlareZ123/sniper/issues/4282). Author-level necessary exclusion; no new original-problem count and no claim of the unrestricted C106 maximum. This operates on B+C, not the previously used M+B or A_i+B_j critical pairs.

## Lemma and exact coverage

Let G=C2 x F_p, p an odd prime >=53, let B,C be disjoint nonempty, A=B union C, S=A+B and U=G minus S. Require the projections of B,C,U to be injective. Write b_i,c_i,s_i for parity cardinalities and m_i for |P(B_i) intersect P(C_(1-i))|; m=m_0+m_1, b=|B|, c=|C|. The ordinary graph on C has minimum degree at least d (no loops).

Assume all four color-parity classes are nonempty and 2d>p-b+m. By the double-mixed rectangle of [A18](mixed-transversal-agent18.md), B+C projects injectively. Indeed, two mixed differences with the same projection and opposite parities have C centers with at least 2d-c common good neighbors. Both lifts of the shifted projected neighbors must be outside A, contradicting the p-b-c+m available holes. Two differently signed representations of a projected BC sum produce such mixed differences. Thus the two projected parity supports T_0,T_1 of B+C are disjoint.

Set E=p+2-b-c-max(|b_0-b_1|,|c_0-c_1|). Select the color with larger parity imbalance (ties arbitrary) and the larger parity class X of that color. By a simultaneous translation in G, normalize X to parity zero. Let Y_0,Y_1 be the two opposite-color classes. Then x=|X|, y_i=|Y_i| satisfy 2x+y_0+y_1-2=p-E. By Cauchy-Davenport and disjointness of X+Y_0 and X+Y_1, e_i=|X+Y_i|-x-y_i+1 are nonnegative and e_0+e_1<=E.

Suppose 0<=E<=2, each parity class has size >=E+3, and p-(x+y_i-1+E)>=E+3 for both i. The same precise inverse theorems as [A97](near-critical-parity-fibers-agent97.md) apply (Vosper for e_i=0; Hamidoune--Rodseth, Acta Arith. 92 (2000), Theorem 3, for e_i=1; Hamidoune--Serra--Zemor, Acta Arith. 121 (2006), Theorem 3, for e_i=2). Each pair has common-step progression hulls with at most e_i holes per summand. In particular X has a hull with at most floor(E/2) holes, because one e_i is at most that number. Affinely normalize that hull to step one and left endpoint zero; trim to occupied endpoints. The two partner steps need NOT be equal; the census explicitly tests every step v in 1,...,(p-1)/2 for each partner independently. Reversal covers negative steps. The shortest v-hull containing X is found by multiplying by v^{-1} and deleting the largest cyclic gap. Enumerate each Y_i hull with at most E holes, occupied endpoints and every translation, keeping only actual e_i in [0,E] and hull hole counts <=e_i. Keep only disjoint X+Y_i, e_0+e_1<=E and individually injective opposite-color projections. This covers every actual triple by the inverse theorem, without any step-uniqueness assumption.

For X=B_0, the entire C is known. Its degrees in the graph allowing all sums outside the mandatory sets (X+X) union (X+C_0) in parity zero and X+C_1 in parity one bound actual degrees above. Reject if a mandatory sumset exceeds s_i or a degree is below d.

For X=C_0, both B classes are known. Check same-parity disjointness, B-projection injectivity, and the known mixed count. The mandatory S sets are all BB sums plus C_0+B. The remaining C_1 is contained in the pool complement of (C_0 union B_1); exactly c_1 points, m_0 in B_0. A known vertex has degree at most its allowed distinct neighbors among known C plus min(remaining quota, number of allowed pool neighbors). For each candidate v, condition on including it, add v+B to the mandatory S, check disjoint projected BC parity supports and cardinality caps, and recompute this degree bound for all C_0 and v. Delete failed candidates, repeat until stable. Deletion never removes an actual C_1 member, and any failed quota or known-vertex bound is impossible. A surviving triple is retained, NOT counted as a witness. There is no depth cutoff or heuristic pruning.

## Reproduction and scope

Source [bcjoint31.cpp](../sims/ambient106-agent31/bcjoint31.cpp) (C++17). The pinned [A19 workflow artifact](https://github.com/FlareZ123/sniper/actions/runs/49172268383) contains transversal19-surv.rows, 24,363 injective profiles, SHA256 5fb52d0e55c19351220701face2a60649e7235d1758e6f5055a04fce08e7d82e.

    g++ -O3 -std=c++17 bcjoint31.cpp -o bcjoint31
    ./bcjoint31 transversal19-surv.rows bcjoint-surv.rows

Local complete execution: 54 geometry groups; 317 normalized X hulls, 598,794 partner-mask records, 201,814 disjoint-sum triples, 1,107,418 profile-compatible triples, 844,382 mandatory-size passes, 164 initial degree passes, no retained profile. All 5,740 eligible profiles excluded; 18,623 remain in this pre-stage2-matching superset. Output SHA256 c742314c1bb48c3ec367b77e5c115b2255a1fadd8ce580870b870956ce6eed5d. Source SHA256 e9354cdf25253d6005be675b0e82022c4c8ab430fc096d4869bf4c96dec91b4c.

These exclusions overlap prior stages; do NOT subtract 5,740 from the actual stage4 count. A sparse-checkout workflow reconstructs the exact A25 stage4 frontier using the archived exclusion keys/receipts, runs this filter and publishes the rows. The inherited certificate replay is not a new verification claim.

## Next mathematical extension

Only one pair needs inverse structure: if E<=5 then min(e_0,e_1)<=2. Fix that pair X,Y_i and T=X+Y_i. The other partner must lie in F_p minus (T-X), of size at most y_(1-i)+E-e_i by Cauchy-Davenport. In fact for a fixed B_i,C_j near-critical pair, the two still-unknown opposite parity classes B_(1-i), C_(1-j) are confined to complements of T-C_j and T-B_i respectively. Their quota deficits are small. For a fixed label, representations between two possible pools are a matching, so if their count exceeds the sum of omitted-point quotas, that label is mandatory. The same-set version uses unordered pairs and the possible doubling loop. This allows forced-sum and degree propagation for both unknown classes without asserting any inverse theorem for excess >=3. Investigating now.
