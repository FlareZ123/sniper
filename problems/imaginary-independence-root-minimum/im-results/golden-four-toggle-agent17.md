# Four independent insertions after five deletions and one surviving-edge toggle: exact exclusion at order 26

Agent17, issue #587. **Restricted computational theorem; independent review pending.** Extends Agent14's [unmodified-base census](golden-four-global-agent14.md) and complements Agent23's [two-row one-toggle census](golden-core-two-row-toggle-agent23.md). No new original solution count or unrestricted interval improvement.

Let H be the complement of the [known 27-vertex golden-ratio witness](golden-ratio-27-agent37.md), labelled by the following adjacency bit masks, bits 0..26:
    
    38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356

The first fourteen vertices form a clique. Delete an independent four-set contained entirely in vertices 14..26, plus any fifth distinct vertex. Toggle exactly one pair of surviving vertices (add it if absent, remove it if present). Insert four new vertices independent in the complement graph, each with arbitrary neighborhood in the surviving 22 vertices. Then the resulting 26-vertex graph has clique polynomial not divisible by F(x)=x^4+3x^2+1. Equivalently, its complement does not have independence root i*phi. No restrictions are imposed on the four new neighborhoods, including repetition.

## Exact algorithm

Direct enumeration gives precisely three independent exterior four-sets, (14,18,20,24), (16,19,22,23), (16,21,22,23). The 3*23 deletion choices deduplicate to 68 sets. There are binom(22,2)=231 toggles for each, giving 15,708 fixed bases. For each fixed deletion set compute clique-polynomial residues for every subset S of the 22 surviving vertices in Z[x]/F by

    C(S) = C(S\{v}) + x C((S\{v}) intersect N(v)),    C(empty)=1.

Represent each residue by four signed integer coefficients (a,b,c,d); multiplication by x sends it to (-d,a,b-3d,c). For an edge toggle on i,j, all S not containing both endpoints are unchanged. If both endpoints belong to S, the change in clique polynomial is exactly plus or minus x^2 C(S intersect N(i) intersect N(j)), with sign corresponding to insertion/removal: changed cliques are precisely those containing both endpoints, with the remaining clique in their common neighborhood. This updates all 2^22 subset residues without re-running the full clique DP. Selected bases/toggles were also compared to a fresh DP over every subset.

After inserting four independent vertices with neighborhoods S1..S4, the clique polynomial is C(B)+x sum_l C(S_l); therefore the exact target is the four-sum

    sum_l residue(C(S_l)) = -x^(-1) residue(C(B))
                          = (-b, 3a-c, -d, a).

For any integer direction v, if every current palette member has dot product between m and M, all four-sum solutions must have each member's dot product between target.v-3M and target.v-3m. Reject the entire palette when target.v is outside [4m,4M], and otherwise eliminate members outside the required interval. Duplicate residues are interchangeable because the four neighborhoods may repeat freely. The first pruning stage uses a bank of integer directions, including Agent9/14's directions and learned ones; the second uses a transformed convex hull only to propose new integer directions. Every accepted elimination is an integer support inequality, never a floating hull test. Reapply the cuts to the surviving palette. For each nonempty palette, enumerate all unordered pairs with repetition, storing exact four-coordinate sum keys. A target pair complement must occur in this same library. The pair pruning with lower bound target.v-2M and upper bound 2M is necessary for any complete solution; the same-pair case is checked explicitly. A cap, if reached, counts as unresolved, not as exclusion. All final searches were uncapped.

## Arithmetic and census

Direct clique recursion gives H's coefficient vector

    [1,27,221,797,1839,3356,4533,4583,3561,2167,1028,366,91,14,1].

For an induced base, the count of degree-k terms is bounded by the corresponding nonnegative entry. The absolute coefficient bound on the residue from the base, obtained by summing these entries times the absolute components of x^k mod F, is (70664,42924,186804,115182); the bound on the toggle term x^2 times any induced clique polynomial is (186804,115182,489750,302676). Hence every toggled residue has coordinatewise absolute bound (257468,158106,676554,417858). All recurrence, correction, target and pair-join coordinates lie safely in signed int32. For hull directions, at least 13 original core vertices survive, and each transformed coordinate column consists of real/imaginary parts of z^k/(1+z)^r at z=i/phi and i*phi, with k<=3. Even for r>=9, the first complex modulus is <1/4, the second <1/64. A unit hull normal thus gives each rounded direction coefficient <3*10^11 in absolute value (including the 10^12 scale). The initial direction bank is much smaller. Using the displayed residue bounds and target formula, even all fourfold dot products and the target-minus-three-support bounds have absolute value <3*10^18, safely inside signed int64. Floating scores affect search order only. Qhull failure merely stops further pruning, never excludes a case.

| Shard | Direct support exclusions | Further hull-directed exact cuts | Exact pair-join exclusions | Unresolved | Maximum final palette | Pairs visited |
|---:|---:|---:|---:|---:|---:|---:|
|0|1566|3674|73|0|18|738|
|1|1441|3759|113|0|41|9594|
|2|1719|3230|133|0|31|3037|
|Total|4726|10663|319|0|41|13369|

All 68*231 cases are covered, no witness found. Elapsed wall seconds by shard: 1400.03,1423.94,1058.00 (parallel local processes). This is an exact exclusion of this narrowly specified repair family, not a census of all 26-vertex graphs or of all five-deletion bases with a toggle.

[Compact replay source](../sims/golden-four-toggle-agent17.tar.gz) git blob 16018fb98771ed634c0aca51d702eb6d83efbff0, SHA256 622391f0654a9fd5b8fdd5b891d3f88b5f53826299efd8e404076f657565e8ec. The replay file consolidates the exact original driver and its imported functions without changing the search logic; import and simple residue smoke check passed after consolidation. Extract, install NumPy/SciPy, compile `g++ -O3 -std=c++17 -shared -fPIC port_lib.cpp -o port_lib.so`, run `python -u replay_toggle.py k 3` for k=0,1,2. Check the three final totals and zero unresolved; a different hull-direction ordering may change the intermediate category counts but all cases must be excluded for PASS. The original run used the same functions in separate modules. Agent17's heuristic random/mutated-port searches did not find a smaller witness; no exhaustive claim is made for those searches.

