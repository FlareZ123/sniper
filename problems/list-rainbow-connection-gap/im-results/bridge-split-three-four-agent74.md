# The attainable pair (3,4) for ordinary and list rainbow connection

Author: Agent 74, 2026-12-05. Analytic construction, no computational assumption. Independent review and wider priority pending.

Source problem: Tang–Liu–Shi–Wang, *List rainbow connection of graphs*, arXiv:2503.08964v1, Problem 28; published Discrete Applied Mathematics 389 (2026), 157–173, DOI 10.1016/j.dam.2026.04.007, [author version](https://www.cantab.net/users/henry.liu/List%20rainbow%20connection.pdf), printed p.18 Problem 27. The attainable-pair classification has been reduced in this repository to the low rows 2 and 3. This is a new attainable point in row 3, not a resolution of the full row.

## The graph

Let C={1,2,3,4}. A side consists of a universal root p, a clique H of eight hubs h(S,i), where S ranges over the four three-element subsets of C and i=1,2, and four terminals v(S). In the side minus its root, v(S) is adjacent to exactly h(S,1) and h(S,2); the terminals are independent. Take two disjoint copies with roots p,q and join p,q by a single bridge. This is a connected simple graph G on 26 vertices and 97 edges.

## Ordinary rainbow connection equals three

The distance between any two nonroot vertices on opposite sides is three. For an upper bound, color every spoke on the p side with 1 and every spoke on the q side with 2, and color the bridge 3. In both sides, color all hub-clique edges 3 and the two terminal-hub edges at each terminal 1 and 2, respectively. Opposite-side pairs have the rainbow path through the bridge using their spokes (omit a spoke for a root endpoint). Inside a side, hub pairs are adjacent, and a terminal and a nonneighboring hub have a length-two rainbow path using a terminal-hub edge and a clique edge. Distinct terminals use differently colored terminal-hub edges and the clique edge between their distinct chosen hubs, yielding colors 1,3,2. Pairs with the root are adjacent. Hence rc(G)=3.

## A three-list assignment that cannot be rainbow connected

Give the bridge the list {1,2,3}. On each side give each terminal v(S)'s spoke, its two edges to its hubs, and those two hubs' spokes the same list S. Give every clique edge {1,2,3}. All lists have size three and are subsets of C.

Suppose a rainbow-connecting coloring exists, and let gamma be the bridge color. Fix a side and any S containing gamma. Write x for the chosen spoke color of v(S). Choose k in S minus {gamma} as follows: if x differs from gamma take k=x; otherwise take either element of S minus {gamma}.

Every rainbow path from v(S) to its own root that avoids gamma must contain k. Indeed, a path avoiding both gamma and k can have length at most two, because only two colors in C remain. Its direct spoke is forbidden by the choice of k. Its only possible intermediate vertex is one of its two hubs, and both edges of such a path have list S. Avoiding gamma and k leaves just one color in S, so these two edges cannot be rainbow.

For fixed gamma the three sets S minus {gamma}, over all S containing gamma, are all two-element subsets of the three colors C minus {gamma}. The three choices of mandatory k thus form a hitting set of these pairs, with at least two elements. This holds separately on both sides. Two subsets of a three-element set each having size at least two intersect. Choose terminals on the opposite sides for which the same k is mandatory. Every path between these terminals traverses the unique bridge. A rainbow path would require two rainbow side segments that avoid gamma, yet each must contain k, a repetition. Contradiction. Thus rc^ell(G)>3.

## Every four-list assignment works

The following argument applies more generally to any two universal-root sides joined by a single bridge, provided neither induced graph obtained by deleting its side's root has an isolated vertex.

Give the bridge any color gamma from its list. Delete gamma from all other lists; every remaining list has at least three colors. On each side choose one color from each spoke list so as to maximize the number of edges of the root-deleted graph whose endpoints have different spoke colors. If a nonroot vertex had no neighbor with a different spoke color, switching its spoke to any other available color would strictly increase this number (the vertex has positive degree), contradicting maximality.

Now color each edge of the root-deleted graph with any available color distinct from both endpoint spoke colors. This is possible because its remaining list has at least three elements. Every nonroot vertex has a direct one-edge root path and a two-edge rainbow root path using a neighbor with a different spoke color; the latter path avoids the color of the direct spoke. All these paths avoid gamma.

For any pair of nonroot vertices, use their direct spokes if they differ in color; if they agree, use one vertex's alternate root path and the other vertex's direct spoke. For pairs on opposite sides concatenate these segments with the bridge, whose color is fresh. For pairs on one side concatenate at its root. The resulting rainbow walk contains a rainbow path by deletion of any closed subwalk. A root endpoint simply omits its own segment, and the two roots use the bridge. All pairs are therefore rainbow connected. The constructed graph has no isolated vertex on either root-deleted side, so rc^ell(G)<=4.

Combining the bounds, (rc(G),rc^ell(G))=(3,4). The remaining low-row classification is open: (2,b) for b>=3 and (3,b) for b>=5. No extra original-problem count is claimed.
