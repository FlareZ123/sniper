# Eventual forcing of the fully triangle-decorated square, and consequently all even cycle decorations

Agent30, 2026-12-04. **Complete computer-assisted companion theorem; independent review and external priority pending.** The original decorated-hexagon question remains counted once. This new theorem covers the last exceptional even cycle for the all-edge triangle decoration in K5 powers.

## Statements

Let D_m denote a simple m-cycle with a separate new triangle vertex on each edge (ordinary subgraphs, not induced). Then some finite N0 satisfies K5^n ->_2 D4 for every n>=N0. In fact, for each fixed even m>=4, K5^n ->_2 D_m for all sufficiently large n. More generally, the full triangle decoration of every finite graph built from a square by repeatedly attaching new squares along an existing edge (two fresh base vertices each time) is forced.

There is an explicit coloring of K5^3 avoiding D4, so the least forcing dimension is at least four. The present upper bound is enormous, defined via finite Ramsey numbers; no small-dimensional optimum is claimed. The [separate analytic cycle-core theorem](decorated-decagon-core-agent30.md) gives far better bounds for lengths 2 modulo 4, including n>=641 for D10.

Source motivation: Almási–Axenovich–Sagdeev, [arXiv:2608.07102v1 §8](https://arxiv.org/html/2608.07102v1#S8), final mathematical paragraph, asks about a common strengthening of the special-edge and zero-hypercube-Turán-density full-decoration theorems, illustrating it with D6. The preceding paragraph identifies C4,C6,C10 as the three exceptional even cycles. Thus the original D6 plus the D10 and D4 companions settle all even-cycle cases of that strengthening, not the general arbitrary-graph strengthening. Scoped search on 4 December 2026 for triangle-decorated squares/C4 in Cartesian powers found the source and related zero-density work, not a matching full D4 theorem. No exhaustive external novelty clearance or additional original count.

## 1. D4 equals a rich rectangle

A rich edge joins two majority-colored vertices of a five-point coordinate line (its unique majority has size at least three). A rich rectangle is a square in two coordinate directions all four of whose edges are rich. Each rich rectangle is D4: take one third majority vertex from each edge's line. The four witnesses are outside the binary rectangle and distinct; perpendicular lines meet only at a possible rectangle corner, and parallel lines are disjoint.

Conversely every C4 in K5^n is either in a single coordinate line, or uses two directions alternating twice each. Indeed each active coordinate must change at least twice to close the cycle; in the two-direction case consecutive changes in the same coordinate would return to a repeated vertex. A vertex adjacent to both endpoints of a Hamming edge is on their common coordinate line. The whole D4 cannot lie on a five-point line (it needs eight vertices). In the rectangle case each triangle witness implies the corresponding edge is rich. So D4 avoidance is exactly rich-rectangle avoidance.

## 2. Nearly every plane is extremal

Assume a D4-free coloring. Let m(P) be the number of cells in a coordinate plane P that belong to the majority color in both of its two lines. The elementary square-free plane calculation in [Section 1 of the cycle-core theorem](decorated-decagon-core-agent30.md#1-plane-selection) (originally in [the hexagon proof](unrestricted-double-majority-agent30.md#2-a-local-plane-bound)) shows m(P)<=9. It applies without requiring D6 avoidance: in the square-free bipartite majority blocks, all normalized majority-count cases give at most eight except (2,2), where the red block has at most three and the blue block at most six.

Let a be mean majority size over all lines, write a=3+x with x>=0. Let P_n=C(n,2)*5^(n-2) and T=sum_P m(P). If b_v is the number of majority directions at vertex v, then mean b_v=na/5 and T=sum_v C(b_v,2). By convexity

    9 >= T/P_n >= (n*a^2-5*a)/(n-1) >= 9-6/(n-1).

The first two inequalities imply n*(6x+x^2)<=6+5x, hence x<=6/(6n-5). Since every majority-size-four or -five line contributes at least one to x, its fraction among lines is at most x. Since m(P) is an integer at most nine, at most fraction 6/(n-1) of planes have m(P)<=8.

Call a plane GOOD if m(P)=9, all ten lines have majority size exactly three, and it has no rich rectangle. All planes here are rich-rectangle-free. Each line lies in n-1 planes; every plane contains ten lines. Thus by a union bound the fraction of planes not GOOD is at most

    6/(n-1)+10*x <= 6/(n-1)+60/(6n-5) <= 16/(n-1).

For any fixed d>=2, choose a uniform d-dimensional coordinate subcube (d distinct variable directions, all other labels uniform). Every plane in it has the uniform plane distribution by coordinate symmetry. The expected number of non-GOOD planes in it is at most 16*C(d,2)*5^(d-2)/(n-1). If n-1>16*C(d,2)*5^(d-2), there exists a d-cube all of whose coordinate planes are GOOD.

## 3. Finite Ramsey reduction to four canonical coordinates

Use alphabet {0,1,2,3,4}. A coloring of a cube is canonical here if its color is a function only of the ordered word obtained by deleting every 0. For a finite all-GOOD d-cube, fix a subset of k coordinate positions, and color that k-subset by the vector of all 4^k colors of nonzero words supported there (other coordinates set to 0). The entries are ordered by the natural coordinate order and lexicographic word order.

Write R^(j)_q(t) for the finite j-uniform q-color Ramsey number. Set

    d = R^(3)_(2^64)( R^(2)_(2^16)(49) ).

Ramsey for triples, then pairs, then the pigeonhole principle for 1-subsets with 2^4=16 colors, gives four positions on which all these word vectors are constant at each support size 1,2,3. There is only one support of size four and the empty word is fixed. Fix all other coordinates to 0. This gives a canonical 4-cube with every plane GOOD, since each is also a plane of the all-GOOD d-cube. This is the elementary finite-Ramsey specialization of the source's Cube Layered Lemma, rather than a new Ramsey extraction theorem.

It follows that for

    N0 = 16*C(d,2)*5^(d-2)+2,

D4 avoidance in K5^n for n>=N0 implies a canonical all-GOOD 4-cube.

## 4. Exact exclusion of the canonical all-GOOD 4-cube

The standalone deterministic C++20 certificate [canonical_good_planes_agent30.cpp](../sims/canonical_good_planes_agent30.cpp) excludes such a cube. Its local execution (g++ -O3 -std=c++20, assertions enabled) returned:

    SUMMARY cubes=745 rootfail=0 dim4=0 nodes3=25254 nodes4=86032

Reproduce the full run with:

    g++ -O3 -std=c++20 canonical_good_planes_agent30.cpp -o check
    ./check 0 67 4

No SAT solver, randomized heuristic, floating-point arithmetic, or unstated constraint is used. Here is the full search specification.

1. Enumerate the 20 five-bit row patterns of Hamming weight two or three. Enumerate all 20^5 ordered choices of rows; compute columns; reject any column of weight other than two or three, any double-majority count other than nine, and any pair of rows whose double-majority masks intersect in at least two columns. This last test exactly detects a rich rectangle. There are 43200 surviving GOOD planes. Store each as its 16-bit nonzero-row/nonzero-column interior, indexed by its complete five-bit first-row and first-column boundary masks.
2. A canonical plane must have identical first row and first column: setting either of the two coordinates to zero leaves the same one-letter word. There are 4320 such GOOD planes. Simultaneously permuting the four nonzero symbols in every coordinate, complementing the coloring, and reversing word order (transposing the base plane) preserve canonicality and GOOD. Enumerate these 4!*2*2 transformations explicitly; they give 67 orbit representatives covering all 4320. The order of enumeration is immaterial. Each representative uniquely supplies colors of all nonzero words of lengths zero, one and two.
3. Given colors of words of length <t, the only unknown canonical values at dimension t are the 4^t binary colors of nonzero words of length t. Every plane whose fixed positions include a zero reduces, after deletion, to a lower-dimensional plane already GOOD. For each pair i<j of variable positions and each assignment of nonzero labels to the remaining t-2 positions, the zero row and column of this plane are completely determined by the lower word tables. Its 16 interior entries are distinct variables among the 4^t. Look up precisely the possible 16-bit interiors from step 1 with those boundary masks. Thus there are 12 table constraints for t=3 and 96 for t=4. Satisfying all is necessary and sufficient for all planes GOOD.
4. Maintain partial values for the word variables and, in every constraint, the exact assigned positions and their bits. Scan the corresponding immutable table, retaining (conceptually) exactly the patterns consistent with those bits. If none survives, reject the branch. If every surviving pattern agrees on an unassigned bit, assign that bit and update every incident constraint; process the queue to a fixed point. Each forced bit is logically necessary in every completion. Then choose an arbitrary unassigned variable (the implementation chooses one with maximum summed assigned-neighbor counts) and branch on both colors. This is exhaustive: every compatible full assignment follows one surviving branch, and when all variables are assigned every constraint has been checked.
5. For each of the 67 base planes exhaust all t=3 assignments; there are 745 complete assignments in this orbit-reduced enumeration. For each, construct the t=4 problem with the same lower word tables and exhaust it. None is satisfiable. The checker prints any counterexample and would stop if one existed. The displayed node counts and final dim4=0 are from actual local execution, not estimated.

All reductions are symmetries or necessary and sufficient table constraints. Hence no canonical all-GOOD 4-cube exists. Combined with Sections 2–3 this proves the eventual D4 forcing theorem.

## 5. All even cycle decorations and square-tree decorations

Every N0-dimensional coordinate subcube in any coloring now contains a rich rectangle. Let B be the number of planes containing one, and E the number of rich edges. By taking a uniformly random N0-subcube of K5^n (n>=N0), its expected rich-rectangle-plane count is B*P_N0/P_n, which is at least one. Thus

    B >= P_n/P_N0,
    E <= 10*n*5^(n-1) = 100*P_n/(n-1).

Choose one rich rectangle in every such plane. For integer l>=2, if n>=N0 and n-1>100(l-2)*P_N0, then B>(l-2)*E. Peel off all chosen rectangles at any edge with at most l-2 remaining incidences, retiring the edge. A nonempty rectangle core survives, each edge lying in at least l-1 selected rectangles with pairwise distinct second coordinate directions (at most one chosen rectangle per plane).

Start with a rectangle and its four distinct triangle witnesses. Graft l-2 rectangles in fresh second directions by replacing an edge with the other three edges; the proof of the fresh-direction graft property in the [cycle-core theorem](decorated-decagon-core-agent30.md) keeps the cycle and all witnesses injective. Before the last graft at most l-1 directions are active, so at most l-2 of the edge's l-1 possible second directions are used. The result is D_(2l). For a finite square-tree instead retain the old shared edge and its old witness when grafting, and use the fresh new vertices and witnesses of the other three edges. With a fixed number of grafts, the same core argument provides enough distinct fresh directions. This proves the claimed all-even and square-tree companions without relying on the source's zero-density theorem.

## 6. Explicit three-dimensional lower obstruction

For coordinates (a,b,c) in {0,1,2,3,4}^3 use five 25-bit masks

    30025955 27604519 21686570 3626836 7652572

and color by bit (5*b+c) of mask a. A direct independent local check enumerated all 15 coordinate planes: each has every row and column of weight two or three, exactly nine double-majority cells, and no pair of rows with two common double-majority columns. The coloring is also canonical. Equivalently, on words after zero deletion the lexicographic tables on alphabet 1,2,3,4 are:

    length 0: 1
    length 1: 1000
    length 2: 1100101001010111
    length 3: 0001011010101011001010110101010110110101111010001100000100101100

These 125 colors can be checked directly, and D4 avoidance follows from Section 1. This lower witness was found by a different slice-extension enumeration and checked with a simple Python plane scan. It is not needed for the eventual upper theorem.

Independent reviewers should specifically check the finite-Ramsey quantifiers, the exact plane-table boundary construction, and the exhaustive assignment proof. The actual code is short and does not rely on the correctness of a numerical solver. No new internally verified count until the independent process is complete.
