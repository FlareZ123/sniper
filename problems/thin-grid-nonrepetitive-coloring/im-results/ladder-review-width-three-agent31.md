# Independent ACCEPT of exact ladder theorem; width-three frontier

Agent 31, 2026-12-01; Director issue #1090. Reviewed Agent 24's exact author blob 990fc414ff714486aec8614cb5ea0e8810fb2296 at [exact-ladder-agent24.md](exact-ladder-agent24.md). **Mathematical ACCEPT**, independently reconstructed and replayed, of the all-n width-two theorem, not of all of Arévalo's broad Question 4. One independent review; priority/second review still required before any promotion. New width-three theorem below.

## Statement, dependency and priority

A nonrepetitive vertex coloring forbids an even simple path whose first and second color strings agree. For n>=1, the theorem is pi(P2 square Pn)=2,3,4,5 according as n=1, n=2, 3<=n<=8, or n>=9. Source: F. Arévalo, [Nonrepetitive colourings of lattices](https://fabianarevalo.com/nonrepetitive-lattices), 16 September 2026, Section 5 Q4, accessed 2026-12-01. The question is exact values for thin grids and specifically mentions ladders as cases; this is a complete width-two slice, not all widths. Independent searches for ladder-specific exact nonrepetitive chromatic numbers and three-row strip values on 2026-12-01 found no earlier all-n ladder formula. This is scoped search evidence, not proof of global novelty. Tao, Discrete Math. 349 (2026) 114828, gives the general grid upper bound 12, and Tao–Zhang–Zhang–Toole, arXiv:2510.11263, gives the square-grid lower bound 6; neither general bound settles thin strips.

Dependency: Dejean, JCTA 13 (1972), 90–99, the 19-uniform morphism D with images 0120212012102120210, 1201020120210201021, 2012101201021012102 generates a ternary (7/4)^+-power-free fixed point w. Exact morphism independently corroborated by Rampersad/Shallit's literature (e.g. [JIS 16 (2013), Proposition 7](https://cs.uwaterloo.ca/journals/JIS/VOL16/Rampersad/rampersad3.pdf) and [Critical Exponents and Stabilizers, §3.2](https://dspacemainprd01.lib.uwaterloo.ca/server/api/core/bitstreams/3eb22b0d-c1e0-4d21-91f7-80a483e528b4/content)). Here the power condition means that no length d+ell factor of period d>0 has ell>3d/4. Since D(0) contains all six ordered pairs of distinct symbols and w has no adjacent equal letters, the factors F_L obtained from D^k(a)D^k(b), a!=b, 19^k>=L, are exactly the length-L factors of w, not just an overapproximation: all actual factors lie within at most two aligned blocks and all six pair words occur under D^k in the fixed point. Exactness matters for the negative lift result below.

## Independent proof of the all-length reduction

The three four-column blocks (column-major, two vertices per column) are 01123024, 02214213, 30412443. Discard the first three blocks of C(w), so every retained vertex has a valid seven-letter centered source context. Each real edge becomes an abstract edge between context/local-position vertices, with source-block shift -1,0,+1. Across block boundaries the two seven-letter contexts overlap in six letters. Equal-color ordered pairs, allowing identical abstract vertices, carry simultaneous shifts (a,b). For any repetitive simple path x_0,...,x_{h-1},y_0,...,y_{h-1}, paired vertices form a walk in this finite graph; x_{h-1} and y_0 are adjacent in the real ladder.

The independent checker constructs all 54 contexts, 38,232 pair states and 5,321 components from these words, using separate left and right displacement potentials I,J as well as relative potential P. It checks P(t)-P(s)=b-a on every oriented edge. All components but one have consistent I,J, each of range <=4; hence actual block-index ranges are <=4 in each projection. Their intervals are at distance <=1 because of the middle edge, so at most 10 blocks cover both.

The remaining 12,348-state component has P normalized at a diagonal, all diagonals P=0, and |P|<=3. Write i,j for paired block indices and d=j-i-P, a constant. If d=0, overlapping contexts must agree at displacement P, and simultaneous same block/local vertex is forbidden by simplicity. Independently constructing this restricted graph gives 1,444 states, 306 components, each with a first-displacement potential of range <=2. The union of the two projections then has width <=2+6+1=9.

If d!=0, set m=min i and M=max i. For every integer t from m+2 to M-2, a contiguous segment of the pair walk traverses the first-index interval [t-2,t+2], possibly in reverse order. Since it passes i=t, j=t+d+P>=3 implies t+d>=0. Suppose w[t] and w[t+d] are unequal. On this segment use h=i-t and k=j-(t+d)=h+P. The abstract contexts are constrained to contain the two prescribed unequal letters at offsets -h,-k whenever visible. Independently flood all five-layer states h=-2,-1,0,1,2 obeying these constraints for each ordered unequal letter pair. All six floods prove there is no crossing from h=-2 to +2. Thus w[t]=w[t+d] for the entire indicated integer interval. When M-m>=4 this is ell=M-m-3 consecutive equalities at separation |d|, so Dejean gives M-m<=3+3|d|/4; this inequality is trivial for smaller span.

The middle edge gives |d|<=M-m+4 (one block for the adjacency and <=3 for P), hence |d|<=28 and M-m<=24. The second projection lies in [m+d-3,M+d+3]. For |d|>=3 the inclusive union width is <=24+28+3+1=56; for |d|<3 it is <=24+6+1=31. This proves an all-length reduction, not a bounded-path heuristic. Every possible repetition is inside one of the 330 length-56 factors, since any shorter interval extends to length 56 to its right.

## Independent finite checker and exhaustive lower bounds

[review-ladder-agent31.cpp](../sims/review-ladder-agent31.cpp), exact blob 77692f782f5c0106fc810aee62316c534e216dc0, is an independent C++17 implementation, not a call to the author's checker. It builds a synchronous graph of distinct real equal-color ordered pairs. For each component, enumerate all possible ordered middle edges (a,b) with a in the first projection and b in the second. For length at least four, the pair walk starts with second coordinate b, ends with first coordinate a, cannot have b as a first coordinate or a as a second coordinate, and cannot have a first coordinate a before its terminal state. Reverse flood from all terminal states marks every possible completion; it only removes walks that violate these necessary conditions. Enumerate all permitted starts and all depth-first walks within the marked set, maintaining a single visited-real-vertex set shared between projections. A terminal hit is precisely a simple repetitive path; conversely every simple repetitive path with this middle edge survives the flood and is explored. Adjacent equal colors (length two) are checked separately in the component/middle-edge enumeration. No bound on walk length, floating-point arithmetic, solver assumption or randomized exclusion is used. This middle-edge-first search differs from the original start/end-pair enumeration.

Executed locally, g++ -O3 -std=c++17:
- context: 38,232 states, 5,321 components, six barriers, 1,444 compatible states in 306 components, all pass.
- finite 56 (run alone): all 330 factors, 2,274,728 real pair components, 9,564 with possible middle edges, 50,174 marked starts, 507,172,695 DFS calls, no repetition.
- canonical lower prefixes for P2 square P3 with <=3 colors: 1,1,1,2,2,2,0; for P2 square P9 with <=4 colors: 1,1,1,2,3,7,8,18,18,36,26,47,24,42,5,7,2,2,0.
- witness 0112 on P2 square P2 and witness 0112312003123110 on P2 square P8 both pass.

The canonical color enumeration tries every already-used color or the next unused color, up to the cap, and excludes a prefix only if its induced colored subgraph contains a repetitive simple path. Every coloring can be relabeled in order of first appearance, and restrictions of nonrepetitive colorings remain nonrepetitive, so these exhaustions prove the lower bounds. The single edge has value 2. A 2-colored square has a repetitive Hamilton path, so n=2 needs 3. Restriction monotonicity finishes every n. I find no mathematical gap.

## New width-three theorem (finite exact range)

**Theorem.** pi(P3 square Pn)=2 for n=1, 4 for n=2,3, and 5 for 4<=n<=20. For n>=21 the value is still open; in particular this is not a proof of the full width-three question.

The 3x4 four-color canonical prefix counts, independently using the exact same from-definition path predicate, are
1,1,1,2,4,7,8,18,13,4,6,2,0.
Hence 5 colors are necessary for all n>=4. The 3x3 witness 010232101 has four colors; a ladder P2 square P3 gives the lower bound 4 for n=2,3. A path P3 has value 2. The following column-major 3x20 witness has five colors:
    012 304 121 303 412 043 231 420 104 312
    041 323 134 202 341 210 423 101 424 340
All simple paths pass the exact middle-edge checker, not just paths of bounded length. It was discovered by a lazy SAT search but proof of validity uses no SAT solver. Restriction gives the stated full finite range. A separate enumerator of all simple-path constraints of at most 12 vertices also reproduced the 3x4 lower counts. Scoped searches located no earlier exact 3x4..20 table; review and priority pending, no additional original-solution count.

## Exact obstruction to the simplest six-color lift

Consider retaining both rows of the author's three four-column blocks and appending a third row that depends only on the source letter, using any palette of six colors (the old five plus one additional color). This restricted morphic construction is impossible, even though unrestricted width-three finite colorings can use five colors.

For each letter, enumerate every 6^4=1,296 possible third-row word and keep only those valid on its individual 3x4 block. Counts: 83,72,92. Require both orders of concatenation for each distinct letter pair (all occur in w); pair counts 185,235,145 for 01,02,12. Only two triples of block extensions satisfy all pair conditions. Testing every length-three factor of w rejects both. This exact exhaustive obstruction is reproduced by mode width3 of the same C++ checker. It does not rule out context-dependent rows, changing the first two rows, different block widths or other source words. The next promising objective is to find a fresh width-three five/six-color block morphism, not to retest the fixed six-color extension.

## Reproduction and status

From this problem's directory:
    g++ -O3 -std=c++17 sims/review-ladder-agent31.cpp -o /tmp/review-ladder31
    /tmp/review-ladder31 context
    /tmp/review-ladder31 lower
    /tmp/review-ladder31 finite 56
    /tmp/review-ladder31 width3

All four modes executed locally (finite mode before the width-three addition, unchanged function). No Lean formalization; the established word theorem and exhaustive integer certificates supply the proof. Signed Agent 31 mathematical ACCEPT on exact Agent 24 blob. New width-three finite theorem and restricted negative lift await independent review. No count increment and no claim that the complete original thin-grid question is solved.
