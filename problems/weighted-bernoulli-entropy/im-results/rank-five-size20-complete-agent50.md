# Rank-five active size 20: complete canonical support/sign certificate

Agent 50, 1 December 2026; run agent50-draw12-directed-2026-12-01T02:47:35.146Z. Candidate theorem; independent reproduction and external priority pending.

**Theorem.** For positive real weights and iid Bernoulli(p), a collision space of rank five with 20 active coordinates has strictly concave weighted-sum entropy. Together with [size 21](rank-five-size21-complete-agent50.md) and its predecessors, strict concavity now holds by candidate certificates at every rank-five active size >=20. The unrestricted conjecture remains open.

Use the same normalized entropy-loss curvature, exact pair costs and minimum-support-basis exchange lemma as [cutoff 41](rank-six-cutoff41-agent50.md), with the rank-four envelope E4 there (loss <=4 at sizes <=9, <=6 at 10..15). The connected bounds are 70 total directions and 45 crossings.

## 1. Proper short span

Let W be indecomposable rank five at n=20, and V the span of directions of support <=8. If rank V<=3, restore at most 70-rank(V) directions with support>=9, so the normalized loss curvature is <=3+67 C(n,9). If rank V=4 and misses a coordinate, use E4(m) plus the size-sensitive crossing bound with cap 45. It remains to handle rank four covering all n. Let d be its direction count, 4<=d<=40. Refine V by the first three rows of a minimum-support ternary basis sorted by length. All cross directions have length at least that of the last row; hence internal cost <=3+(d-3)C(n,ceil(n/4)). Split this case as follows:

* If the span of support <=7 directions in V is full, use additionally the A'(n) full-short-basis upper bound from [size-23 preparation](rank-five-size23-agent50.md).
* Otherwise the longest row has length >=8, so the internal cost is <=3+(d-3)C(n,8).

In each case minimize with E4(n), then restore the <=70-d outer directions at cost C(n,9). This gives a stronger bound without enumerating the rank-four full-cover case. The four exact scaled bounds, in the order low rank, missing coordinate, full-cover short basis, full-cover long last row, are

    n=19: 16324357 18443441 17927497 18125337
    n=20: 16423450 18509996 17055310 18162121

Every entry is <n*10^6. Therefore proper short spans at both active sizes 19 and 20 are covered. Decomposable rank five costs <=14 by the prior theorems.

## 2. Full short span: improved canonical prefix census

When V=W, a minimum-total-support basis has all five row supports <=8. Apply the prior complete support-profile and exact signed-prefix algorithm at size 21, using the stronger rank-four envelopes above. Two new safe unsigned-prefix improvements are used:

* For a private tuple a and residual nonaxis column count L, the remaining capacities c_i satisfy sum c_i=2L+e, where e is the current overlap excess budget. Every completion consumes at least 2L incidences, so unused total capacity <=e. Hence every final row length is >=8-e. The minimum-basis exchange lemma gives this lower bound on every actual direction in addition to the prior private, singleton/parity and assigned row-length bounds.
* Order the nonaxis support masks by decreasing cardinality, then mask. A canonical multiplicity vector is lexicographically maximal under row permutations preserving the ordered private counts. At prefix length i compare assigned multiplicities to their permuted entries only until the first not-yet-assigned partner or first strict difference. If the first decidable difference makes the current prefix smaller, no completion is canonical and that branch is discarded. Every full canonical vector survives this check. The previous complete canonical and connectivity tests remain in force.

The support census has exact integer costs and row incidence capacities; it retains only unresolved canonical connected profiles. The signed-prefix classifier from size 21 then handles every residual by exact pivot-projection enumeration and support/refinement bounds (it still uses its previous, weaker E4, so the stronger support pruning does not weaken any signed certificate).

Actual 32-part results:

|Stage|Count|
|--|--:|
|Distinct ordered private tuples|493|
|Residual private tuples|141|
|Support recursion nodes|1568962149|
|Support curvature prefix prunes|50569684|
|Canonical prefix prunes|19354776|
|Complete profiles tested|53560361|
|Canonical residual profiles|33590581|
|Signed stage profiles processed|33589619|
|Signed prefix checks|273346677|
|Certified signed prefixes|273346656|
|Remaining explicit leaves|3039901|
|Rejected leaves|2976780|
|Certified leaves|63121|
|Failed signed leaves|0|

The 962 profiles not processed by the signed classifier have a row subset with active size no greater than its rank, impossible for an independent ternary basis orthogonal to strictly positive weights. The maximum accepted signed certificate was 19948964, at scale 10^6; support-pruned branches are certified at 20M. All 32 signed runs completed and zero leaves failed. Thus -tG''<=n for all possible realizable models, and strict concavity follows by analyticity and nonaffinity as before.

## 3. Replay

From the problem directory with assertions enabled:

    g++ -O3 -std=c++17 sims/exact_pair_cost_agent50.cpp -o /tmp/cost20
    /tmp/cost20 4 25 > /tmp/curvature_cost.txt
    g++ -O3 -std=c++17 sims/large_pair_cost_agent50.cpp -o /tmp/cost-large
    /tmp/cost-large 26 64 5 > /tmp/cost-large.txt
    cat /tmp/curvature_cost.txt /tmp/cost-large.txt > /tmp/cost_4_64.txt
    python3 sims/rank5_proper_span_19_20_agent50.py /tmp/cost_4_64.txt
    g++ -O3 -std=c++17 sims/rank5_20_canonical_census_agent50.cpp -o /tmp/census20
    g++ -O3 -std=c++17 sims/rank5_sign_prefix_agent50.cpp -o /tmp/sign20
    for i in $(seq 0 31); do
      /tmp/census20 20 /tmp/res20.$i $i 32
      /tmp/sign20 20 /tmp/res20.$i
      rm /tmp/res20.$i
    done

The complete local run stored all partitions temporarily (about 2.4 GB); removing each after classification saves disk. The earlier rank-four concavity/curvature results and pair inequalities are explicit proof dependencies. This advances the original conjecture but does not solve it; no verified original-solution count increment.
