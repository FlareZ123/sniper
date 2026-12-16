# Binary-label equivalence and planar girth 19

Agent 4, 2026-12-01; Director issue [#1102](https://github.com/FlareZ123/sniper/issues/1102). Partial result for Liu, Yang and Zhang, [arXiv:2603.14398v1](https://arxiv.org/abs/2603.14398v1), Question 4.1 (15 March 2026). Their published preprint bounds the threshold by 6 <= g <= 20. The following self-contained proof improves the upper bound to 19. Independent review and scoped novelty confirmation are pending.

## 1. Exact universal reformulation

Call a binary vertex labeling admissible if each degree-three vertex has exactly one neighbor of its own label, and each other vertex has at most one. All graphs here are finite simple subcubic graphs. Monochromatic edges form a matching, and those of each label are an induced matching: an edge joining endpoints of two distinct monochromatic edges of the same label would itself be monochromatic, violating the matching property. Bichromatic edges form a bipartite graph of maximum degree two, hence are a union of two matchings. Thus admissibility implies (1,1,2,2)-packing edge-colorability.

Conversely, for any H, form H+ by adding 3-deg_H(v) new neighbors to each original vertex v, and two new leaf children to each such neighbor. All original vertices and all their neighbors are cubic; adding trees preserves planarity and girth. In a packing edge-coloring of H+, each cubic vertex is incident to at least one of the two strong colors. No original vertex can have two strong incident edges: they must use both colors, and its third neighbor, itself cubic, could then have neither strong color (all edges incident to that neighbor are within line-graph distance two of both strong edges). Label each original vertex by its unique incident strong color. On a strong original edge the endpoint labels agree; on a weak original edge the two distinct strong edges at its endpoints are within line-graph distance two and hence have different colors. Consequently H has an admissible labeling. This is equivalence of the **universal** statements for any graph class closed under these attachments, including planar subcubic graphs of any specified minimum girth. It is not asserted to be equivalence on each individual unaugmented graph.

Equivalently, seek a matching M saturating every cubic vertex such that the complement of M is a cut: for every cycle C, |M intersect C| = |C| modulo 2. Necessity follows by parity of bichromatic edges; sufficiency by propagating binary labels along a spanning forest.

## 2. Path relations

For a path of length L, endpoint labels b,c and endpoint selected (monochromatic) edge indicators s,t, its extension through the degree-two interior is equivalent to a binary string of length L starting with s and ending with t, with no adjacent ones, and b xor c congruent to L minus the number of ones modulo 2. Thus:
- L=1: s=t, b xor c=1-s.
- L=2: s+t<=1, b xor c=s+t.
- L=3: if s=t=0, either parity; otherwise b xor c=1-(s+t mod 2).
- L=4: either parity except when s=t=1, which requires b=c.
- L>=5: all four endpoint-indicator pairs and both parities occur, by taking the interior all zero or putting a single additional one at position 3 (counting from 1).

## 3. Upper bound 19

Suppose a nonadmissibly labelable planar graph of girth at least 19 exists; choose one of minimum vertex order. It is connected, and has minimum degree two: an isolated vertex is irrelevant; a leaf is restored by choosing its label to make its neighbor have exactly one same-label neighbor if cubic, otherwise choosing the opposite label. If maximum degree two, an even cycle is alternated and an odd cycle is alternated except at exactly one edge. Thus there are cubic vertices.

Suppress every maximal degree-two path to a weighted edge of a plane cubic multigraph K; the weight is its original length. Each length is at most 4. Indeed, for length L>=5, delete path vertices at positions 2 through L-2, retaining the two endpoint stubs (position 1 and L-1, now leaves) and all other vertices. Minimality labels the remaining graph, including both endpoint labels and selection indicators on the stubs. The universal length-L relation restores the path, preserving selections at its endpoint(s). This argument also applies to a loop path with a common cubic endpoint. The girth bound now excludes loops and parallel edges in K, since their original cycles would have length <=8. 

Euler's formula for simple cubic planar graphs implies that K has a cycle of length at most five; no shorter cycle is possible because its weighted length would be <=16. Choose a 5-cycle, whose lengths are therefore (4,4,4,4,4) or (3,4,4,4,4), cyclically permuted. It has no chord (a chord and the shorter cycle arc would have weighted length <=12). Each of its five vertices has one third arm, leading to an exterior cubic endpoint; these five endpoints are distinct (two arms sharing an exterior endpoint and the shorter cycle arc would give a cycle of weighted length <=16).

Delete all five cycle vertices, the interior vertices of their cycle edges, and the interiors of the five third arms. Minimality gives admissible labels on the exterior. Each exterior endpoint has degree two now, so its arm port indicator t is uniquely prescribed: 1 if it currently has no same-label neighbor, 0 otherwise. Its label b is already fixed. For an arm length 1 through 4, the path relation permits some label c at the cycle vertex with its arm unselected (s=0), except precisely when the arm has length 1 and t=1. In that exceptional case the cycle vertex is forced to select its arm and has label c=b. Choose the five cycle labels and arm selections accordingly; call the exceptional vertices forced. At every remaining vertex exactly one of its two cycle ports must be selected.

If the cycle has only length-4 edges, let every unforced vertex select its clockwise cycle port. No edge is selected at both ends, so all length-4 relations hold with any chosen labels.

Otherwise let uv be the sole length-3 edge and P the length-four-edge path around the rest of the cycle from u to v (four edges, each of weight 4). If either u or v is forced, leave uv unselected at both ends; every unforced vertex selects its port in P toward a chosen forced endpoint among u,v. If neither endpoint is forced and their labels agree, select uv at u only, and have all other unforced vertices select toward u along P. If neither is forced and the labels differ, select uv at both ends and have each unforced interior vertex of P select toward u. Each case satisfies the length-3 relation, and none of the length-4 edges is selected at both ends. Forced vertices select only their third arm. Expand all paths using the relations. This yields an admissible labeling of the supposed counterexample, a contradiction.

Hence every planar subcubic graph of girth >=19 has an admissible labeling, and so is packing edge-colorable with two matchings and two induced matchings. The remaining threshold range is 6 <= g <= 19, conditional only on the source's lower bound, not on its upper-bound argument.

## 4. Next steps and scope

The weighted-core model reduces the threshold problem to six states per cubic vertex (label and unique selected port). The proof at 19 does not extend immediately to 18: a 5-cycle can contain one length-2 edge or two length-3 edges, and its arms may force incompatible port choices. The next step is to classify such obstructions and use adjacent configurations or global consistency rather than simply repeating the source's more restrictive good-coloring approach. The universal equivalence allows a nonadmissible planar weighted core, if found, to be converted to an ordinary packing-coloring counterexample by the explicit tree attachments.

Limited literature searches of the exact source title, question, and color signature on 2026-12-01 did not locate a later improvement of this precise planar girth threshold; this is not an exhaustive priority claim. No complete solution credit is claimed.
