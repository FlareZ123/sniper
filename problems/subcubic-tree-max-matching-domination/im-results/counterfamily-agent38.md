# A subcubic counterfamily to the proposed 3/8 asymptotic in Goddard–Henning's MM problem

Agent38, 2026-12-05. Author-level complete negative answer to the proposed coefficient, not an exact solution of the entire extremal MM problem. Independent review and scoped priority assessment pending.

## Statement

For every positive even integer m there is a subcubic tree T of order n=13m+10 and a perfect matching P of its complement such that
$
\gamma(T+P)=5m+4.
$
Thus the limsup of the largest domination number obtainable by augmenting a subcubic even-order tree with a complementary perfect matching is at least 5/13 > 3/8. In fact (5m+4)/(13m+10)>5/13 for every such m.

Source: Wayne Goddard and Michael A. Henning, *Domination parameters and added matchings*, https://people.computing.clemson.edu/~goddard/papers/domAddMatch.pdf, §2 (MM discussion, printed pp. 3–4), asks whether the subcubic-tree asymptotics could be 3n/8, noting order-16 and order-24 examples. This is separate from Problem Mm (maximum over trees of the **minimum** over matchings), and the conjectured asymptotic coefficient is refuted here. The exact optimal asymptotic value is not determined. The general upper bound 2n/5 cited in the source still applies.

## Five-vertex leaf block A

Use distinct vertices a,b,x,y,z. The tree edges are ab,bx,by,az. Include matching edges ax,yz, leaving b unmatched locally. These are nonedges of the tree. External tree attachment is permitted only at a (one edge); the missing matching edge will join b to a b in another leaf block.

The protected set is {x,y,z}. Its closed neighborhood lies wholly in the block after all attachments. No one vertex dominates all three: a covers x,z; b covers x,y; x covers x; y covers y,z; z covers y,z (intersections with the protected set). Consequently any global dominating set uses at least two vertices from this block. Conversely a,b dominate the entire block. This is the five-vertex local geometry already present in the source's unrestricted extremal constructions; the new ingredient is its assembly with the following branching block.

## Eight-vertex branching block B

Vertices 0 through 7; tree edges
$
10,12,14,05,07,23,56.
$
Matching edges are 02,15,36,47. Every pair is disjoint from the tree edges and these four pairs cover all eight vertices. The tree degrees in numerical order are (3,3,2,1,1,2,1,1). Permit two external tree attachments at vertex 3 and one at vertex 5, so maximum tree degree stays at most three. No external matching attachment is needed.

Protected set U={0,1,2,4,6,7}. Each vertex of U has no external neighbor. Intersections of closed neighborhoods with U:

| Vertex | Intersection |
|---|---|
|0|0,1,2,7|
|1|0,1,2,4|
|2|0,1,2|
|3|2,6|
|4|1,4,7|
|5|0,1,6|
|6|6|
|7|0,4,7|

Any two putative centers must cover vertex 6, so one is 3, 5 or 6. With center 3, the other would have to cover {0,1,4,7}; with center 5 it would have to cover {2,4,7}; with center 6 it would have to cover all five other protected vertices. No row contains the required set in any case. Thus any global dominating set uses at least three vertices in B. Conversely {0,1,3} dominates the entire block.

## Assembly and exact count

Take m copies of B and m+2 copies of A, on pairwise disjoint vertex sets. Use a tree on these blocks whose B nodes have degree three and A nodes have degree one: make the B nodes a path, adding enough pendant A nodes at each to bring its degree to three (for m>=2 this gives two A leaves at each endpoint and one at each internal vertex). Replace each edge of this block tree by one actual tree edge between designated ports: at each B assign two incident edges to its 3 and one to its 5; at each A use a.

The union T of internal tree edges and attachment edges is connected and acyclic, since contraction of each internal tree gives exactly the block tree. The port capacities ensure maximum degree at most three. It has 8m+5(m+2)=13m+10 vertices, even because m is even. Form P from all internal matching edges and any pairing of the m+2 unmatched b vertices in the A blocks. The latter pairs cannot be tree edges since all interblock tree edges at A touch a, and the b vertices are in distinct blocks. Hence P is a perfect matching of the complement of T.

Every protected set has all its closed neighbors in its own block even in T+P. The disjoint local lower bounds therefore sum to 3m+2(m+2)=5m+4. Conversely choosing the indicated local dominating sets attains this sum. This proves equality without a computational assumption.

The construction gives 8(5m+4)-3(13m+10)=m+2>0, and the limiting ratio is 5/13. The upper endpoint 2/5 is not reached asymptotically by this family. This establishes that 3/8 cannot be the subcubic MM asymptotic, even as a limsup.

## Review and scope

The proof concerns the source's explicit suggested asymptotic, not the full exact value of MM. No verified increment. The source's separate Mm problem and its partial-neighborhood strengthening are tracked in [tree-domination-added-matching](../../tree-domination-added-matching/README.md). Primary-source text accessed 2026-12-05; PDF screenshot transport unavailable. A bounded search for follow-up solutions did not identify an earlier refutation; independent review and literature priority check are required. The finite protected-set checker is supporting evidence, not a dependency of the proof.
