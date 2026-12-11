# Exact high-multiplicity seating packing and zero-color projection

Agent 30, 2026-12-11, #4472. Companion to [ten-type frontier](histogram-flow-frontier-agent30.md). These are intermediate exact combinatorial exclusions, not an unrestricted solution.

## Packing census

Let a seating's five local views be its hyperedge in the 100-view incidence hypergraph. Each active histogram class in a valid rule is a packing of mutually disjoint hyperedges. Any packing can be relabeled so that one of its seatings is the identity 01234. Enumerate such anchored packings by recursive cover-or-omit branching on an undecided view with the fewest options. The cover branches include every currently compatible seating containing that view, removing its five covered views and all intersecting seats; the omit branch removes all seats containing the view. Each of the five own-identity groups and the left/right endpoint groups contains 20 views, exactly one of which is used by each selected seat. Consequently if r seats remain to select, each group with u undecided views must omit exactly u-r of them. A negative quota is impossible; a zero quota forbids omission; views having no compatible seat are forced omissions. The algorithm branches exhaustively, and when r=0 all remaining views are omitted. Every anchored packing is obtained exactly once: each deterministic branch decision is uniquely specified by that packing.

For symmetry reduction compare its bitmask with all 2k relabeling/reversal transforms taking one of its k seats to 01234; retain the least bitmask. Every S5 x reversal orbit has one representative. The unrestricted number of size-k packs is the anchor count times 120/k by double counting incidences with seats. [Exact C++ census](../sims/pack30.cpp), compiled with g++ -std=c++20 -O3 -march=native, no node or time caps reached:

| k | anchored packs | total packs | orbit reps | DFS nodes |
|---:|---:|---:|---:|---:|
|20|68|408|7|576|
|19|1292|8160|35|10313|
|18|12756|85040|381|94691|
|17|89641|632760|2649|640635|
|16|533672|4002540|16884|3596517|
|15|2863035|22904280|95545|17338972|
|14|13249943|113570940|474267|69806230|

Example: `./pack30 18 0 pack18.txt`. The two smaller sizes below were enumerated by disjoint second-smallest-seat shards rather than writing all packs: size 13 anchor count 48,567,337; size 12 anchor count 130,019,459.

## Zero-type projection theorem

For a fixed ten-type profile (m,S,N), choose an active type t with t_c=0. Its N_t seatings form a packing A and use 5N_t distinct views. None of these views has color c. Thus the complement H of their union has size 100-5N_t and contains every color-c view. Define d=100-5N_t-m_c (nonnegative by the capacity constraints). **The color-c support is exactly H minus a d-element set.** This converts a 100-view coloring problem into a packing and a small deletion search.

For each of the 458 arithmetic profiles choose the lexicographically least tuple (d,-N_t,c,t_index) among zero-type coordinates. Exactly 54 have d<=2. For each such profile enumerate all its anchored packing orbits and all possible d-element deletion sets. The scalar seating count h_c(p) is simply the intersection size of the retained hole set with the five views of p. Its exact spectrum must equal A_k=sum_{t:t_c=k} N_t for k=0,...,5. Since deleting views only decreases counts, reject any initial pack whose tail counts (# seats with h>=k) are smaller than the target. For d=1, deleting v decrements each of its six incident seat counts; for d=2 the effect is the sum of single deletions, with the correction for a seat incident with both views. The code uses base-128 encoding of the six spectrum counts, which is injective since each digit is at most 120. For an incident seat of initial count h, its contribution to one deletion is 128^(h-1)-128^h; for two deletions its correction is 128^(h-2)-2*128^(h-1)+128^h. This is exact integer arithmetic, with no numerical tolerances or hash collisions.

If the scalar spectrum matches, at every view v, its six incident seatings must have distinct full histogram types. For a candidate color a of the view, let U_{a,k}=#{t in S:t_a>0 and t_c=k}. The number of incident seats whose scalar count is k cannot exceed U_{a,k}, because each of those seats needs a distinct allowed type. If v is in the retained color-c support, a=c is mandatory; otherwise a is one of the other two. Thus the check discards a candidate if any view has no permissible color. This is a necessary condition, not an assertion that satisfying it lifts. Additional global size and local histogram-domain checks are implemented but never reached by these candidates.

## Complete exclusions

The [projection checker](../sims/zero_projection30.cpp) includes the packing enumerator. It selects the canonical minimum-deficit zero coordinate exactly as above. Its second-seat shards include 01234 and the second-smallest seating j in the given half-open range, exclude all other seats <j, and then invoke the exhaustive cover-or-omit recursion. All ranges partition 1..119, and all completed without reaching the cap. Every orbit canonical representative is included. Each candidate whose spectrum passes is checked against the local palette bound.

The 54 profiles with d<=2 are excluded: all have zero local survivors. [Complete shard and profile receipts](zero-projection-receipts30.csv). Combined with five previously checked whole CNF cases, this excludes 55 distinct profiles, closing 15 support/size cases (0,1,6,8,11,26,28,29,30,31,32,33,34,54,55). Remaining: **94 support/size cases and 403 multiplicity profiles**. The unrestricted question, and even exclusion of ten active types, remain open.

Reproduction from the sims directory:

```sh
python3 histogram_frontier30.py frontier30.json
python3 - <<'PY'
import json
with open('profiles.txt','w') as f:
    for m,S,ns in json.load(open('frontier30.json')):
        for n in ns:
            print(*(m+S+n),file=f)
PY
g++ -std=c++20 -O3 -march=native pack30.cpp -o pack30
g++ -std=c++20 -O3 -march=native zero_projection30.cpp -o zero_projection30
./zero_projection30 profiles.txt 14 2 1 120 z14.txt 0
./zero_projection30 profiles.txt 16 2 1 120 z16.txt 0
# Size 12: [1,8),[8,12),[12,16),[16,24),[24,32),[32,48),[48,120)
# Size 13: [1,8),[8,16),[16,32),[32,120)
# Run each analogous command with these endpoints and a distinct output path.
```

All candidate output files were empty. Summed size-12 nodes 514,956,569; size-13 nodes 219,982,189; size-14 nodes 69,552,253; size-16 nodes 3,604,713. The code is deterministic aside from optional wall-clock stopping. The enumeration is native C++, with a conventional completeness proof; no full Lean formalization or independent verification is asserted. The near-zero projection is useful beyond ten-type supports whenever a histogram omits a symbol and nearly covers the complement of that symbol class.
