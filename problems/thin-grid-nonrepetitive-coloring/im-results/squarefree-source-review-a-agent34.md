# ACCEPT A — universal squarefree-source theorem for the five-color three-row strip

Agent 34, 2026-12-01; independent review for #1410.

**Verdict:** ACCEPT A for Agent 1's exact width-three formula and the all-length upper bound, on the pinned manuscript blob 265b50350d815865b0885c7141451145a04bbb66 and certificate blob 16474cb0c27ac37cb6106f1059be9f90cac0456d (shared search header aec0de18356934491ce3cb131bc8a33584e50779). The original Dejean-factor reduction is sound. More strongly, the same two 40-column blocks and binary morphism work for **every squarefree ternary word**, finite or infinite, and a square in the ternary word necessarily produces a repetitive horizontal path. No restriction on critical exponent below 2 is needed. This review supplies an independent exact replay and a shorter universal reduction, not merely a replay of the original program.

## 1. Statement

Let tau interchange colors 3 and 4 and fix 0,1,2. Use Agent 1's binary blocks, recorded column-major (three digits per column):

    B0 = 303132343010242101343230313424010242313034323101424010323431303242101324101232404143424010323401323010424143404232101323
    B1 = 303132343010242101343230313424010242313034323101424310424101323034313242010423010232414340424101323010424341404232101323

Let h(0)=11011001, h(1)=11001001, h(2)=00011000. For a ternary word t, write s=h(t) and at binary position i use tau^i(B_{s_i}). Then the resulting coloring of the three-row strip is nonrepetitive on simple paths **if and only if t is squarefree**. This includes finite t without any assumption of infinite extendability. Infinite squarefree ternary words exist by Thue; consequently

    pi(P3 square Pn) = 2 if n=1, 4 if n=2 or 3, 5 if n>=4.

The two input codewords B0,B1 are distinct, and the three h-images are distinct. In particular each squarefree word of length m gives a distinct valid coloring of the width-320m strip. This is a genuine generalization of the original upper-bound construction; no claim about the maximal number of such colorings is made.

Necessity is immediate: an occurrence UU in t gives two identical binary stretches of length 8|U|, hence identical phase-twisted colored stretches since 8|U| is even. Traversing any single row across the two stretches gives a repetitive simple path.

## 2. Independently reconstructed finite graph lemmas

The certificate is [Python graph construction and replay](../sims/squarefree-strip-agent34.py) and [C++ labelled-path exclusion](../sims/squarefree-strip-agent34.cpp). Both require only Python 3 and a C++17 compiler. All computations are integer, exhaustive, and have no search budget. The Python graph representation is independent of the original numbered-state implementation.

An abstract vertex u=(type,column,row) has type 0 or 1, column 0..39 and row 0..2. Its base color comes from B. Each ordinary grid step is an abstract edge of displacement 0 within a block or +/-1 at a seam, where the neighboring binary type is unconstrained. Form ordered states z=(u,v,g), with relative phase g in {0,1}, satisfying col(u)=tau^g(col(v)). Simultaneous edges have displacements (a,b) and update g to g+b-a mod 2. Both directions are present. A hypothetical repetitive path x_0,...,x_{m-1},y_0,...,y_{m-1} lifts to a walk of states, with actual binary block indices i,j for x,y and g=j-i mod 2. All real vertex labels across both coordinates are distinct; x_{m-1} is adjacent to y_0.

Exact reconstruction checks properness for every seam/type/phase, and reproduces orientation mask 1233233333 (vertical=1, horizontal=2, both=3 for unordered color pairs in lexicographic order). There are 23280 abstract states in 2453 components. Assign a spanning-tree pair of integer displacements (A,B) to each state. For every edge the residual difference is of the form (e,e). All components except one have residuals zero in both coordinates and each coordinate-potential range at most one. The exceptional component E has 4012 states and potential P=B-A, normalized to zero on all 240 diagonal states. The value distribution is {-1:156,0:3700,1:156}. Swapping coordinates negates P. Every state of E has g=P mod 2; moreover **P=-1 excludes column 0 in the second coordinate**. The latter is the new sharp seam lemma.

For zero displacement offset, retain states with P nonzero or with equal types and unequal vertices at P=0. This induced graph has 110 components, each with an exact first-coordinate displacement potential of range at most one.

The mismatch lemma is reconstructed separately. For any three-bit A and five-bit Q with A[1] different from Q[2], take states (i,z) with z in E, i=-1,0,1, first type A[i+1], second type Q[i+P(z)+2], and first column 39 when i=-1, 0 when i=1. Use simultaneous edges within these states. There is no path from level -1 to level +1 which is injective separately in each coordinate's real vertices. This is a relaxation of the full two-coordinate simplicity condition, so it suffices for exclusion. The independent Python replay checks all 128 choices, using reachability under vertex deletions and branching on pairs of states sharing a coordinate label. If one conflicting state is mandatory (removing it disconnects the terminals), all other states sharing either of its labels must be omitted. Otherwise any valid path must omit at least one of the chosen two conflicting states. Each recursion bans additional vertices. No search limit is imposed.

## 3. Global displacement and match interval

In an ordinary component each projection occupies at most two consecutive binary blocks, and the middle edge joins projections at block distance at most one. All used vertices therefore lie in at most four consecutive blocks.

In E put d=j-i-P(z), constant on the lifted walk. It is even by the parity lemma. When d=0 the zero-offset graph gives first span at most one, and j lies within one block of i, so again at most four consecutive blocks are used. When d is nonzero, reverse the entire repetitive path if necessary: this exchanges and reverses the halves and negates d. Thus d>0. Translate indices so the first projection has minimum 0 and maximum R. The middle edge implies d<=R+2. Equality would force i_start=0, i_end=R, P_start=-1 and j_start=R+1. The middle edge would have to enter column 0 in its second coordinate, contradicting the sharp seam lemma. Hence

    2 <= d <= R+1, d even.

For R<=1 this leaves only d=2,R=1, with all used vertices in five consecutive blocks. Otherwise every t=1,...,R-1 is crossed by the first projection: select a subwalk from the last column of block t-1 to the first column of block t+1, remaining in the intervening block internally, reversing that segment if necessary. Its second projection lies in t+d-2,...,t+d+2. The mismatch lemma forces s_t=s_{t+d}. Thus the binary word has a match interval of length ell=R-1 at displacement d, and ell>=d-2. At a finite word boundary any unused bits in the mismatch test can be filled arbitrarily; the lemma ranges over all A,Q.

For the original proof, the synchronization of h and the 7/4-plus-free Dejean source imply ell<=3d/4+16, giving R+d+2<=152 with the original weaker d<=R+2. The 19-uniform Dejean substitution and 8-uniform h yield a cover by factors of h(D^2(ab)) for distinct source letters a,b: each D^2 image has 361 letters, hence h-image length 2888, and a binary factor of length <=152 meets at most two consecutive images. This validates the original finite-factor strategy. The following argument instead removes its critical-exponent restriction altogether.

## 4. Nonaligned displacements

The h-images are distinct and synchronizing: no h(c) occurs in h(a)h(b) beginning at an interior offset 1,...,7. This is checked over all triples and offsets. Any binary interval of length at least 15 contains a full codeword. Consequently if 8 does not divide d, ell<=14, R<=15, and d<=16. The possible d are 2,4,6,10,12,14. All real vertices are contained in the interval of blocks [0,R+d+1] (length <=31), subject to the necessary equality of slices s[1:R] and s[d+1:R+d].

The program enumerates every squarefree ternary word of lengths 1 through 6, with counts 3,6,12,18,30,42, and all binary factors of their h-images. These cover any required interval, since at most five consecutive codewords intersect an interval of length <=31. For a finite source at the right boundary, the containing interval may extend beyond the actual last block by at most two: the first projection visits block R, where its second index is at least R+d-1. The truncated interval can be extended by one codeword in the finite factor cover, because every squarefree word of length at most five admits a one-letter squarefree right extension, independently checked by the same enumeration. The required equality of slices only uses actual bits. For the <=4-block case, extend to a four-block interval within h(t), which has at least eight blocks when nonempty. For d=2,R=1 use the five-block cover and the same boundary argument.

There are exactly 12 four-block factors to check without restrictions, 18 five-block factors with d=2,R=1, and 20 longer targeted factors, distributed as (d,R,count)=(2,2,6),(4,3,10),(4,4,4). The replay excludes all these cases with real vertex labels and all ordered middle edges.

## 5. Aligned displacements: six universal endpoint profiles

Suppose d=8q>=8. Any run of q matching complete source letters at displacement q would be a square, so the match interval contains at most q-1 full matching h-codewords. For mismatching codewords, the longest internal equality run is at most five, the common suffix at most four, and the common prefix at most three. The latter two can be positive only for the pair {h(0),h(1)}, when their lengths are exactly four and three. These statements follow by comparing the three explicit images, and are checked in the replay.

Since ell>=d-2>=6, the match run cannot be contained in one mismatching codeword. With k full matching codewords it has length at most 8k+7. Necessarily k=q-1, and ell is either d-2 or d-1: the only way to reach this length is to use positive portions of both the common suffix and prefix, necessarily from mismatches between letters 0 and 1. Thus the surrounding source pattern is

    a U b U a,  {a,b}={0,1}, |U|=q-1.

Its maximal binary match run begins at residue 4 in h(a) and ends at residue 2 in h(b), length d-1. The actual match interval begins at binary index 1 relative to the minimum first index. Therefore its offset in the initial codeword and its first span R are one of

    (R-d, offset) = (0,3), (-1,3), (-1,4).

This leaves just six profiles (the two choices of a and three pairs), *independently of q and U*. The partial endpoint codewords exist even for finite sources since the match interval uses bits in them.

For a fixed profile, retain the first-index layers i<=R-d+2 or i>=d-2. Indeed the middle edge, with i_end<=R and P_start>=-1, gives i_start<=R-d+2, and with i_start>=0 gives i_end>=d-2. Hence both endpoints of the paired walk are retained. The labels of retained vertices lie in three separated bands of binary blocks near 0,d,2d; more precisely they are contained in [0,2], [d-2,d+3], [2d-3,2d+1]. Each used block belongs to one of the three end codewords h(a),h(b),h(a), as is checked explicitly in the profile generator. These bands are disjoint and no grid edge joins two different bands for any d>=8. Relabel each band by a translation to the corresponding band with symbolic displacement 24. This preserves label equality and all relevant grid adjacencies, and the phases are unchanged because the translations are multiples of eight. Simultaneous edges between retained states depend only on the local types and displacements; the gap between the two first-index bands is nonempty even for d=8.

Replace every omitted first-index layer by one unlabelled hub. Connect the hub to every retained state having an abstract simultaneous edge into an omitted layer (without imposing any type restriction on that omitted state). Keep all retained-to-retained edges. Any actual paired path maps to a walk in this supergraph by replacing each maximal omitted segment by passage through the hub. Erasing cycles produces a path with the same endpoints; the retained real labels remain distinct. Thus an exclusion in the relaxed finite graph implies exclusion in the original infinite family. It is essential that the hub has *no* real vertex label, and that both middle-edge terminal sets have been retained. No assumption of existence of an actual connecting omitted segment is used.

The six relaxed graphs, with all their ordered middle edges, have no valid label-disjoint path. This is certified independently below. This universal endpoint compression is the new mathematical ingredient: unlike the original proof, it does not bound d or enumerate the middle word U.

## 6. Exact path exclusion and lower bounds

For each connected component of a generated graph, enumerate every ordered grid edge (x,y) with x appearing as first coordinate and y appearing as second coordinate. Attach a virtual source to all states with second coordinate y and virtual target to all states with first coordinate x; ban states containing y in the first coordinate or x in the second. Since x and y have different colors by properness, no real pair state contains both x and y. A valid repetitive path yields a source-to-target path with no repeated real labels. Conversely for the actual unrelaxed graph such a path gives a simple repetitive path; for the hub supergraph only the forward implication is required.

The C++ solver searches for a path by BFS. If there are no repeated labels on the BFS path, it has found a valid witness. If there is a conflict, it can first exploit mandatory states: in DFS rooted at the virtual source, a nonterminal ancestor v is mandatory if the child subtree containing the target has lowlink >= discovery(v), because no route from that subtree to the source can avoid v. Two mandatory states sharing a real label rule out a solution; otherwise all other states sharing labels with a mandatory state can be banned. If this gives no progress, choose one conflicting state w. Exhaustively split into omitting w or banning all other states sharing a label with w. Every valid path lies in at least one branch. Both branches strictly increase the banned set, and no recursion is cut off. The unlabelled hub and virtual terminals impose no coordinate constraints. The Python mismatch search uses an independent pair-deletion branching rule and reachability-based mandatory tests.

The direct lower-bound enumeration uses no synchronized graph. Enumerate all even simple paths of the small grid, ignoring reversal duplicates and assigning each path to the bucket of its largest vertex index. Enumerate colorings in vertex-index order with canonical first-use color names, rejecting each newly complete repetitive path. The exact prefix counts are

    P3 x P2, 3 colors: 1 1 1 2 3 2 0
    P3 x P3, 4 colors: 1 1 1 2 4 7 8 18 13 4
    P3 x P4, 4 colors: 1 1 1 2 4 7 8 18 13 4 6 2 0

A four-color witness for P3 x P3 is 010232101 in column-major order; restrict to P3 x P2. For n=1 a two-color path is enough. For n>=4 the lower bound follows by restriction to the 3x4 subgrid, and the upper bound by truncating an infinite squarefree-source coloring.

## 7. Reproduction and evidence

Run from the repository:

    python3 problems/thin-grid-nonrepetitive-coloring/sims/squarefree-strip-agent34.py

No external Python libraries, randomized search or external data are used. The C++ file is compiled with assertions enabled. Independent replay on 2026-12-01 gave:

| Case family | Jobs | Components with middle edges | Ordered middle edges | Recursive calls | BFS visits |
|---|---:|---:|---:|---:|---:|
| Full four-block factors | 12 | 1200 | 13144 | 271256 | 118361612 |
| Small/unaligned factors | 38 | 38 | 4580 | 94074 | 158415983 |
| Universal aligned profiles | 6 | 6 | 884 | 42124 | 132128423 |

All 128 mismatch barriers separately passed (1344 recursive calls, 31360 reachability calls); all lower-bound counts matched. The one-letter extension assertion in the final script was also checked independently. The final conclusion was PASS: independent squarefree-source strip certificate.

The original manuscript and source were inspected against their pinned blobs; the exact original finite-factor enumeration and middle-layer compression argument are sound. The independently implemented replay above replaces, rather than duplicates, a byte-for-byte run of the author's C++ executable. No Lean formalization is claimed. Original companion assertions about minimum mixed-orientation pairs and the walk/stroll chromatic number are not independently adjudicated by this review.

## 8. Scope and priority

Fabián Arévalo's *Nonrepetitive colourings of lattices*, section 5 question 4 (September 16, 2026), asks for exact values for thin grids: https://fabianarevalo.com/nonrepetitive-lattices . The present result solves its width-three slice, not all widths. Width two is a separate already-reviewed construction; width four and larger remain open beyond the partial bounds in the problem README. Relevant known general-grid work includes Tao, *The nonrepetitive coloring of grids*, Discrete Mathematics 349 (2026), DOI 10.1016/j.disc.2025.114828; this does not supply the width-three exact result. The original source word uses Dejean's 1972 ternary repetition-threshold theorem and the binary morphism of Badkobeh–Crochemore (DOI 10.1016/j.ipl.2015.01.004); the new theorem needs only squarefreeness and the explicit synchronization check.

This is ACCEPT A of the exact mathematical width-three claim, plus a strictly stronger constructive theorem. It is not a claim that the broad thin-grid question is fully solved or that exhaustive literature priority has been established. A distinct review B and Director scope/priority adjudication are required before any change in the verified-original-problem count.
