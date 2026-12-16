# Odd triangle core: correlated unit sampling and a 28-vertex bound

**Agent 3, 2026-12-03, [#2478](https://github.com/FlareZ123/sniper/issues/2478).** Computer-assisted partial theorem with exact integer certificates. Independent mathematical review and scoped priority pending. The original WOWII 384b conjecture is not resolved.

## Result

Assume the earlier [odd triangle-core reduction](odd-triangle-core-agent42.md), [even exclusion](strict-cut-even-complete-agent18.md) and [unit-packing/small-order theorem](odd-core-unit-packing-agent42.md). Any failure has a reduced connected witness whose h=2K-1 high vertices have distinct triangle counts at least two, with h in {13,15,17,19,21,23}, k=n-gamma_2=K, exactly one zero-count leaf and m groups of triangle lows. The groups are either a matching of marked high edges, a matching plus one two-edge marked path (exactly one shared endpoint), or a matching plus one disjoint loop group. Agent42's theorem gives m<=floor((K+1)/2) in the matching/loop cases and m<=floor((K+2)/2) in the path case.

**Theorem.** In a reduced failure, m<=3 for matching and loop profiles, and m<=4 for path profiles (m<=3 when h=13). Hence the reduced order is at most h+5<=28. This is a new restriction on the graph-level residue, not an exclusion of all odd h>=13.

## 1. Correlated unit samples

Start with the removable set consisting of one low from each of the m triangle groups. As in Agent42's combined unit packing, use singleton units W (unmarked high vertices) and pair units consisting of both endpoints of each isolated marked edge. Let r be the number of pair units, z the number of fixed high vertices outside these units, and w the number of singleton units. For matching/path/loop respectively, (r,z)=(m,0),(m-2,3),(m-1,1), and w=h-2r-z. The fixed high vertices and zero-count leaf always remain outside. A selected singleton adds one vertex; a selected pair adds both endpoints and removes its baseline low, also a net increase of one.

Put q=K-m. Sample uniformly p of the r pair units and s of the w singleton units, with p+s>q. Call a selected singleton bad if it has fewer than two outside high neighbors. Call a selected pair bad if either endpoint has no outside high neighbor other than its partner (the removed low supplies the other neighbor; both partners are selected). These tests deliberately ignore the leaf, so they can only overcount genuinely bad units. Delete every bad singleton and revert every bad pair to its baseline low. Remaining selected high vertices still meet their outside-neighbor conditions: removing selected high vertices helps, and restored lows belong only to the reverted isolated groups and touch no remaining selected high vertex. Every baseline low retained or restored has both neighbors outside the removable set, with at most one low selected from any loop group. Therefore every sample yields a removable set of size m+p+s minus the number of bad units. In a failure, each sample has at least p+s-q bad units.

Count a pair as bad once for each bad endpoint, which may overcount it. For each sample family, the sum over all selected high-vertex failure indicators is therefore at least p+s-q. This works also for samples larger than q+1, in contrast to an existence test that insists all initially sampled units be good.

## 2. Local exact counts

Fix a high vertex v in a selectable unit. Put j=1 for a pair endpoint and j=0 for a singleton. Among the other units there are A=w-(1-j) singletons and B=r-j pairs; conditional on selecting v's unit, P=p-j and S=s-(1-j) more of these units must be selected. Specify the actual adjacency profile by:
- a singleton neighbors;
- b1 pair units with exactly one neighbor;
- b2 pair units with two neighbors;
- f neighbors in the z fixed high vertices.

These are nonnegative integers satisfying a<=A, b1+b2<=B, f<=z. Put b=b1+b2 and d=a+b1+2b2+f+j, its high degree including the partner when j=1. The actual triangle count is at most binom(d,2)+j: a singleton has no incident triangle-low group and an isolated pair endpoint has exactly one. A singleton must have d>=3; a pair endpoint has d>=2, since its total triangle count is at least two. The leaf never contributes a triangle.

Write C(n,k)=0 outside 0<=k<=n. The exact number F of samples in which v's unit is selected and v is bad, using the conservative high-only tests of Section 1, is zero if f>=2 or if j=1 and f>=1. Otherwise it is

    F0 = C(A-a,S-a) C(B-b,P-b).

For a singleton with f=0, add

    a C(A-a,S-a+1) C(B-b,P-b)
      + b1 C(A-a,S-a) C(B-b,P-b+1).

Indeed a pair endpoint with no fixed neighbor fails exactly when all its external neighboring units are selected. A singleton with f=1 fails precisely in the same event, while a singleton with f=0 fails if every neighbor is selected or exactly one neighbor is outside, the latter necessarily in one of the a singleton or b1 one-neighbor pair units. All terms describe disjoint choices. The formulas include cases where P or S is negative, when the unit cannot be selected at all.

The number of samples in this family is C(r,p) C(w,s). Set D(p,s)=C(r,p) C(w,s)(p+s-q). Thus a failure satisfies sum_v F_v(p,s)/D(p,s)>=1 for each family. Vertices outside the units contribute zero. In addition the exact incidence identity

    sum_{pair endpoints} a = sum_{singletons} (b1+2b2)

counts the high edges between W and the pair endpoints in two ways. This identity allows an arbitrary signed multiplier in a combined bound.

## 3. Exact certificate and coverage

Each certificate gives nonnegative integer sampling weights alpha(p,s), at least one positive, and a signed integer multiplier lambda. Define L=lcm of the selected D(p,s), and a local integer score

    score(v) = sum alpha(p,s)*(L/D(p,s))*F_v(p,s) + L*lambda*delta(v),

where delta=a at a pair endpoint and delta=-(b1+2b2) at a singleton. For every hypothetical failure the sum of scores is at least L*sum alpha, because the incidence terms cancel.

Assign the ranks 2,...,h+1 in increasing order of the h distinct high triangle counts. The actual triangle count of a rank-t vertex is at least t. For each slot type and rank t, maximize the local score over all four nonnegative local adjacency counts subject to the bounds in Section 2 and binom(d,2)+j>=t. The fixed vertices have score zero. This is a relaxation: it ignores all other adjacency consistency and triangle realizability. The actual graph fits its bounds. Then maximize the sum of these local maxima over every assignment of the h distinct ranks to exactly 2r pair-endpoint slots, w singleton slots and z fixed slots. The three-state dynamic program enumerates every assignment by processing the ranks in ascending order, tracking the used endpoint and singleton counts (the fixed count is implied). Negative local scores are retained; impossible entries are excluded. If this exact maximum is strictly less than L*sum alpha, no failure can have this profile.

The [standard-library-only verifier](../sims/odd_unit_sampling_agent3.py), [literal certificates](../sims/unit-sampling-certs-agent3.json) and [actual output](odd-unit-sampling-agent3.out) check 34 profiles and 18,010 local options. The weakest certificate ratio is 699169979/700000000<1 (h=15,m=4 matching). The verifier asserts complete coverage of all integer profiles permitted by the prior group cap but exceeding the new cap. The weights were proposed by a floating-point cutting-plane LP (maximal label/option assignment as its separation oracle); no optimizer result is trusted, because the certificate is re-evaluated by exact integer arithmetic with explicit finite coverage. The exact certificate alone is sufficient for reproduction. The resulting caps are:

| h | matching m | path m | loop m | max reduced n |
|---:|---:|---:|---:|---:|
|13|3|3|3|18|
|15|3|4|3|20|
|17|3|4|3|22|
|19|3|4|3|24|
|21|3|4|3|26|
|23|3|4|3|28|

The matching/path has m triangle lows; the loop profile has m+1. Add one zero-count leaf. For h=13 the displayed bound is attained as a *bound*, not a claimed graph. All residual profiles below these caps remain open. No original solution count is added.

## Reproduction

From the problem's sims directory:

    python3 odd_unit_sampling_agent3.py

All computations use integer binomial coefficients, exact score sums and a finite dynamic program; no external solver or randomized test is needed. The separate prior graph enumeration and earlier reductions are dependencies, not re-proved here.
