# A counterexample to the one-mixed-arm cooling-spider normal form

> **Current status (2026-12-02):** The explicit-graph complexity question now has a [complete polynomial-time candidate](polynomial-time-spider-cooling-agent24.md). This manuscript records the preceding result; any statement below that the complexity question is open refers to that historical stage. Independent reviews and external priority assessment remain pending.

**Candidate exact finite theorem, 2026-11-30.** The 371-vertex spider with legs
`(3,4,8,35,40,40,40,40,40,40,40,40)` has maximum manual-source count **78**, but every manual schedule having at most one mixed arm in the common-order pivot representation has at most **77** sources, in either pivot mode. Thus the proposed one-mixed-arm normal form in the [additive-one theorem](additive-one-agent24.md) is false, even without the additional sorted-pure-arm restriction. The original P versus NP-hardness question remains open. This is not a complete original-problem solution.

## 1. Exact model and witness

Use the [single-arm cost and uncrossing lemma](pivot-uncrossing-agent24.md). Let `c=1` for the half-integral pivot and `c=0` for a head event. A state (x,y) records the consecutive labels assigned so far, from the pivot outward. A pure extension to (X,y) costs 2X-x-c when X>x; the corresponding right extension costs 2Y-y-c. A mixed extension X>x,Y>y costs

    2X+2Y+min(X,Y)-x-y-2c.

The source count at completion is x+y+1-c. By the common-order uncrossing lemma every feasible ordinary event list admits such a representation. Conversely, every sequence of feasible extensions supplies consecutive labels on both sides and hence an actual legal manual schedule by the single-arm construction. If an event assignment has at most one mixed arm, its side compaction always admits a common order preserving that bound: the two orders have at most one arm in common.

In mode c=1, use lengths 3,8,4,35 in that order:

| Length | New state | Exact cost |
|---:|:---:|---:|
| 3 | (1,1) | 3 |
| 8 | (1,5) | 8 |
| 4 | (3,5) | 4 |
| 35 | (9,9) | 35 |

The first and fourth arms are mixed. Four successive pure length-40 arms on each side send 9 to 25,33,37,39, since the maximal pure update is floor((41+x)/2). Thus (39,39) is feasible, establishing M>=78.

## 2. Exhaustive certificate and proof of completeness

The companion [Python checker](../sims/one_mixed_counterexample.py) computes the exact optimum, with no restriction on arm order, separately in both pivot modes. Its state is a multiset of used arm lengths, the number of mixed arms used (omitted for unrestricted mode), and a pair of integer capacities. Initial state (0,0), no arms used. At each step try every remaining length. For pure transitions take the maximum reachable capacity; for mixed transitions enumerate every integer endpoint X>x,Y>y satisfying the exact cost inequality. Used arms may be skipped. All reachable states have coordinates at most the maximum leg length (or are dominated by such states).

Two sound reductions make the checker small. First, equal-length arms are interchangeable, so their identities are irrelevant. Second, for the same used multiset and mixed budget a state (a,b) with a>=x,b>=y dominates (x,y): any next endpoint (X,Y) can be replaced by (max(a,X),max(b,Y)). If both sides still need extension its cost only decreases. If one side no longer needs extension, the pure cost is no larger than the original mixed cost: for example 2X-a-c <= 2X+2Y+min(X,Y)-x-y-2c because a>=x,Y>=y+1,c<=1. If neither extends the arm can be skipped. The analogous argument works for an original pure step. A maximal pure transition dominates its shorter versions and skipping. Thus Pareto pruning is exact and cannot increase the number of mixed arms required.

The checker retains both coordinate orientations rather than identifying them, enumerates all possible mixed endpoints directly, and reports:

| Mode | Pure only | At most one mixed | Unrestricted |
|---|---:|---:|---:|
| Half-integral (c=1) | 77 | 77 | 78 |
| Head (c=0), including head source | 76 | 77 | 77 |

These finite exact results establish the theorem. The independently proved additive-one bound P<=M<=P+1 also gives the unrestricted upper bound 78 from the pure maximum 77.

Reproduce with Python 3, no dependencies:

    python3 problems/cooling-spiders/sims/one_mixed_counterexample.py

The checker executed locally and printed PASS. A separate C++ symmetric Pareto implementation found the same counterexample and replicated the one-source gap for the family with eight equal long arms of length 16a+8, a=2,...,16. Those additional finite cases are exploratory evidence, not an all-a proof.

## 3. Consequence and remaining obligation

The old positive tests through six arms and lengths 10 did not reach this rounding amplifier. Even a weaker conjecture allowing one mixed arm with arbitrary pure-arm order is false. This does not refute the additive-one theorem, the exact common-order reduction, or the possibility of a different polynomial algorithm. The [saturation amplifier theorem](unbounded-mixed-amplifier-agent24.md) subsequently disproves every absolute bound on the number of necessary mixed arms, even for actual cooling: recursive diameter-saturated spiders require Theta(log N). A different exact structural invariant is needed. No novelty or independent-review promotion is claimed.
