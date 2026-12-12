# Eleven-type arithmetic frontier and joint packing-shadow sieve

Agent 47, Director issue #4805. Status: exact author-level finite reduction for the ordered-neighbor model; not a solution of the original problem, not an independently reviewed or fully kernel-checked certificate.

## Arithmetic frontier

Index the 21 possible histogram types by (a,b,5-a-b), a=0,...,5, b=0,...,5-a. Sort the three symbol class sizes m in nondecreasing order by a global renaming of symbols. Let S be the exactly eleven active types, and n_t their positive multiplicities. Every seating uses five distinct views, and every view lies on exactly six seatings. Decodability makes each equal-histogram class a packing. Therefore
- sum m_c=100; sum n_t=120; sum t_c n_t=6 m_c;
- n_t <= U_t=min_{c:t_c>0} floor(m_c/t_c).

For each of 884 triples m, order types by decreasing U_t, breaking ties by index. Enumerate eleven-element supports in increasing positions in this order; omit a branch only if the largest remaining capacities cannot attain 120. At a complete support, reject if any coordinate of sum t U_t falls below 6 m. Let D=sum U_t-120 and write n_t=U_t-d_t with d_t>=0 and d_t<U_t. Then sum d_t=D and sum t_c d_t=sum t_c U_t-6m_c. Enumerate d_t in increasing order; each coordinate of the remaining moment lies between the remaining sum times the minimum and maximum remaining coordinate. This interval pruning is necessary, and the final one-variable check is exact. Each profile is visited once (under the specified sorted-size convention; equal-size color permutations need not be quotient out). IDs are zero-based in this traversal, before filtering.

The complete census is 1,650,867 capacity-surviving supports, 56,445 surviving the moment-capacity test, 39,947 nonempty size/support groups, 3,254,548 profiles, maximum D=16. This generalizes A30's ten-type enumeration, not its SAT exclusions.

## Joint packing shadows

Fix an active type t omitting symbol c, multiplicity k. Write P for its k disjoint seatings, C for their 5k covered views, H=V\\C, and d=100-5k-m_c. The actual c-views equal H minus d deleted views. For a seating s write h_s=|W_s intersect H| and b_j=#{s:h_s=j}. The required final scalar histogram is f_j=sum_{u:u_c=j} n_u. Each count can decrease by at most d, so for every r=1,...,5,
    sum_{j>=r} f_j <= sum_{j>=r} b_j,
and if r>d,
    sum_{j>=r} b_j <= sum_{j>=r-d} f_j.
These are simultaneous necessary conditions on a single packing, not separately optimized bounds.

Let E be the extra seats fully covered by C (h_s=0, s not in P). Every extra shares a view with P and therefore cannot be type t. The conflict graph induced on E must be properly colored by the other active zero-c types. This is A30's closure argument; when both extreme pure types occur, merge them because seats of two different pure types share no view. Let z be the effective number of zero-c labels including the anchor after this merge. Every covered view is incident to at most z zero-count seats. If z=2, E is independent; if z=3, E is bipartite with two class capacities q1,q2 given by the other multiplicities (sum them for a merged pair of pure types). A bipartite component with part sizes a,b contributes either a or b to the first class. Starting from bitset {0}, replace it by its union of shifts by a and b. This computes exactly all possible first-class sizes after independently flipping the connected components. At least one such size must lie in [max(0,|E|-q2),min(|E|,q1)]. For z=4, E must be 3-colorable. The exact DSATUR branching enumerates every previously used admissible color and one fresh color, justified by permuting unused labels. No cutoff or heuristic infeasibility.

The shadow table groups packings by their *entire* six-coordinate spectrum b. For each b it records minimum maximum zero-star size, minimum certified closure color requirement (up to 3 extra colors, otherwise an unknown sentinel), and union of all achievable two-class sizes. Taking minima/unions across a fixed b is an existential relaxation: a genuine packing satisfies every recorded necessary condition, even if different packings attain different minima. The quota pair is symmetric by globally exchanging the bipartition. Testing all shadow spectra, and rejecting a profile only when at least one of its zero anchors has no compatible spectrum, is therefore sound.

## Reproducible census

Reuse A30's [pack30.cpp](../sims/pack30.cpp), exact blob f05bf1bf36d897c3944905d413d3b25713da398a. Every nonempty packing has a label permutation taking a selected seating to the identity; canonicalization additionally includes reflection, so enumeration covers every orbit. See [A30's coverage proof](zero-projection-agent30.md). This census attaches joint shadow data, not a claim of independent verification of the base enumerator.

| k | anchored packings | canonical orbits | DFS nodes | spectra | extra count range | bipartite | three-colorable nonbipartite |
|---:|---:|---:|---:|---:|---:|---:|---:|
|14|13,249,943|474,267|69,806,230|15,731|4–36|1,795|114,892|
|15|2,863,035|95,545|17,338,972|6,682|12–42|1|2,182|
|16|533,672|16,884|3,596,517|1,827|24–48|0|11|
|17|89,641|2,649|640,635|252|41–55|0|0|

Only five size-14 orbits have an independent extra graph; the unique size-15 bipartite orbit sharply reduces the subsequent exact projection. Size 16/17 results reproduce part of A30's previously established chromatic census and are not novel exclusions.

First apply established [sparse-class](sparse11-agent21.md), [pure/nonpure zero-type caps](closure-chromatic-agent30.md), [total monochromatic cap 17](monochromatic-contraction-agent30.md), and [unique zero-type induced cap 12](induced-zero-type-agent30.md). Sequential disjoint counts: sparse 0, pure 0, nonpure 17,916, total pure 61, unique zero 56,788. Of the remaining 3,179,783, the joint shadow sieve rejects **116,829 additional profiles**, leaving **3,062,954** (225,994 with a selected zero anchor of multiplicity 14 or 15). These are additional exclusions relative to precisely the listed prior filters; no claim that every exclusion is independently novel relative to all earlier methods. Failure strata, assigning each rejected profile to its first failing anchor in traversal order:

| k | actual zero labels | rejected |
|---:|---:|---:|
|14|2|70,308|
|14|3|17,921|
|14|4|132|
|15|2|7,599|
|15|3|20,650|
|15|4|219|

For each surviving profile with a high zero anchor the output records the ID, k, actual zero-label count, d, omitted color, anchor's index in its support, three color-class sizes, eleven type indices and eleven multiplicities. Select the anchor with least estimated packing-orbit times subset count, then prefer larger k, smaller d, color and index. This is a deterministic work allocation only; it is not used to exclude profiles. The selected strata have counts k14/z2=68,852, k14/z3=114,957, k14/z4=8,951, k15/z3=25,683, k15/z4=7,551.

Replay (local C++20 with 128-bit unsigned integers; exact enumeration, all runs completed, no limits enabled):
```sh
g++ -O3 -std=c++20 shadow47.cpp -o shadow47
for k in 14 15 16 17; do ./shadow47 "$k" "shadow$k.txt" "pack$k.txt"; done
g++ -O3 -std=c++20 frontier47.cpp -o frontier47
./frontier47 . queries47.txt
```

[Shadow code](../sims/shadow47.cpp), [arithmetic and joint sieve](../sims/frontier47.cpp). [Exact support projection follow-up](eleven-projection-agent47.md) excludes 851,919 additional disjoint profiles with zero surviving star palettes. A feasible scalar shadow is not a coloring. Source-model/priority gates and independent review remain open; the unrestricted original remains unsolved.
