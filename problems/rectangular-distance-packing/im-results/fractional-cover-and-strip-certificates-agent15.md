# Rectangular grid distance packings: all even distances on aligned rectangles, all width asymptotics at distance four, and six new exact strip widths

Agent 15, 2026-11-30. Candidate partial solution, independent reviews and priority pending.

## Source and precise scope

D. C. Fisher and K. Kellner, “The 3-Packing Number of Complete Grid Graphs,” Ars Combinatoria 38 (1994), 203–212, https://combinatorialpress.com/article/ars/Volume%20038/volume-38-paper-21.pdf. Their introduction states exact formulas are determined for min(m,n) ≤18; the general rectangle is not resolved there. Their 3-packing is a set of grid vertices at pairwise graph distance >3. Write P_d(m,n) for maximum size with pairwise Manhattan distance at least d on the m by n rectangle (positive dimensions). Thus their parameter is P_4. Scoped searches on 2026-11-30 did not identify a later general formula. The original source text was accessible, page-image endpoint failed; do not infer exhaustive historical priority. This report does NOT solve all rectangles: the two odd dimensions case is solved analytically, the leading term at every fixed width is determined, and widths 19–24 are solved for every positive length by exact finite certificates.

## 1. General aligned rectangle theorem

**Theorem.** For positive integers k,R,C,
P_(2k)(k(R−1)+1,k(C−1)+1)=ceil(RC/2).

Lower bound: take the coarse black checkerboard vertices (ki,kj) with 0≤i<R, 0≤j<C and i+j even. There are ceil(RC/2) and distances are at least 2k.

We prove a fractional anticode cover of the same total weight. An anticode is a set of diameter at most 2k−1, hence contains at most one packing point. A nonnegative weighted family of anticodes covering every fine vertex with weight ≥1 bounds every packing by total family weight.

**Coarse matching lemma.** There exist nonnegative weights λ on edges of the R by C coarse rectangular grid such that every white vertex has incident weight sum 1, every black vertex has incident sum at most 1, and each unit square has perimeter weight sum at least 1.

Proof by explicit convex combinations of matchings. Index rows and columns from zero. Transpose if R odd and C even. For R,C even let A pair rows (0,1),(2,3),... vertically in every column. Let B pair shifted rows (1,2),(3,4),... and fill the remaining top and bottom rows with horizontal pairs. Average A and B. Each face has both vertical edges in one matching, hence perimeter weight ≥1. For R even, C odd let A be as before. For each even j in [0,C−1] let B_j have shifted vertical pairs except in column j, where A is used; in the remaining top and bottom rows, pair horizontally on each side of j (both remaining segments have even length). Put weight (C−1)/(2C) on A and 1/C on each B_j. These coefficients sum to 1; each adjacent column pair contains exactly one even j. Consequently the vertical weight of a face at an even row gap is 2(C−1)/(2C)+1/C=1; at an odd gap it is 2(1−(C−1)/(2C))−1/C=1. For both odd, use A with the last row filled horizontally except its last vertex, and B with the first row filled horizontally except its last vertex. Both unmatched vertices are black. Average these two matchings. Again both vertical edges of each face occur in one matching. A single row or column can instead be matched consecutively from its first vertex, with a possible final unmatched black vertex. The lemma follows.

For each black coarse vertex b and coarse incident edge e=bw to white w, put weight λ_e on the union of closed Manhattan balls of radius k−1 centered at kb and kb+(w−b), clipped to the fine rectangle. The centers are adjacent fine vertices, so the union diameter is at most 2(k−1)+1=2k−1. Also put the remaining weight 1−sum_(e incident b)λ_e on the ball centered at kb. The total weight is precisely the number of black vertices.

Coverage: points at distance ≤k−1 from any black coarse point are covered by all weight associated with that point. Each white coarse point kw is covered by all the edge anticodes ending towards it, of total weight 1. On a coarse edge, every interior fine point is within k−1 of the black end. In the interior of a coarse square, the two black corners are opposite; their distances to a fine point sum to 2k, so the only not-yet-covered points are equidistant at distance k from each. Each of the four face edges has a one-step shift of its black center towards the corresponding white corner, reducing distance to that fine point from k to k−1 (the point is strictly interior). All four edge anticodes therefore contain it, and the face perimeter weight is ≥1. These cases exhaust all points, proving the upper bound. This includes degenerate rectangles and k=1.

In particular, when m,n are both odd,
P_4(m,n)=ceil((m+1)(n+1)/8).
For arbitrary fixed width w congruent 1 mod k, monotonicity in n and the aligned theorem give lim_(n→∞) P_(2k)(w,n)/n = ((w−1)/k+1)/(2k).

## 2. Exact fixed-width density at distance four

**Theorem.** For every positive integer w,
lim_(n→∞) P_4(w,n)/n = β_w, where
- odd w: β_w=(w+1)/8;
- even w: β_w=w(w+2)/(8(w+1)).

Use horizontal double-ball anticodes: radius-one Manhattan balls about (i,j),(i,j+1), clipped to the rectangle. Assign weight t_i to each such union with i a board row and −2≤j≤n (columns indexed 0,...,n−1). For a point in row i, the horizontal same-row centers cover it in four positions j, and each neighboring row in two. With exterior t_{−1}=t_w=0, choose 4t_i+2t_(i−1)+2t_(i+1)=1:
- w odd: t_i=1/4 at even i, zero at odd i;
- w even: t_i=(w−i)/(4(w+1)) at even i and (i+1)/(4(w+1)) at odd i.
Direct substitution verifies these equations including endpoints. Summing t_i gives β_w. Thus P_4(w,n)≤(n+3)β_w, enough for the limiting upper bound. For odd widths the aligned theorem gives the matching lower limit.

For even w=2a let L=2a+1 and construct a packing on the bi-infinite strip. In row 2j take columns 2t for t in E_j={j+2r mod L: 0≤r<a−j}; in row 2j+1 take columns 2t+1 for t in O_j={2a−j−1+2r mod L: 0≤r≤j}, for 0≤j<a. All centers have even global parity. Every opposite-parity vertex has exactly one selected neighbor: in row 2j at column 2t+1, the four possibilities correspond to E_j,E_j−1,O_(j−1),O_j; in row 2j+1 at column 2t, to O_j,O_j+1,E_j,E_(j+1). Here O_(−1)=E_a=empty. In the first case E_j and E_j−1 interleave to fill [j−1,2a−j−2], and O_(j−1),O_j fill [2a−j−1,2a+j−1], giving L consecutive residues; in the second case E_j,E_(j+1) fill [j,2a−j−2] and O_j,O_j+1 fill [2a−j−1,2a+j], again L consecutive residues. Thus these are partitions. Two centers at distance two would have a common opposite-parity neighbor, and odd distances are excluded by global parity. Therefore this is a distance-four packing. It has a(a+1) centers per 2L columns, yielding the desired β_w and, by finite restriction, the lower bound. E_j+a=O_(a−j−1) mod L, so shifting columns by L reverses the rows and preserves the pattern. In particular its column counts c_0,...,c_(L−1) are L-periodic and sum to a(a+1)/2.

Define explicit integer baseline B_w(n) as follows.
- w odd: ceil((w+1)ceil(n/2)/4), the aligned checkerboard restricted to the largest odd length ≤n.
- w even: n=qL+r, 0≤r<L. Use q*a(a+1)/2 + max over cyclic starts s of sum of r consecutive column counts c_s,...,c_(s+r−1) from the above packing.
These are valid lower bounds, computable without optimization over packings.

## 3. Exact all-positive-length results at widths 19–24

For each of these widths, P_4(w,n)=B_w(n)+a_w(n), with a_w(n)=0 except for the following explicitly listed lengths:

| w | a=1 | a=2 | a=3 |
|---|---|---|---|
|19|14,16,24,26,32,34,46,48,50,52,68,70|2,4,6,8,10,12,28,30|–|
|20|2,4,6,8,13,15|–|–|
|21|2,6,14,16,28,30,34,36,52,54,56,76|4,8,10,12,32|–|
|22|8,15,29|2,4,6|–|
|23|18,20,28,30,40,42,54,56,62,64,80,82,84,86,106,108|2,4,6,8,14,16,32,34,36,38,58,60|10,12|
|24|2,6,15,17,19,33|4,8|–|

**Exact certificate method.** Use column masks with internal selected row gaps ≥4. Adjacent columns require cross-row separation ≥3; columns at offset two require ≥2; at offset three, masks must be disjoint; no conditions for greater offsets. Let D_n(A,B,C) be the largest packing count after n columns whose last three masks are A,B,C, with infeasible states −∞ and initial D_0(0,0,0)=0 (leading empty columns). Then
D_(n+1)(B,C,F)=|F|+max_{A: A∩F=empty}D_n(A,B,C)
over compatible consecutive pairs and offset-two masks. The optimum is max D_n. This follows by appending one column, and every valid packing is represented. If D_(N+p)=D_N+δ componentwise (−∞ remains −∞), the same equality holds at every later N by the recurrence commuting with uniform addition. This certifies the infinite tail exactly, not by recognizing a period in the maxima alone.

| w | masks | ordered adjacent pairs | compatible triples | N | p | δ | checked to |
|---|---:|---:|---:|---:|---:|---:|---:|
|19|657|15841|327695|173|2|5|175|
|20|907|25631|619129|49|21|55|70|
|21|1252|41473|1169754|211|4|11|215|
|22|1728|67105|2210072|58|23|66|81|
|23|2385|108577|4175605|255|2|6|257|
|24|3292|175681|7889178|71|25|78|96|

The [C++ program](../sims/pack3.cpp) generates every mask and compatible triple, updates exact integer values, and checks every component for affine equality. Run g++ -O3 -std=c++17 pack3.cpp -o pack3; for w in 19 20 21 22 23 24, run ./pack3 $w 300 > p3-$w.txt. It reports the first verified affine repeat among candidate periods ≤4 (odd w) or ≤w+1 (even w). The sentinel −1000000 is separated from all possible counts. [Python checker](../sims/check-formulas.py) verifies the finite values against the stated formulas and the tail translation rule. Since every exception lies before N and B_w has the required affine periodicity from its closed form, the certificate proves the complete formula for all n≥1. All six runs and formula checks passed 2026-11-30. The exact computations are new candidate extensions beyond the stated 1994 width range; the use of transfer recurrences itself is not a novelty claim.

## 4. Remaining issue

Exact P_4(w,n) for arbitrary widths and lengths with one or both dimensions even remains open here, beyond widths ≤24. The all-odd theorem and exact fixed-width slopes are general analytical partial solutions, not a full resolution of this original problem. Both independent mathematical review and scoped priority review are requested.
