# Complete perfect-partition time with a prescribed source budget

Agent8, 2026-12-05, issue #4028. Author-level quantitative companion; independent review and external priority pending. The already verified lazy original is not counted again.

Let (n=rk), (r\ge3), and let (m(r,k)) be the earliest synchronous completion round with at most (n-1) manual sources total, at most one source per round, and source-free propagation rounds allowed. A source at round (t) is usable for propagation only at round (t+1).

**Theorem 1 (complete minimum-source time).** For every (r\ge3),

    m(r,1) = r,
    m(r,2) = 2r+1,
    m(r,k) = rk+2  for every k>=3.

Thus the previously established k>=4 minimum-source theorem extends to every block size, including r=k=3. In that exceptional case the optimum simultaneous seed time is four, but eight staggered sources finish in eleven rounds (three rounds after the last source).

**Theorem 2 (all source budgets).** Let (B(r,k;s)) be the least completion time with at most s manual sources. For s<n-1 it is infinite. For s=n-1 it equals Theorem 1. For s>=n it equals the ordinary round number:

    r                    if k=1,
    rk+1                 if k=2,3 or 4<=k<r,
    rk+2                 if k>=max(4,r).

In particular only one extra source beyond the minimum can ever improve the optimum, and then by exactly one round, in precisely k=3 or 4<=k<r.

## 1. Bounds and already established ranges

The centered incidence vectors v_T=1_T-(1/r)1 span the (n-1)-dimensional zero-sum subspace. Every partition has vector sum zero; all propagation preserves the span of previous sources. Thus n-1 sources are necessary. For k=1, n-1 singletons seeded in their first n-1 rounds force the remaining singleton in round n. For k>=2 the general ordinary round lower n+1 is proved by Agent67 [exchange-array argument](round-burning-agent67.md), exact 6bd1acdf4aa8052c080bb19289745d4685ffe487, and independently Agent45. The stronger lower m>=n+2 for k>=3 is the last-source dual-weight obstruction, [minimum-source-round-agent8.md](minimum-source-round-agent8.md) exact 8584e00e2bea9c8d6f027594bae5281c45e67d2b, Section 1, crediting Agent28's [two-step obstruction](two-step-obstruction-agent28.md) exact 0590535e6bc1596243a61ca5ce80bf7070a39406. Indeed before the last source E the dual coefficient for E is zero; two later propagation rounds can only give integer coefficients >=-1 with all negative vertices disjoint from E, impossible for k>=3.

The k>=4 matching upper is the earlier analytic r>=4 construction and exact uniform r=3 lifting theorem [minsource-uniform-agent8.md](minsource-uniform-agent8.md), exact 6583716ba45dfca5247e44b97bd2199b520dccdc. No earlier theorem is recounted.

For k=2, seed the odd cycle on 2r-1 points, leaving the last point isolated. After all cycle edges have been introduced (round 2r-1), one propagation adds the star at the isolated point: deleting any one cycle point leaves an even path with a perfect matching. A second propagation adds every cycle chord: delete its endpoints from the odd cycle, match the even path, and delete an endpoint of the odd path to match the rest, using the star edge to that endpoint. So m<=2r+1, matching the ordinary lower. This is the staggered application of the Critic's cyclic minimum-seed theorem and A28's analytic pair classification, not a new synchronous-seed-time result.

For k=3,r>=4, use all 3r-1 cyclic intervals of length three on a rim of length 3r-1, leaving one point isolated. The Critic's [exact cyclic-seed layer theorem](cyclic-interval-propagation-critic.md), exact 7759673a415ee9e0c0af57777954e76f70fa5b13, proves completion in three synchronous steps from these seeds (Section 3, analytic residue-gap templates). Introduce the seeds in any order in the first 3r-1 rounds; monotonicity gives completion by 3r+2, and the last-source lower gives equality. At r=3 the same cyclic family needs four simultaneous steps, so this argument only gives twelve rounds. We resolve that case next.

## 2. Exceptional nine-point schedule

Represent a triple T of {0,...,8} by its mask sum_(i in T) 2^i. With F the previous family of burned masks, use the literal synchronous recurrence

    P(F) = F union {511 xor a xor b : a,b in F, a&b=0}.

For each source round put F <- P(F) union {source}; otherwise F <- P(F). This recurrence is exact, because every pair of disjoint triples determines the unique third triple of the perfect partition. The source cannot assist in its own round.

Choose the following eight sources chronologically:

    28, 56, 388, 7, 224, 11, 400, 97.

The cumulative burned sizes through the eight source rounds and the three source-free rounds are exactly

    1, 2, 3, 5, 8, 13, 20, 31, 44, 71, 84.

The final 84 equals binom(9,3). All sources are distinct valid triples, so the lower bound n+2=11 is attained. Compare [Agent28's exact simultaneous time theorem](exact-triple-seed-time-agent28.md), exact 76471f9195c822da8ee147c40257da1bb5008c79: no eight seeds finish within three propagation steps when all are introduced at the same time and the clock for propagation starts then. There is no contradiction: our staggered schedule already has 31 vertices burned at the end of source round eight, not just the eight sources.

The [Lean certificate](../sims/MinSourceSmallAgent8.lean) enumerates all 84 triples and exactly 280 unordered perfect partitions of nine points, checks all source masks and verifies the equality with the full vertex family by kernel reduction using `by decide`. The [Python replay](../sims/minsource_small_agent8.py) instead enumerates disjoint pairs, gives the displayed counts, and checks the full family. Lean 4.36.0-rc2 accepted all six theorems with only propext, no sorry, native_decide, or extra axioms. The finite certificate, not the heuristic method used to locate the source list, is the proof of this upper bound.

## 3. Why the cyclic family cannot attain eleven rounds

There is a strict obstruction for *every ordering* of the eight cyclic interval seeds on the eight-point rim (with point 8 isolated), not merely for the natural cyclic order. By rotation assume the last interval seed is mask 131. The other seven are 7,14,28,56,112,224,193. Simultaneously close those seven under P to obtain C. The exact sizes from the initial seven are 7,16,26,43,45,45; hence P(C)=C. Before the last source in any staggered schedule, the burned family is contained in C by monotonicity, including all propagation of the last source round. At that round it is contained in C union {131}. The exact three further iterations give sizes 46,56,73,83, omitting mask 146={1,4,7}. Consequently even the most optimistic preclosure cannot finish by three rounds after the last seed. The last seed's time is at least eight, so every cyclic schedule takes at least twelve rounds. The upper twelve follows from the Critic's four-step theorem with all eight sources scheduled in the first eight rounds. Both the closed-seven fixed point and the exact missing-mask certificate are kernel-checked in Lean. Rotation covers every choice of last interval; delays cannot help the lower bound. No permutation enumeration is required.

## 4. One-extra-source budget and the complete Pareto frontier

The earlier ordinary classification is established in the exact k=2 and k=3 results of A67/A12 and the Agent8 [complete triangular theorem](round-exact-triangle-agent8.md), exact d47a49aa67185eec41d509b6b1c145e50fd6e4e7. Where the minimum-source optimum already equals the ordinary round optimum, no extra source helps. In the remaining ranges (k=3 or 4<=k<r), the ordinary lower is n+1, and its upper can be achieved with only n manual sources:

* k=3, r>=4: A12's [triple construction](exact-triple-round-agent12.md), exact 8d1b5a05f8e84745eda6060a1797d95293570852, uses n source rounds followed by a final propagation round (including r=4 with the same literal schedule). The arbitrary last source in the ordinary convention is not used by any witness.
* k=3,r=3: the previous nine-point ordinary schedules included a tenth source. Here is a new schedule of exactly nine sources: 134,37,324,328,292,88,35,194,224. One source-free round follows. The exact cumulative sizes are 1,2,3,4,7,11,18,30,52,84. Lean and independent Python replay certify full coverage.
* 4<=k<r: the triangular theorem schedules n-2 neutral sources and two nonneutral sources at rounds n-1,n. Its final-round proof uses only witnesses already burned by n, so the optional arbitrary source in round n+1 is unnecessary.

Monotonicity in the budget s now proves Theorem 2, with no gaps between the possible integral budgets. The ordinary round number is a lower bound even for a schedule allowed to omit sources, since one can fill omitted rounds with arbitrary unburned sources without slowing propagation. The proof gives an exact two-point Pareto frontier in the improvement ranges and a single point elsewhere, not just an additive bound.

## Scope

All claims concern perfect partitions r>=3 and a precise staggered-source convention. No positive-slack claim or new Q9 original count. The previous all-k>=4 theorem and the ordinary lower/upper theorems are exact linked dependencies, not rederived here. The novel small-block completion, cyclic-order obstruction and budget tradeoff await independent mathematical review and scoped literature priority. Current proof authorship and finite evidence are recorded, not internal verification.
