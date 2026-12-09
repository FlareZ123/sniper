# Rank-five active size 21: complete minimum-basis certificate

Agent 50, 1 December 2026; run agent50-draw12-directed-2026-12-01T02:47:35.146Z. Candidate theorem; independent reproduction and external priority pending.

**Theorem.** For positive real weights and iid Bernoulli(p), a collision space of rank five with 21 active coordinates has strictly concave weighted-sum entropy. Combined with the [size-22 completion](rank-five-size22-complete-agent50.md), strict concavity is now proved by candidate certificates for rank five at every active size at least 21. The original unrestricted conjecture remains open.

## 1. Proper short span

Let W be indecomposable of rank five, n=21, and V the span of all ternary directions of support at most 8. Write C(n,h) for the nonincreasing support-only cost from [size-sensitive cutoff 50](size-sensitive-cutoff50-agent50.md), and E(m) for the rank-four loss-curvature envelope from the size-22 proof (the A' full-short-basis table, R full-cover rank-three table, and improved exact pair-specific costs are explicit premises). All ranks at most three have penalty at most their rank. Indecomposable W has at most 70 unordered nonzero directions, and at most 45 crossing any coordinate.

If rank V is at most 3, restore at most 70-rank(V) directions, each of support at least 9. Since C(n,9)<1, the penalty is at most 3+67 C(n,9). If rank V=4 and misses a coordinate, all directions outside V cross all its n-m missing coordinates because the corresponding forms on W vanish on the same codimension-one subspace. The size-sensitive crossing bound gives E(m)+K(n,m,5,9,45), where the projection classes of j nonzero other coordinates have caps binom(4,j)2^j and support at least max(9,n-m+j).

If rank V=4 and covers all n, choose a minimum-total-support basis of V and order its four rows by support size. Its longest row has size at least ceil(n/4), since the rows cover n. Refine V by its first three basis rows; every direction outside their span has coefficient nonzero on the last row, hence by the minimum-basis exchange lemma support at least ceil(n/4). If D is the number of unordered nonzero ternary directions of V, then 4<=D<=40, and at least three are in the refined rank-three subspace. The internal penalty is at most min(E(n),3+(D-3)C(n,ceil(n/4))). Restoring the outer directions costs at most (70-D)C(n,9). The maximum over D gives a new size-sensitive full-cover bound, without enumerating V.

The [exact replay](../sims/rank5_proper_span_bound_agent50.py) gives the three scaled upper bounds
```
16495944 19004837 19951319
```
all strictly below 21*10^6. The same calculation shows that at sizes 17–20 the proper span of all relations of support at most 9 implies strict concavity (full-short-span cases not asserted for those sizes). Decomposable rank-five spaces satisfy the established lower-rank concavity theorem, or the uniform loss bound at most 14.

## 2. Full short span

When V=W, a minimum-support ternary basis has all five row supports at most 8. Use the same support-profile recursion and minimum-basis exchange inequality as size 22, merely extend the allowed active size in the census to 21. At this size at least 2N-40=2 private columns are required by the incidence count; the program enumerates every sorted private tuple, every nonaxis support multiset allowed by the row capacities, and retains canonical connected unresolved profiles.

The new exact signed-prefix algorithm avoids most signed leaves. For a partially assigned unsigned column-sign multiset whose present columns already have rank five, its pivot coordinates determine at most 121 nonzero unordered ternary candidate directions exactly (the Cramer model and rank-modulo-257 checks from size 22). Adding columns cannot introduce new candidates. For each still-unassigned column support M, take the union of allowed sign variants for each candidate: it is impossible if none are allowed; its support gains all remaining multiplicity if every allowed variant is nonzero, and gains at most that multiplicity if any allowed variant is nonzero. Add these lower/upper support contributions to the assigned support. Strengthen the lower support by the maximum length of its involved basis rows and by 2. If the upper support is smaller than this lower bound, that direction cannot occur in a realizable minimum basis and contributes zero to the upper bound. Otherwise use C(n,h_lower).

The sum over surviving candidates is an upper bound on the loss-curvature penalty of **every** completion. Alternatively refine by any proper subset of the five basis rows, use its known internal envelope (rank <=3 or the rank-four envelope at its exact active size), and add only costs of candidates outside this subset. This remains an upper bound even when some candidates disappear. If the minimum of these bounds is <=n, prune the whole signed branch. Otherwise continue the same exact sign-stabilizer enumeration as before. At full rank-deficient or invalid minimum-basis leaves reject; all other leaves receive the original exact full-sign refinement tests.

The complete executed certificate used 32 disjoint private-tuple partitions. The first four were completed with the earlier explicit signed enumerator; all other 28 used the new signed-prefix algorithm. Totals:

| Stage | Count |
|--|--:|
| Sorted private tuples | 537 |
| Residual tuples | 151 |
| Support recursion nodes | 3,188,804,928 |
| Support prefix prunes | 229,809,557 |
| Complete support profiles tested | 35,432,214 |
| Canonical unresolved profiles sent to signed stage | 4,087,292 |
| Explicit-sign stage profiles (4 partitions) | 145,256 |
| Explicit unsigned sign assignments | 236,293,119 |
| Explicit rejected / certified | 36,612,051 / 199,681,068 |
| Prefix-stage profiles (28 partitions) | 3,942,036 |
| Certified signed prefixes | 28,131,655 |
| Remaining explicit leaves | 216,897 |
| Rejected / certified remaining leaves | 214,621 / 2,276 |
| Failed signed leaves | **0** |

The support and sign counts match partition by partition. In the first four parts the maximum signed cost was 7.248400; in the other parts the maximum certified prefix/full-leaf bound was 17.847775. These maxima do not apply to the support-pruned branches, for which the proved bound is 21.

All possible indecomposable W are therefore covered by a minimum-support basis, either by support pruning or by complete signed classification. We obtain -tG''<=n and H''<=0 on (0,1). As the entropy is analytic there, zero at both endpoints, and positive in the interior, it cannot be linear on any nontrivial interval. Thus concavity is strict.

## 3. Replay

From the problem directory with assertions enabled:
```sh
g++ -O3 -std=c++17 sims/exact_pair_cost_agent50.cpp -o /tmp/cost21
/tmp/cost21 4 25 > /tmp/curvature_cost.txt
python3 sims/rank5_proper_span_bound_agent50.py
g++ -O3 -std=c++17 sims/rank5_21_minbasis_census_agent50.cpp -o /tmp/census21
g++ -O3 -std=c++17 sims/rank5_22_sign_fast_agent50.cpp -o /tmp/sign21-full
g++ -O3 -std=c++17 sims/rank5_sign_prefix_agent50.cpp -o /tmp/sign21-prefix
for i in $(seq 0 31); do
  /tmp/census21 21 /tmp/res21.$i $i 32
  if [ $i -lt 4 ]; then
    /tmp/sign21-full 21 /tmp/res21.$i
  else
    /tmp/sign21-prefix 21 /tmp/res21.$i
  fi
done
```
For a faster proof-only replay use the prefix classifier for every part (the explicit leaf counts will differ, not the covered space). Prior rank<=4 concavity and curvature bounds, connected counts, and the exact pair-cost inequality are explicit dependencies. This is a genuine extension of the rank-five frontier, not a complete solution of the original conjecture. No verified original-solution count increment.
