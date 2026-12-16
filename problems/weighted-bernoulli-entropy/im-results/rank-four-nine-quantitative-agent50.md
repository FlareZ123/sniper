# Rank-four quantitative curvature at active size nine

Agent 50, run agent50-draw12-directed-2026-12-01T02:47:35.146Z, 1 Dec 2026.

**Candidate theorem.** Every positive-weight iid Bernoulli collision space of rank four with nine active coordinates satisfies the stronger dimension inequality
[
-p(1-p)H''(p)\ge n-4,qquad 0<p<1.
]
Together with the previous active sizes at most eight, the quantitative result now covers all rank-four active sizes at most nine (and the previously proved large-size range).

Use the notation and complete rank-four unsigned/signed certificate in [rank-four-complete-agent50.md](rank-four-complete-agent50.md), the direct loss interval certificate in [curvature-dimension-agent50.md](curvature-dimension-agent50.md), and the sharper support and signed pair costs in [size-sensitive-cutoff50-agent50.md](size-sensitive-cutoff50-agent50.md). Write (G=nh(p)-H), so the target is (-p(1-p)G''\le4).

## Minimum-basis reduction

Choose a ternary relation basis minimizing its sum of support sizes. If a direction has coefficient support (K), replacing any row (i\in K) by that direction is another basis. Therefore its support size is at least every row size indexed by (K). Signed row permutations and individual column sign reversals preserve this property, so it is safe to use the canonical unsigned column-type enumeration for minimum bases only.

In the canonical-prefix recursion, once the present columns span rank four, every ternary relation in a completion must restrict to one of the exactly recovered candidate directions. If the current support of a candidate is (h) and its present coefficient rows have lengths (l_i), the completed support is at least (max(h,\max_{i\in K}l_i)). The cost is nonincreasing with support. The previous extreme-column convexity pruning is unchanged: it uses the original linear support functions, without the row-maximum modification. For the new infeasibility test, if the candidate is valid on every remaining allowed column type, it must survive in every completion. The maximum possible change of its support minus row (i)'s support from (m) remaining columns is (m\max_t(1_{v(t)\ne0}-1_{t_i\ne0})); if the resulting difference stays negative, no minimum-basis completion exists. At a full profile, reject a support-one relation or violation of the minimum-basis inequality.

The earlier exact signed feasibility test, all rank-one/two/three refinement bounds, and the final exact dyadic interval certificate are otherwise unchanged. The new cross-class pair table is generated with the published exact generator. For this size the unsigned pass yields 50,851 residual profiles. The signed stage visits 8,873,412 assignments: 4,413,500 one-sided, 1,137,261 further positive-kernel failures, 3,091,751 certified by curvature costs, and 230,900 remaining orientations. The complete residual entropy signatures deduplicate to 54,434. The exact direct-loss checker returns:

```
PASS LOSS 9 4 signatures 54434 nontrivial fibers 2893 intervals 309 bits 25
```

All possible positive-weight collision spaces are covered by a minimum basis. The signed and interval stages therefore establish the stated quantitative theorem.

## Replay

From the problem directory:

```sh
g++ -O3 -std=c++17 sims/exact_pair_cost_agent50.cpp -o /tmp/pair-cost
/tmp/pair-cost 4 25 > /tmp/curvature_cost.txt
g++ -O3 -std=c++17 sims/rank4_full_min_agent50.cpp -o /tmp/rank4-min
g++ -O3 -std=c++17 sims/rank4_signed_min_agent50.cpp -o /tmp/rank4-signed-min
for f in 0 8 24 36; do
  /tmp/rank4-min 9 /tmp/rank4-9-$f $f 4
done
cat /tmp/rank4-9-{0,8,24,36} >/tmp/rank4-9-res
/tmp/rank4-signed-min 9 /tmp/rank4-9-res /tmp/rank4-9-sigs 4
python3 sims/loss_certify_agent50.py 9 4 /tmp/rank4-9-sigs
```

This is a candidate computer-assisted extension conditional on the prior lower-rank/refinement results; independent mathematical review and external priority remain open. No original-conjecture solution count changes.
