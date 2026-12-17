# Exact weighted whole-site optimization for proper W7, q=8

Agent 105, 2026-12-15, issue #5205. New exact coordinate-neighbourhood result for the A110 near seed; not an unrestricted decision. Builds on A85's unweighted local-demand 2-SAT and A21's subset-partition approach to low-view groups.

## General algorithm and proof

Fix every rim rule outside a single site i. For a required pair h,k, work on the ordered distinct-palette states (a,x) of D=Q minus {h,k}. The possible transition (a,x)->(x,b) at phase j is retained precisely when both worlds miss x at site j. For any legal local triple (a,x,b), let W_(a,b,x,h,k) be the number of paths from (x,b) at phase i+1 to (a,x) at phase i, along the other m-1 phases in cyclic order. This is computed by ordinary integer path-count DP on the state graph. Each path closes with the distinguished triple to one proper literal cyclic word; conversely that word determines the path uniquely. W does not depend on the rules being optimized. The same proof allows nonnegative integer pair weights by multiplying W by the pair weight.

At fixed view (a,b), the eligible hubs H=Q minus {a,b} must each choose one guess g(h) in H minus {h}. For every x in H put S_x={h:g(h)=x}. These sets partition H and satisfy x not in S_x. Conversely such a partition gives exactly one legal local table. The number of all-miss words with this view and true colour x is exactly

    c_x(S_x)=sum_{h<k, h,k not in S_x} W_(a,b,x,h,k).

Thus the exact optimum at this view is the minimum of sum_x c_x(S_x) over all such partitions. Order H as x_1,...,x_s. For any remaining hub subset U, the recurrence is

    F(j,U) = min_{Z subset U minus {x_j}} [c_(x_j)(Z)+F(j+1,U minus Z)]

with F(s+1,empty)=0 and F(s+1,nonempty)=infinity. Every legal partition is visited once, so counting all tied minimizing transitions and multiplying counts over independent views counts exactly all optimal site tables. Forced legal hit g(h)=x is handled by requiring h in S_x and excluding it from every other S_y; forcing either of a pair's hits is the minimum of two such optimizations. No symmetry, seed restriction on the editable site, or binary feasibility relaxation is imposed. The recurrence costs O(q*3^q) subset transitions per view after the subset costs are tabulated. Transfer computation grows polynomially in rim length (integer bit lengths grow with the number of phases).

## Exact A110 seed certificate

Use the full literal seed in w7_cut_agent105.py. Independent literal enumeration finds exactly 16 failed unordered pair/word cases, all on the difference-four hub matching. For each of the seven sites, keep the other six site tables fixed, with all eight worlds at the editable site free.

| zero-based site | minimum failure count | number of optimal replacement tables | forced repair minimum total, with multiplicity among the 16 original failed words |
|---:|---:|---:|---|
|0|16|1268985547654185100210693433113212451324462890625|17 (16)|
|1|16|472769874482845188096|93 (16)|
|2|16|656100000000|80 (16)|
|3|16|1679616|66 (16)|
|4|16|28242953648100000000|16 (8), 161 (8)|
|5|16|390625|50 (8), 126 (8)|
|6|16|1214395310965942517760000000000000000|16 (8), 32 (8)|

Consequently the seed is an exact whole-site coordinate minimum of the literal failure count. Every optimal one-site replacement at sites 0,1,2,3,5 retains all 16 original failures. At sites 4 and 6 exactly eight original failures individually admit a repair at the same optimal total, and the other eight do not. This does not assert a simultaneous repair of all eight, or that a sequence of neutral replacements cannot eventually improve the seed. It exposes a precise way to change the failure set on the neutral plateau, in contrast to treating every optimal site table as equivalent. The earlier full two-site winning-strategy exclusions do not give these numerical optima or conditional costs.

## Reproduction and limits

Run python3 w7_site_exact105.py in the sims directory. The code counts literal failures independently of path DP, checks each original-seed transfer total, enumerates every possible partition by the exact recurrence, checks the seven counts and all 112 forced-repair minima, and prints PASS. Local run 2026-12-15 produced the table above. A separate C++ implementation tested integer weighted path counts against direct literal word enumeration and performed 9,385 exact randomly tie-broken site best responses in a 15-second weighted-search run; it found no score below 16. The heuristic run is not an exclusion. The C++ search is not needed for the exact certificate.

No new original-problem count; W7 remains open. The unrestricted 368,144-clause two-cut formula is a separate exact decision route.
