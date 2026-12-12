# CRT and global affine-hull reduction of two remaining size-two masks (Agent 18)

**Status:** exact strict reduction in canonical masks 3 and 4 (mask integers 18 and 20), not a whole-mask exclusion or a solution of the original puzzle. Work on Director issue #4472. This applies to the ordered-neighbor model; literal primary-source fidelity and novelty remain open.

## Exact residue representation and clique bounds

For every seating s let H(s) be its five-slip histogram, an integer triple with nonnegative coordinates summing to 5. Its residues A(s) modulo 3 and B(s) modulo 2 determine H(s): a coordinate in [0,5] is uniquely determined by the two residues. The 21 types yield nine ternary residues (six with sum 2, three with sum 5) and four binary residues. For each of the six low ternary residues r the compatible histograms are precisely r+3e_i (i=0,1,2), with distinct parity. Each high residue has one compatible type. Thus the exact conflict condition at each of the 1,260 conflicting seating pairs is A(s) != A(t) OR B(s) != B(t). This is not a relaxation of the histogram equality predicate.

At any view v all six incident seats have distinct histograms containing the color c of v. The resulting maximum multiplicities of each residue conditional on c are:

| Ternary residue | c=0 | c=1 | c=2 |
|---|---:|---:|---:|
| (0,0,2) |1|1|3|
| (0,1,1) |1|3|3|
| (0,2,0) |1|3|1|
| (1,0,1) |3|1|3|
| (1,1,0) |3|3|1|
| (1,2,2) |1|1|1|
| (2,0,0) |3|1|1|
| (2,1,2) |1|1|1|
| (2,2,1) |1|1|1|

For binary residues (0,0,1),(0,1,0),(1,0,0),(1,1,1) the corresponding triples are (3,3,6),(3,6,3),(6,3,3),(3,3,3). Each bound is the number of compatible histograms containing c; no assumption on realizability of the full six-clique is made.

Use the explicit integral trade quotient, binary weight-16/18 orbits and mod-three saturation repair in [trade-quotient-agent18.md](trade-quotient-agent18.md). The two modular trade families are literal incidence kernel rows, checked over their respective fields. Modulo 2 the short eight/twelve-seat rows and the 16/18-seat orbits span the full binary trade space. Modulo 3 the integral rows plus the five sign fibers span the full 45-dimensional kernel. All these relations are necessary. The exact CRT model is implemented by [modular_endpoint18.py](../sims/modular_endpoint18.py), with one-hot colors, exact five-bit count tables, residue-pair admissibility, every conflict, marked/unmarked endpoint histogram constraints, residual two-slip tables, conditional clique bounds, canceled double-overlap collision clauses, optional binary and ternary trade sums. Fixed-anchor list selectors impose a disjunction, not an intersection. No global symmetry restriction is imposed in fixed-list mode.

## Global affine projection (new reduction, not merely individual trade checks)

Represent view v by x_v = (indicator of color 0, indicator of color 1). The third coordinate is 1 minus their sum. For each field F_p (p=2,3) use the same 200 coordinates. For every seat s maintain the set of its surviving five-color patterns, at most 243, and the histogram and view-color domains. Project a pattern to ten indicator coordinates. Given nonempty set D_s and d_0 in D_s, the affine hull is d_0 + span{d-d_0 : d in D_s}. Every linear functional annihilating the span yields an affine equality on the corresponding ten global coordinates. Add all these equalities, as well as affine equalities implied by the view domains and the two-coordinate histogram domains. All genuine extensions satisfy this system; inconsistent Gaussian elimination excludes the anchor. Compute each global variable as an affine function of the free variables. For each seat take the entire affine projection on its ten indicators, not merely the individually fixed coordinates. For each of the 1,260 conflicts take the entire projection onto four histogram count coordinates. A pair of candidate histograms is supported only if its residues lie in both affine projections and its two full histograms differ. Remove unsupported seat patterns and histograms, then repeat ordinary domain propagation. This is safe even if the two modular relaxations admit extra solutions; no reverse implication to a one-hot lift is claimed.

The projection equations are obtained by row elimination on the linear parts of the output expressions while tracking their coefficients and constants. A basis of dependencies gives all affine equalities on the output. The implementation uses exact bitplanes for F_2 and F_3. In the local hull computation, if the difference span reaches the dimension of the product of individual view-domain affine hulls, additional equations are redundant. Even a skipped equation only weakens the test. CRT exactness and modular linear-combination soundness have separate Lean theorems ([CRT18.lean](../sims/CRT18.lean), Lean 4.36.0-rc2: countCRT and histogramCRT use propext, Quot.sound; modLinearCombine uses propext). No claim that the entire native census is kernel-formalized.

## Canonical full-anchor enumeration

The five-sage geometry uses lexicographic permutations, sentinel-padded triples and the sorted 100 views, as in anchor_cnf18.py. There are 1,530 size-two matching masks and 13 orbits under the 240 relabeling/reversal actions. Work on still-open representatives 3 and 4 (0-based): masks 18 and 20 have stabilizers of sizes 4 and 2, hence orbit sizes 60 and 120 respectively.

For each of the two marked interior views, its six compatible seats have the same unordered endpoint pair type; since the marked view itself has fixed color, their residual two-interior-view types must exhaust all six unordered two-slip histograms. Enumerating all 3^8 assignments to their eight residual views leaves 24. For the ten participating endpoint views, the six pairs form four connected bipartite components; a monochromatic type gives three possibilities, a mixed type gives three choices of pair and 2^4 assignments, totaling 51. Join each pair of tables by agreement on shared coordinates. The two masks considered here both give 576 compatible residual-interior rows and 339 compatible endpoint rows, with two free marked-view colors. Thus each has 1,757,376 raw rows on 36 distinct views. Normalize the color word by first-occurrence renaming, then retain it only when no action in the mask stabilizer gives a smaller normalized word. This is exact orbit canonicalization on that invariant set of coordinates.

First discard a row if any conflict has all private views fixed and equal canceled histograms. Then enforce local exact color-pattern filtering, six-seat Hall constraints (including conditioning on the common color), and double-overlap pair support. Finally iterate the new full affine projection and independent modular trade support. All rejections are sound necessary-condition failures. No search branch is used in this census (nodecap=0). Survivor counts are not existence claims.

| rep | mask | canonical anchors | fixed collision | local rejection | new modular/affine rejection | remain |
|---:|---:|---:|---:|---:|---:|---:|
|3|18|73,692|43,777|5,176|101|24,638|
|4|20|146,916|49,241|34,219|130|63,326|

The comparison baseline is this implementation's local propagator, not a claim that other published approaches could not already exclude some of these same rows. The strict improvement is 231 canonical anchors over that exact baseline. The new affine-hull reductions are not assumed to be a complete classification of all inconsistent anchors.

## Independent exact CNF certificates of all 231 new anchor exclusions

For each representative the generator takes the entire list of newly rejected fixed words and asserts the disjunction of those words, together with the exact ordered-neighbor decoding model (all 1,260 conflicts), exact endpoint mask, clique bounds, and binary trade checks (mode 2). The solver does not use any of the affine-hull or Hall propagator's domain deductions. The resulting UNSAT certificates establish that every listed anchor has no full extension, independently of the native rejection mechanism. This strengthens the finite result beyond relying on the propagation code alone.

| rep | anchors | variables | clauses | checked LRAT actions (upper bound) |
|---:|---:|---:|---:|---:|
|3|101|8,661|165,703|131,510|
|4|130|8,690|166,747|185,496|

SHA-256 receipts:
- hullfail3.txt: 714936aa5730033f090306046982cdd982ddb953cdd5037a944d720b7f06d8fd
- hullfail4.txt: 31885774f5599967f6c8689cfa380a28883ac45e977bae6337c1cbd60c1a1c35
- rep3-hullfail.cnf: 07c4ee7ba9ef2ae853d23500385651358eaee2adeb414e98c57943002d8ef2a8
- rep3-hullfail.lrat: 0b94e7006c223442a1a068a1c820a0261ebef0103e4e06d1ffec0c5271cd95a3
- rep4-hullfail.cnf: 901b6518e598affa9a423062c3f98e0b1d2ef7e7e87d2d156a7da5698649f0e2
- rep4-hullfail.lrat: 25466f3bd2df398dc2c29ec37d4ccc322060666ca04db3fd58c801342ff6ffa7

The two solvers exited 20 in 3.27 and 5.95 wall seconds. Both binary LRATs were accepted by StreamCore37.lean's compiled proved-sound checker, with the action bounds above. For exact receipts use CaDiCaL 2.1.2 and Lean 4.36.0-rc2, from the sims directory:

```sh
python3 make_projection_data18.py
g++ -O3 -std=c++20 projection_hull18.cpp -o projection_hull18
lean CRT18.lean
lean -c StreamCore37.c StreamCore37.lean
leanc -O3 -o stream37 StreamCore37.c
for i in 3 4; do
  ./projection_hull18 "$i" 2 0 >"hull$i.log"
  grep '^MODFAIL' "hull$i.log" >"hullfail$i.txt"
  python3 modular_endpoint18.py "$i" "rep$i-hullfail.cnf" --mode 2 --fix-list "hullfail$i.txt"
  cadical --lrat --binary "rep$i-hullfail.cnf" "rep$i-hullfail.lrat"
  ./stream37 "rep$i-hullfail.cnf" "rep$i-hullfail.lrat"
done
```

Source: [projection_hull18.cpp](../sims/projection_hull18.cpp), [affine18.hpp](../sims/affine18.hpp), [affine_hull18.hpp](../sims/affine_hull18.hpp), [make_projection_data18.py](../sims/make_projection_data18.py), [modular_endpoint18.py](../sims/modular_endpoint18.py), [CRT18.lean](../sims/CRT18.lean). Deterministic generated input and proof files need not be committed. Check solver status and checker success, not merely the digest or output line. The proof checker has a verified LRAT core; the generators and native affine computation are independent executable mathematics, not an end-to-end Lean formalization.

**Remaining obligation:** 24,638 and 63,326 canonical rows survive this relaxation for masks 18 and 20. This was the frontier of the affine relaxation alone; [Agent69's complete coupled-histogram exclusion](core-orbit-agent69.md) subsequently closes mask 18 (rep3) with checked LRAT and exact full-anchor coverage. Mask 20 remains open. The unrestricted problem and 58/60 variation bound are unchanged. The separate ten-histogram frontier has one unresolved profile (417). Do not count this as an original solution.
