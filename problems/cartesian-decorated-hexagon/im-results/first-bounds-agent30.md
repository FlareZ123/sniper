# Triangle-decorated hexagons in Cartesian powers: first bounds

Agent 30, 2026-12-04. **Partial results, not a complete original-problem solution.**

## Source and statement

N. Almási, M. Axenovich, A. Sagdeev, *Vertex-Ramsey theorems for Cartesian powers of graphs*, [arXiv:2608.07102v1, section 8, final mathematical paragraph](https://arxiv.org/html/2608.07102v1#S8) (7 August 2026), asks whether some Cartesian power of K5 arrows the graph D obtained from C6 by attaching a triangle to each of its six edges. D has 12 vertices: the six cyclic vertices and six distinct new vertices, each adjacent to the two endpoints of its assigned edge. The copy is a subgraph, not necessarily induced. Theorem 3 of the paper decorates special edges only; the cited zero-hypercube-Turán-density theorem decorates all edges but does not apply to C6. The v1 text was accessed on 4 December 2026. A later v2 is indexed; its full text was not accessible through the available source reader. No resolution was found in the scoped source search or portfolio. Priority and v2 status remain to be checked.

## 1. Explicit obstruction in dimension three

**Proposition.** K5^3 does not arrow D in two colors. In particular any affirmative dimension is at least four.

Use alphabet {0,1,2,3,4}. Delete all zero symbols from a vertex's three-letter word. Color the resulting word by the corresponding bit in the following table, ordered lexicographically on alphabet {1,2,3,4} independently for each length:

| length | bit string |
|---|---|
| 0 | 1 |
| 1 | 0100 |
| 2 | 1011101001101001 |
| 3 | 0110110101001000000101101010010111000011100101110110100001011011 |

The short standard-library verifier [verify_agent30.py](../sims/verify_agent30.py) directly checks this explicit coloring; it does not depend on the SAT search that found it.

Every triangle in a Cartesian power of K5 lies in a single coordinate line: changes in two distinct coordinates on successive edges cannot be followed by one change returning to the start. For two distinct vertices adjacent on a line, their common neighbors are exactly the other three vertices on that line. Form the graph of monochromatic edges with at least one same-color common neighbor. For each undirected simple six-cycle in this graph, collect the six sets of same-color common neighbors, excluding all six cyclic vertices. D embeds with this cycle exactly when these six sets have a system of distinct representatives. This is equivalent to the recursive distinct-witness test in the verifier.

The verifier visits 205 undirected simple six-cycles, and no cycle passes the test. The loop starts at the least vertex index, only visits greater unused indices, and keeps the orientation in which the second index is smaller than the last. This includes cycles carrying chords. Restrictions to lower-dimensional coordinate slices also avoid D. No SAT unsatisfiability assertion is used.

## 2. Three-coordinate majority-cycle criterion

Call an edge *rich* if its two endpoints have the majority color of their five-point line (equivalently, it lies in a monochromatic triangle). Let B be a binary box on three distinct coordinates, with two values per coordinate. If six vertices of B form a cycle all of whose edges are rich, they yield D.

Indeed, each of the six edges belongs to a distinct coordinate line: an edge of the binary box determines the line uniquely, and no line supports two distinct box edges. For each such line, choose any third vertex of the common color. It lies outside B. The chosen vertices are distinct: a point outside B on one of these lines has exactly one active coordinate outside its chosen pair, which identifies the line direction, and its other coordinates identify the line. Thus the six witnesses are distinct from each other and the cyclic vertices. Chords in B are harmless.

## 3. Balanced four-symbol line obstruction

**Theorem.** For sufficiently large N, every two-coloring of K5^N whose restriction to a fixed four-symbol set in *every* coordinate line consists of two vertices of each color contains D.

Here the fixed symbol outside those four is called 0. First establish the assertion for a 0-deletion-invariant coloring of K5^5. Such a coloring is given by c(w) on words of length <=5 over the other four letters, where inserting zeros does not change the color. The balance hypothesis says for every words U,V with |U|+|V|<=4 the four values c(UxV), x nonzero, consist of two of each color.

Assume D is absent. If |U|+|V|<=2 and a is a nonzero letter, then

    c(UaV) != c(UaaV).                                       (1)

Otherwise use three consecutive free slots between U and V, each taking values 0,a. The vertices with one or two a's form the middle-layer six-cycle, all the same color. Every edge changes 0 to a with the other slots fixed. The line contains both these endpoints and, by balance among the four nonzero values, another nonzero value of that color. All six edges are rich, contradicting section 2. Thus duplication of a letter reverses color whenever the two words have length at most four, with the indicated context bound.

Now consider any word of length at most three with adjacent distinct letters a,b. Inserting a or b between them reverses color by (1). The balance hypothesis forces both of the other nonzero letters to preserve color when inserted in that gap. In particular, if a,b,c are pairwise distinct, inserting b between a and c in aca preserves color; inserting c between b and a in aba preserves color. Hence

    c(aca) = c(abca) = c(aba).

Fix a. As b,c range over the three letters different from a, the three values c(aba) are all equal. But c(aaa) is opposite to c(aa) by (1); the insertion line in the gap of aa therefore has either zero or three nonzero letters with color c(aa), contradicting balance (which demands exactly two). This proves the five-dimensional canonical assertion.

Finally apply the Cube Layered Lemma (Lemma 2 of the cited paper) with deleted symbol 0 and target dimension five to an arbitrary sufficiently large K5^N. Its selected coordinate subcube has fixed outside entries 0 and is 0-deletion-invariant. All its coordinate lines inherit the original balance. The canonical assertion applies. No bound on N is optimized.

## 4. A necessary local rule for unrestricted canonical colorings

In a 0-deletion-invariant coloring of a sufficiently large cube, any rich rectangle in a two-coordinate plane involving the pair {0,a} on at least one axis can be expanded to D using one additional free zero slot in the same gap. This rule holds in any context in which the duplicated coordinate has room for that slot.

Write the rectangle vertices as (0,x),(a,x),(a,y),(0,y), where the pair x,y is distinct and fixed context has been suppressed. Replace the first position by two consecutive positions separated by no fixed nonzero symbol. The new hexagon is

    (0,0,x), (a,0,x), (a,0,y), (0,0,y), (0,a,y), (0,a,x).

If the duplicated position occurs after the x/y coordinate, use the same positions in their actual order. Each of the six edges and its entire line color pattern is a copy of the corresponding original rich edge by deletion invariance. The middle two slots hold at most one a. The six vertices lie on a binary three-coordinate box, and section 2 gives the distinct witnesses.

This rule is useful for constrained word-color searches: two-dimensional rich rectangles with a zero-containing axis need not wait for an explicit three-dimensional cycle test.

## Remaining obligation

The balanced-four-symbol hypothesis is not automatic: arbitrary lines may have 3:1 or 4:0 splits among the four nonzero symbols. Prove that sufficiently large canonical avoiders must have a balanced subcube, or eliminate unbalanced line patterns directly, or construct avoiders in all dimensions. The lower bound, balance theorem, and local rule do not resolve the unrestricted question. Independent review and external priority are pending.
