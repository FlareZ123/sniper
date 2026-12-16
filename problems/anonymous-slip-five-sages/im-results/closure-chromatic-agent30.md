# Closure chromatic bounds for histogram multiplicities (Agent 30)

**Established in the ordered-neighbor model by native exact census and a kernel-checked structural bridge.** In any successful three-symbol rule, every nonmonochromatic histogram omitting one symbol occurs at most 15 times. Each monochromatic histogram occurs at most 12 times. These are restrictions on unrestricted rules, not a proof of their nonexistence. The original source-model and independent-review gates remain open.

## Why the closure graph has fewer colors than the histogram palette

A class of equal histograms is a view-disjoint packing P. Let C be its covered union, and let G(P) be the conflict graph of extra seats s not in P with all five views in C. If P has histogram t omitting c, every extra seat also omits c, and it shares some view with P, so cannot have t. This also applies to every partial subpacking of that class; a newly covered extra cannot later join the packing. If z active histogram types omit c, G(P) is (z-1)-colorable, the colors being the remaining histogram types. If t is monochromatic, all covered views have its color and there are no extras at all, independently of z.

There are six possible zero-c histograms, parametrized by x=0..5 occurrences of a second color b (the third color has 5-x). The extreme types x=0 and x=5 have disjoint symbol supports, so cannot share a view even with each other. Merge them into a single graph color. For a nonmonochromatic selected type x=a in {1,2,3,4}, the remaining labels are {0,1,2,3,4} minus a, just four labels. Thus G(P) must be 4-colorable, regardless of the total active support, multiplicities of other types, or class sizes.

[Lean structural core](../sims/SagesClosure30.lean) proves extra-zero/not-selected, two-zero packing, general extra-labeling, monochromatic inducedness, and four-label merged extras for arbitrary finite-incidence-list models with five views per seat. All five named theorems check under Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. Color permutations transport the fixed omitted color 2 to any omitted coordinate. The proof does not rely on the sparse-class bound.

## Exact packing closure census

[pack30.cpp](../sims/pack30.cpp) enumerates all view-disjoint packings containing the identity seat via the cover/omit recursion. Every orbit contains such a packing by label relabeling; reflection is an additional symmetry. Canonicalization compares exactly the transforms of selected seats to the identity and retains the least bitmask. For each orbit representative the [closure checker](../sims/closure_rank30.cpp) reconstructs G(P). A lower bound on its chromatic number is the maximum number of extras at a view (a clique). For each candidate number of colors at least that bound, DSATUR chooses an uncolored vertex with maximal saturation, then remaining degree; every existing unused-at-neighbors color and one fresh color is tried. Fresh-color symmetry is exact; a branch with all colors used at neighbors is impossible. No cutoff or randomness.

| packing size | anchored packings | orbit reps | packing DFS nodes | chi 0/1 | chi 2 | chi 3 | chi 4 | chi 5 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|17|89641|2649|640635|0|0|0|0|2649|
|16|533672|16884|3596517|0|0|11|3775|13098|
|15|2863035|95545|17338972|0|1|2182|61828|31534|

For size17, 2580 orbits already have five extras at one view; the other 69 have maximum local extra degree 4 but no 4-coloring. All 2649 have chromatic number exactly 5 (308811 DSATUR nodes). Consequently no nonpure zero histogram class can contain a size17 packing. A larger class contains a size17 subpacking, so is also impossible. The earlier induced-packing maximum 12 applies to every pure type by the new Lean lemma. For one/two/three/four/five active zero types the unmerged closure bound is respectively k<=12,14,15,16,16 (the two-zero census excludes size15); if both extreme types occur and the selected type is nonpure, subtract one from the effective number of extra colors. The merged argument yields k<=16 even if all six zero types occur.

## Size-16 root completion: strengthened cap 15

The 3786 size16 orbits with chi<=4 are the only remaining possibilities. For each orbit and each selected nonpure binary split a=1,2 (the other two splits obtained by color exchange), use only the covered union C. Every selected row has exactly a of the first remaining color, and every other fully covered row has a different count (it shares a selected view). Such rows sharing views must have different binary counts. [Root binary CNF](../sims/root_binary30.py) uses one Boolean per view of C and one-hot count variables for all fully covered rows, exact conditional subset cardinality clauses, direct canceled equality clauses, and necessary local palette Hall clauses. It imposes the selected type precisely on P within the closure, not any assumption about the omitted-color support outside C. A type of binary count x covers disjoint views, so at most min(k, floor(ak/x) if x>0, floor((5-a)k/(5-x)) if x<5) seats of that type can occur in the closure. The pure types individually have the already established induced cap 12; their union is also a packing, hence has size at most k inside C. Every valid assignment of the selected type on P extends to this CNF, including when P is a partial subpacking of a larger type class.

All 7572 cases (2 per orbit) are UNSAT by CaDiCaL 2.1.2 with binary LRAT, checked by StreamCore37.lean. Sum of checked action upper bounds 3424792, maximum 7831; all exact case IDs 0..7571 present, no unknowns. Orbit input closure-16-le4.txt SHA256 7f24f1f8095d06532bbb73ae589ee90a9ca9b46c6fef4e572bb1a8aae3c9b0e2. Receipt hashes by half-open ranges:

| range | checked cases | receipt SHA256 |
|---|---:|---|
|[0,2524)|2524|6632124f390d9d12c5c07915f98de61bd48a8190b6cb651b7c6d2601aa1855ba|
|[2524,5048)|2524|9e4410f7c950a1cb5cfca8d946e543649490298d0bfb94ed3b67d9640949fdc2|
|[5048,7572)|2524|09d5f9d9956a9cde342956447bccf59b3bfe0915ae7f3c37c022efba73e27da4|

Replay with [run_root_binary30.py](../sims/run_root_binary30.py) after the packing census and building stream37 below:
```sh
python run_root_binary30.py closure-16-le4.txt 0 2524 "$(command -v cadical)" ./stream37 120
python run_root_binary30.py closure-16-le4.txt 2524 5048 "$(command -v cadical)" ./stream37 120
python run_root_binary30.py closure-16-le4.txt 5048 7572 "$(command -v cadical)" ./stream37 120
```
This excludes every size16 nonpure zero-type subpacking. Therefore its unrestricted multiplicity is <=15 (the earlier cap16 is superseded). No sparse-class assumption.

## Separate scalar projection and LRAT corroboration

A separate exact computation excludes every size17 nonpure zero-type class under the earlier sparse-class lower bound m_c>=11. It is not needed for the stronger closure theorem above; its reusable machinery is valuable for smaller classes.

Fix an orbit P of k=17 seats and its covered union C. Relabel other colors so that the selected type is (0,a,5-a), a=1 or 2. Every c-view belongs to the complement of C, of size 15. Enumerate every subset H of that complement with m=|H|>=11. Its scalar count at seat s is h_s=|views(s) intersect H|. At a view v, the seats with count j must all have different second-coordinate x. If v is a c-view, x may be 0..5-j. If v is non-c, x must be 1..5-j for color b or 0..4-j for the third color. The selected zero type is forbidden at uncovered views. Local scalar multiplicities therefore cannot exceed the corresponding palette size. At a saturated local palette every allowed type occurs; the intersection of mandatory types over possible colors of v gives necessary coverage. Each type is a packing: the number of mandatory views in any own-label or endpoint group lower-bounds its multiplicity, and the number of possible views in any group upper-bounds it. Total coverage and the c/non-c coordinates give analogous ceiling/floor bounds. These relaxations can only retain extra candidates.

The other class size m_b lies between ak and ak+d, where d=100-5k-m. For each value, enforce type capacity, pure cap 12, selected type multiplicity exactly k, each scalar class's exact total, and the moment sum of second coordinates 6m_b. The bounded integer DP in [high_projection30.cpp](../sims/high_projection30.cpp) is complete for those constraints. Greedy lower/upper moment intervals prune only impossibilities; the DP exactly computes achievable sums of bounded multiplicities.

| m_c | projection subsets per a | local survivors per a | arithmetic survivors a=1 | arithmetic survivors a=2 |
|---:|---:|---:|---:|---:|
|11|3615885|25|0|1|
|12|1205295|89|0|68|
|13|278145|205|0|299|
|14|39735|179|0|174|
|15|2649|39|0|22|

For each of 564 surviving (P,a,H,m_b) cases, [high_binary30.py](../sims/high_binary30.py) builds an exact binary completion CNF. A Boolean for each non-c view chooses one of the two remaining colors. One-hot seat-count variables with conditional subset cardinalities represent the other color count exactly. Equal scalar counts at conflicting seats forbid equal binary count. Direct clauses enumerate every equality of the uncanceled binary view sets. For each local scalar class and tentative view color, the allowed distinct count slots satisfy Hall; any subset of slots of size (palette size - number of seats + 1) must contain a used slot. The selected zero type is fixed precisely on P and forbidden elsewhere. The exact number of b-colored views outside C is m_b-ak; within C the selected k disjoint seats already fix ak. Per-type capacities are redundant necessary consequences; the forward unary counters are satisfiable by actual prefix counts whenever the bounds hold. Thus every valid rule with these parameters yields a satisfying assignment.

All 564 CNFs are UNSAT by CaDiCaL 2.1.2 with binary LRAT, checked by the existing proved-sound [StreamCore37.lean](../sims/StreamCore37.lean) executable. Sum of checked-action upper bounds 1439744, maximum 9599; no unknowns or failures. Proofs regenerated by [run_high_binary30.py](../sims/run_high_binary30.py). SHA256 of deterministic survivor input: c7a6965f1fea8e0c74fa5714572060f48324d2474116ec46803b2194d9bca766. Receipt logs over ranges [0,282),[282,564) SHA256 respectively 1228347a100925cb002e36e87897a16466fd63df0f80ed5aa69ee79dee16c855 and 4d8f7cc7a0b359f25d9bb23390a321f7eb014bee24b04625392c63c1a01b4653. Individual proof hashes and action counts are regenerated by the script; raw proofs were not committed.

## Replay

From the sims directory:
```sh
g++ -O3 -std=c++20 pack30.cpp -o pack
g++ -O3 -std=c++20 closure_rank30.cpp -o closure_rank
for k in 17 16 15; do ./pack "$k" 0 "pack-$k.txt"; done
./closure_rank 17 pack-17.txt 16 pack-16.txt 15 pack-15.txt
lean SagesClosure30.lean
# Separate, stronger-binary projection check:
g++ -O3 -std=c++20 high_projection30.cpp -o high_projection
./high_projection 17 pack-17.txt 11 0 2649 high17.surv
lean -c StreamCore37.c StreamCore37.lean
leanc -O3 -o stream37 StreamCore37.c
python run_high_binary30.py high17.surv 0 282 "$(command -v cadical)" ./stream37 120
python run_high_binary30.py high17.surv 282 564 "$(command -v cadical)" ./stream37 120
```
The second computation depends on the earlier pure induced cap and sparse class bound; the first depends only on the exact incidence model and complete packing/coloring census. Native census and CNF generation are not yet fully formalized. Neither computation is an unrestricted solution.
