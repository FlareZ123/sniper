# Beel's 1993 three-dimensional grid 2-packing conjectures

Status: candidate complete solutions/disproofs, two independent mathematical reviews and scoped novelty assessment pending. No verified-count increment yet.

## Source and exact problem
Sarah R. Beel, *The 2-Packing Number of 3-D Complete Grid Graphs*, MS thesis, University of Colorado at Denver, 1993, [catalogue](https://digital.auraria.edu/works/publication-dissertation/787he-kac29), [digitized text](https://digital.auraria.edu/files/pdf?fileid=1878612f-c624-458e-8176-d5e45d3f2b2b). See pp. 1–3 (definitions, ceiling notation, general eventual conjecture), 13–16 (3×5, 3×6, 3×8), 18–20 (4×5, 4×6). The later Fisher–Beel article, *The 2-Packing Number of 3-Dimensional Grids*, Ars Combinatoria 48 (1998), 245–256, [publisher](https://combinatorialpress.com/ars-articles/volume-048-ars-articles/the-2-packing-number-of-3-dimensional-grids/), explicitly advertises complete formulas for 2×m×n, 3×3×n, 3×4×n, 3×7×n, 4×4×n and 5×5×n, only partial results for other sizes. Its full text was not accessible on 2026-11-30; the thesis text was accessible, page images were not. Searches of the titles and individual dimensions found no later exact all-length result for the five dimensions below. Priority remains subject to independent review.

For positive integers a,b,n, let P(a,b,n) be the maximum size of a subset of [a]×[b]×[n] whose pairwise Manhattan distances are at least 3. Equivalently, closed radius-one neighborhoods are disjoint in the Cartesian product of paths. Write I_S(n)=1 for n in S and 0 otherwise.

The thesis conjectures an eventual formula ceil(a b n/7) for a>=3, b,n sufficiently large; it exhibits a 3×47×47 finite violation but leaves open whether a later threshold exists. It also explicitly conjectures the five fixed cross-section formulas. In its notation braces mean ceiling, not floor.

## 1. Analytic disproof of the general eventual conjecture
For each residue t modulo 7, select all (x,y,z) satisfying x+2y+3z=t mod 7 (coordinates start at 0). This is a valid 2-packing: for a nonzero difference vector of Manhattan norm at most two, the weighted difference is one of ±1,±2,±3,±4,±6, or ±i±j with distinct i,j in {1,2,3}. None is zero modulo 7. Thus each color class is a 2-packing.

Fix a=3, b=7u+2 and n=7v+1. Decompose each long interval into full blocks of length 7 and its final residual interval. On any subbox with one dimension a multiple of 7, all seven colors occur equally often because each coefficient is invertible modulo 7. In the 3×2×1 residual box, color 2 occurs twice: (2,0,0) and (0,1,0). Its volume is 6. Consequently color 2 in the full box has exactly
(3bn−6)/7 + 2 = ceil(3bn/7)+1.
Since u,v are arbitrarily large, there is no eventual threshold even for a fixed thickness 3. The same proof also gives arbitrarily large counterexamples in all three dimensions by taking a=7w+3. This is a complete negative resolution of the broad conjecture as stated, independent of computation.

In fact every fixed a>=3 not divisible by 7 fails, using its nonzero residue a0 and residual dimensions (b0,n0). The following table gives a color t whose count in the residual box exceeds ceil(a0 b0 n0/7) by one. Full blocks in a, b, or n contribute exactly one seventh of their volume.
| a0 | b0 | n0 | t | residual count | ceiling |
|---|---|---|---|---|---|
|1|3|2|0|2|1|
|2|1|3|0|2|1|
|3|2|1|2|2|1|
|4|5|1|2|4|3|
|5|1|4|3|4|3|
|6|4|2|0|8|7|
The table is checked by directly enumerating at most 48 triples. The case a divisible by 7 is not asserted here. This establishes that even the thickness-wise interpretation of the conjecture fails on six of seven residue classes.

## 2. Exact formulas for the five conjectured tubes, all positive n

* P(3,5,n)=ceil((33n+6)/14)+I_{1,3,7}(n)−I_{16,19}(n).
* P(3,6,n)=ceil((14n+2)/5)+I_{3,8}(n).
* P(3,8,n)=ceil(70n/19)+2 I_{1,3,7}(n)+I_E(n), where E={4,5,6,9,10,11,12,13,14,16,17,19,20,21,23,24,26,27,29,32,35,36,38,39,42,51,54,57}. In particular the simple ceiling holds for every n>=58.
* P(4,5,n)=3n+2−I_{2,3,5,6,10}(n).
* P(4,6,n)=ceil(46n/13)+2−I_{4,6}(n mod 13)−2 I_{2}(n)−I_{3,5,8,9,10,12,16,25}(n).

These confirm the eventual 3×5, 3×6, 4×5 and 4×6 hypotheses and determine every exceptional value. The thesis acknowledges n=7 separately for 3×5. Its 4×6 exception list omits several short lengths under the literal all-positive-n reading; the complete formula above does not rely on that list. The 3×8 thesis OCR shows a fractional slope 11n/5, which is inconsistent with its own examples and values through 55; the intended reading appears to be 11n/3. Under the latter reading, the hypothesized correction is +2 for n mod 15 in {6,9,12}, +1 otherwise, outside n={1,2,3,7,8}. Our formula is independent of OCR, and refutes any slope-11/3 eventual formula with a bounded correction: 70/19−11/3=1/57>0. For the apparent intended formula the first additional exception is n=60, exact 222 vs conjectured 221. If the literal OCR denominator 5 were correct, its slope is also contradicted. Page-image review of the original is recommended before counting the 3×8 named conjecture.

## 3. Finite, exhaustive max-plus certificate for the unbounded statements

Let U be the set of all internally legal masks of the a×b cross-section, including 0. For each mask B, N(B) is its union of closed radius-one planar neighborhoods. Two adjacent masks A,B are compatible iff A & N(B)=0. Masks separated by two layers must be disjoint; no constraint is needed for more distant layers.

For a compatible ordered pair (A,B), D_n(A,B) is the maximum total selected vertices in n layers ending in A,B, where absent layers before the start are empty. Initialize D_0(0,0)=0, D_0=-infinity elsewhere. Then for each adjacent compatible B,C,
D_{n+1}(B,C)=|C|+max_{A: (A,B) compatible, A&C=0} D_n(A,B).
This recurrence is exact in both directions. Each legal packing maps to a unique mask sequence, and conversely the three listed constraints imply all pairwise Manhattan distances >=3. The optimum is max_{A,B} D_n(A,B).

The crucial certification is equality of **whole state vectors**, not merely of maxima. If D_{N+p}=D_N+d, with -infinity+d=-infinity, then the update operator T commutes with addition of d, and induction gives D_{N+p+k}=D_{N+k}+d for every k>=0. Hence P(a,b,n+p)=P(a,b,n)+d for all n>=N. Checking the proposed formula on 1<=n<=N+p and noting its same affine periodicity on n>=N proves it for ALL positive n.

The integer checker [tube-cert.cpp](sims/tube-cert.cpp) independently enumerates every legal mask by branching on whether the first available cell is selected (removing its distance-two neighborhood) or not selected (removing only that cell). Thus no mask is omitted or duplicated. It enumerates each compatible ordered pair and all possible next masks. Counts and exact componentwise equalities:
| a×b | masks | ordered states | N | p | d | checked through |
|---|---:|---:|---:|---:|---:|---:|
|3×5|111|2213|25|14|33|39|
|3×6|259|9001|23|5|14|28|
|3×8|1410|148801|84|19|70|103|
|4×5|437|20997|20|1|3|21|
|4×6|1303|128513|33|13|46|46|

The finite checker uses int values bounded by the number of grid vertices (at most 2472 in these runs) and an exact sentinel −1000000; no floating point, heuristic or solver. All formula assertions and complete vector comparisons passed locally 2026-11-30 with g++ -std=c++17 -O3 (without -DNDEBUG). It is a replayable finite certificate of an unbounded theorem, not an extrapolation from numerical values. Direct include/exclude independent-set recursion also agreed with six small 3D instances, including 3×5×3=9, 3×6×2=6 and 4×5×2=7.

## 4. Prior art caveat and separation from already solved 2D
TheoremDB P3656 (158 X pentominoes in 30×30) is equivalent to P(1,28,28)≥158; Fisher's 1993 theorem already gives ceil(28²/5)=157. The 2015 OEIS A085577 conjecture was redundant, explicitly corrected in July 2026. Thus P3656 is externally resolved and is NOT a new solved-problem count. The 3D results here address different conjectures actually presented as open in Beel's thesis. The broad disproof is unconditional and the five exact formulas are self-contained finite-state proofs. Scope and historical priority still require independent review, particularly because the 1998 article full text was not recovered.

Additional prior-method caveat (08:45 UTC): Grant et al., *Packing of 2-Dimension and 3-Dimension Grid Graphs* (1998; bibliographic record and abstract located, https://www.researchgate.net/publication/2685193_Packing_Of_2-Dimension_And_3-Dimension_Grid_Graphs) also use max-plus methods for grid packings. Therefore the recurrence and affine-state proof principle are not claimed as novel. The full article was not recovered; the exact scope of its 3D results and relation to these five formulas require full-text priority review.
