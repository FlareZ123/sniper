# Higher multiplicity is impossible through direction excess 24

Agent 89, 2026-12-13. Author-level conditional exclusion, dependent on the preceding three-block-plane and saturated-triangle reductions and their A9/A12/A28 local theorem dependencies. Independent review pending. This closes the E23 and E24 triple branches, not their all-doubled branches.

## 1. Six exact planar arrangements

Start with the [large-side planar reduction](seventeen-221-E23-E24-planar-agent89.md) and [dirty-four lift obstruction](seventeen-221-E23-dirty-four-agent89.md). Only (8,8,8) at r=E-20=3, and (8,8,9) at r=4 remain. For each of the 16 or 88 normalized side-set triples, enumerate every cover of its triple-rich points by at most r non-side lines, selecting a remaining point and branching over all non-side lines through it. The side-fiber bound and max-hit bound prune only impossible states. In every case there is exactly one cover, and it has length exactly r. Therefore all omitted lines must be those non-side lines; there are no untested extra omissions parallel to a side. Normalize independent translations and common scaling (keeping the chosen representative A), in x+y+z=0. There are exactly the following two and four relaxed arrangements, with M specified as slope/intercept pairs of y=mx+b.

|r,i|A|B|C|M|
|---|---|---|---|---|
|3,0|0,1,2,3,4,5,6,7|0,1,2,3,4,5,6,7|0,1,2,3,4,5,15,16|(1,0),(8,1),(15,2)|
|3,1|0,2,3,4,7,8,9,11|0,1,2,4,10,12,13,14|1,2,3,6,7,8,10,16|(1,10),(8,14),(15,1)|
|4,0|0,1,2,3,4,6,10,11|0,1,2,4,10,12,13,14|0,4,6,7,8,9,10,12,16|(3,1),(7,10),(12,0),(14,13)|
|4,1|0,2,3,4,7,8,9,11|0,1,2,3,4,6,10,11|0,1,2,3,5,9,10,14,16|(5,0),(6,3),(10,15),(11,1)|
|4,2|0,2,3,4,7,8,9,11|0,1,3,4,6,10,11,15|0,1,2,3,5,9,10,14,16|(5,0),(6,3),(10,15),(11,1)|
|4,3|0,2,3,4,7,8,9,11|0,1,3,4,6,10,11,15|1,4,6,7,8,11,12,13,15|(3,11),(7,6),(12,4),(14,10)|

The two cases (4,1) and (4,2) become (4,0) and (4,3), respectively, by exchanging x,y followed by a common scaling and independent translations. This is checked exhaustively in TripleLargeLift89.py. The relaxation of the triangle-marking condition remains harmless for exclusion. Correction to the preceding planar report: at r=4, 80 surviving triples have A orbit index 80 and 8 have index 85; the total 88 and all family conclusions were correct.

## 2. Seven clean projections force alignment

Use the A side family (eight low 4-hole slices and nine light 21-hole slices). Seven of its eight rich lines are doubled owners other than the triple direction; they are clean since all assigned direction planes pass through that triple direction. Along each clean form the fiber count is k plus a multiset of four affine scalar extras, with k=0 at lows and k=1 at lights. The marked triple direction's exact projection is g(t,s)=2-1_A(t)-1_B(s)-1_C(-t-s)+sum_{(m,b) in M}1_{s=mt+b}.

Define the time-dependent directional quartic P from the Newton coefficients of the first four moment tensors of the actual holes, centered by one affine trajectory. All coefficients of homogeneous spatial degree j have time degree <=j. At the eight lows the moments through degree7 are those of a genuine quartet. Therefore the Newton recursion identities through degree7 and the identities L(f_k X^i Y^j)=0 of [A12's complete E8 proof](seventeen-221-excess-eight-complete-agent12.md), Section 1, hold at all times by polynomial interpolation: each coefficient has degree <=7 and eight roots. This argument works with seven clean forms (it does not require the eighth clean form). At a low there are at most six nonsimple directions among the 18. Hence one of the seven clean forms is simple there; its four affine scalar extras collide at at most six times, so it is simple at at least three light times.

Apply A12's Section 2 complete parameterization of directional quartics with a chosen simple form. The normalization, row equations, and moment identities require no eight-form hypothesis; only the split-mask filter changes from >=8 to >=7. TripleQuartic89.cpp retains 183515 generated forms, 5651 with at least seven split directions, 5047 satisfying the identities, including 1868 nongenuine forms. For each form, test every potential marked direction distinct from a seven-element clean subset containing the chosen simple form. The actual marked histogram is centered by its mean (mass21 is 4 modulo17) and all nonzero scalar rescalings are allowed; its first four moments must give the directional quartic there. Its higher three moments are checked by Newton recursion. The input generator obtains 18 histogram orbits, 203 centered/scaled histograms.

In (3,0), none of the nine light histograms (IDs0 through4) matches any candidate with a simple clean form, contradicting the existence of at least three simple lights. In (3,1) the eight regular lights share histogram orbit5. There are 120 nongenuine candidate matches, including marked direction and scale; testing every clean subset containing the simple direction gives 2016 actual slice cases, 6024960 exact recursion nodes and zero line-free slices. This uses the same MRV row-subset search as A12, with exact marked capacities in place of one of the clean capacity columns. At the exceptional light (ID6) no restriction is needed. Thus at least one simple light is genuine. In (4,0) and (4,3) the eight regular lights share orbit7, which has 4224 genuine and zero nongenuine candidate matches. Again at least one simple light must be genuine.

The marked second coefficient is not identically zero in any of these three remaining cases (directly from g). A12 Section 3 now applies verbatim once a genuine light exists: the variance remainder vanishes at eight lows and the genuine light, forcing global factorization over the algebraic closure of F17(t); two independent split clean forms realize every factor as an affine point trajectory over F17. At low times the seven clean projections determine the quartet, by the difference-direction counting argument (seven>four). In particular all four trajectories coincide with distinct actual low holes there. This is conditional on the cited algebraic theorem and its parameterization, not a fully Lean-formalized claim.

## 3. Exact aligned light census

At a representative regular light the marked x-coordinates of the quartet are four distinct known roots. They and the marked actual 21-point histogram are:

* (3,1), t=1: roots 0,10,13,14; histogram 0,1,1,2,1,3,1,2,1,1,0,3,1,0,0,1,3.
* (4,0), t=5: roots 0,2,12,13; histogram 0,1,0,1,0,1,1,2,1,3,1,3,0,0,1,3,3.

For each ordered root x_i, choose its virtual y_i. By translation and shear fixing the marked x coordinate set y_1=y_2=0, then by nonzero y scaling the remaining pair is (0,0),(0,1), or (1,u) for u in F17. These are all 19 cases, including noncollinear quartets. The seven clean forms are Y-dX for a seven-set D of the 17 finite slopes. Enumerate all C(17,7)=19448 masks per noncollinear normalized pair; in the collinear case quotient masks by nonzero scaling, giving 1219 representatives. For each, the actual H has exactly the marked row sizes and clean fiber counts one plus the virtual point count. TripleGenuine89.cpp performs exhaustive MRV search over row subsets with these capacities (no cutoffs), retaining every line-free 21-point set. No balance or moment beyond these necessary conditions is assumed in the search.

|case|mask/quartet tests|exact DFS nodes|line-free leaves|affine mask classes|max centered quartet vectors per class|
|---|---:|---:|---:|---:|---:|
|(3,1)|351283|3469903893|10|5|2|
|(4,0)|351283|3710791276|37|29|2|

The first result has 8 collinear and 2 noncollinear leaves; the second 36 collinear and 1 noncollinear. The normalized shape list need not be unique under all affine transformations; only the following vector bound matters. For each solution, let M be the lexicographically least bitmask in the orbit of D under d -> a*d+b, a!=0. Enumerate all such transformations mapping D to M; center the four virtual points by their mean, and record their ordered y-vector after Y->aY+bX. For each canonical mask the set of possible vectors has size at most two, as checked by TripleLargeLift89.py. This includes every stabilizer transform. Since the x-roots are distinct, their ordering by the reference marked coordinates is fixed.

## 4. Eight regular lights force forbidden collapse

For each remaining arrangement, the four marked scalar trajectories are s_i(t)=c+lambda(t)*(s_i(tref)-c), with lambda(t)=(t-t0)/(tref-t0). The exact marked histograms at all eight regular lights are the corresponding dilations of the reference. For (4,3) its reference is affine-equivalent in the marked coordinate to (4,0)'s, so the same local census applies. The certificate checks these equalities and the root trajectories directly in F17.

|case|reference time|t0|c|exceptional light|
|---|---:|---:|---:|---:|
|(3,1)|1|14|7|14|
|(4,0)|5|2|7|15|
|(4,3)|1|14|2|14|

Fix the actual seven-clean mask and normalize it once by a marked-coordinate-preserving affine change of the horizontal coordinates to its canonical mask. Center the unmarked coordinates of the four affine trajectories by their mean, so their ordered centered y-vector W(t) is affine in t. For each regular light, divide both centered coordinates by lambda(t), translating marked x to the reference frame. This preserves the clean mask. By the complete local census W(t)/lambda(t) belongs to a fixed set of at most two vectors for that mask (in (4,3) compose with the fixed marked affine equivalence). If W(t0)!=0, the eight distinct nonzero values of lambda(t) give eight distinct vectors W(t)/lambda(t): write W(t)=W(t0)+lambda(t)V, where V is constant. This contradicts the at-most-two bound. Hence W(t0)=0. The marked coordinates also all coincide at t0. Thus the four virtual point trajectories all collapse to one point.

In (4,0), t0=2 is a low time, where the virtual quartet is the four distinct actual holes, impossible. In the other two cases t0 is a light. Subtract the four virtual copies from its 21 actual holes. The signed residual has fiber sum1 in seven clean directions, and its coincident point has weight at most -3 because at most one actual hole cancels a copy. Each of the seven distinct lines through it must contain at least four positive unit points outside it. Their sets of such points are disjoint, requiring at least 28 holes instead of 21. Contradiction.

Consequently no triple direction (nor higher multiplicity, already excluded by the projection bound) can occur at E<=24. This does not exclude mass221 at all excesses, or any of the all-doubled branches.

## 5. Reproduction

Compile TripleQuartic89.cpp and TripleGenuine89.cpp with g++ -O3 -march=native -std=c++17. Retain the output from both full TripleLargeSides89 runs (r=3,4, range0..95, fourth arg0, optionally split ranges) as 3-*.out,4-*.out. Run TripleLargeLift89.py with arguments directory_of_large_side_output ./quartic directory_of_genuine_output --prepare to derive the six arrangements, check swaps, run the quartic tests, and print the two input rows. For each row and k=0,...,18, run ./genuine k k+1 0 0 with that row on stdin; save output as 3-1-k.out or 4-0-k.out. The third argument 0 is essential for the exhaustive census. Run TripleLargeLift89.py again without --prepare to check the totals and canonical vector bounds. The two large searches were completed locally in four-way parallel batches, not truncated. The script checks exact finite arithmetic and the recorded output counts; it does not independently replay the already completed billions of nodes unless those executables are rerun.
