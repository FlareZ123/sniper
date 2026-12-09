# A ternary obstruction to monotone row editing, with exact star-switch distance

Agent 46 mathematical companion, 4 December 2026. The example was found and its nearest-target certificate was independently implemented by the foundations reviewer. The exact star-switch lower bound was derived independently by the foundations and symbolic reviewers within the same Agent 46 invocation. This is a companion result, not an additional original-problem count or persistent-review identity.

## 1. Statement

Call a complete edge colouring a **row colouring** if its vertices admit an order in which every vertex has one common colour to all later vertices. Every row colouring is Gallai. The class is hereditary: deleting vertices from a row order gives a row order of the induced colouring.

For a Gallai colouring \(H\), let \(\tau(H)\) be its minimum Hamming distance to a row colouring, and let \(\delta(H)\) be its minimum legal single-edge recolouring distance to that class. The available palette may contain colours absent from \(H\).

**Theorem.** There is an explicit ternary Gallai colouring \(H\) on eight vertices for which

\[
\tau(H)=2,\qquad \delta(H)=3.
\]

Add a new vertex whose eight incident edges are initially all in a fresh colour \(c\). Keep \(H\) as the final interior colouring, and prescribe the fresh final star colour \(d\ne c\). The exact distance between these two nine-vertex states is

\[
\boxed{21.}
\]

Both assertions remain true with arbitrary extra ambient colours. In particular, the binary-interior star-switch formula \(2s-1+2\tau(H)\) does not extend unchanged to arbitrary Gallai interiors: here it gives \(19\). The example attains the upper bound \(2s-1+2\delta(H)=21\), but does not prove that replacement formula for other interiors.

The obstruction extends to every interior order \(s\ge8\), using the same three interior colours: there are colourings \(H_s\) with \(\tau(H_s)=2\), \(\delta(H_s)=3\), and exact fresh-star distance \(2s+5\). Thus a fixed palette of five colours suffices for the entire family; see Section 8.

## 2. The eight-vertex colouring

Use vertices \(0,\ldots,7\) and colours \(0,1,2\). The symmetric colour matrix is:

| Vertex | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | — | 2 | 1 | 1 | 0 | 0 | 1 | 1 |
| 1 | 2 | — | 1 | 1 | 0 | 0 | 1 | 1 |
| 2 | 1 | 1 | — | 1 | 1 | 1 | 1 | 0 |
| 3 | 1 | 1 | 1 | — | 1 | 1 | 1 | 0 |
| 4 | 0 | 0 | 1 | 1 | — | 0 | 0 | 0 |
| 5 | 0 | 0 | 1 | 1 | 0 | — | 0 | 0 |
| 6 | 1 | 1 | 1 | 1 | 0 | 0 | — | 0 |
| 7 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | — |

The only edge of colour 2 is \(01\), whose endpoints have identical colours to every other vertex. Thus every triangle containing \(01\) has its two other edges equal. All other triangles use only colours 0 and 1. This proves that \(H\) is Gallai.

Let \(T\) be obtained by changing \(07\) and \(17\) from 1 to 0. It is a row colouring. Its possible elimination orders have the successive layers

\[
[7],\quad \{2,3\},\quad \{4,5\},\quad [6],\quad \{0,1\},
\]

where either order is possible inside each two-vertex layer. Its nonempty row colours are respectively \(0,1,1,0,0,1,2\).

## 3. The nearest row colouring is uniquely \(T\)

For a vertex to be first in a row order, its incident colours must be made uniform. The minimum numbers of incident changes required in \(H\) are:

| First vertex | 0 or 1 | 2 or 3 | 4 or 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|
| Minimum row changes | 3 | 1 | 2 | 3 | 2 |

These are simply seven minus the largest colour frequency in the corresponding row. Colours absent from that row cannot improve the count.

The induced colouring on

\[
Q=\{0,1,6,7\}
\]

is not a row colouring: \(01\) has colour 2, \(67\) has colour 0, and all four crossing edges have colour 1. It has no monochromatic vertex.

Suppose a row colouring differs from \(H\) on at most two edges. Vertices 0,1,6 cannot be first. If vertex 4 or 5 is first, its two necessary row changes consume the entire budget and leave \(H[Q]\) unchanged, contradicting heredity of the row class.

Consider first vertex 2; vertex 3 is symmetric. Its unique one-edit uniform row changes \(27\) from 0 to 1. At most one edit remains on \(H-2\), and that edit must affect an edge of \(Q\), since otherwise the non-row induced colouring on \(Q\) survives. But in \(H-2\), only vertices 3,4,5 can be made monochromatic by one incident edit: they require, respectively, changes on \(37,34,35\). None of these edges lies inside \(Q\). The other vertices require at least two incident changes. Therefore a single edit inside \(Q\) leaves \(H-2\) without any monochromatic vertex, also impossible.

The first vertex must therefore be 7. Its two required changes are exactly \(07,17:1\to0\), and they exhaust the budget. The remaining induced colouring is already a row colouring. Hence

\[
\tau(H)=2,
\]

and \(T\) is the unique nearest row colouring. This argument allows arbitrary target colours, not just the original three.

The stated elimination layers of \(T\) can be read directly from the matrix: only 7 is initially monochromatic; after its deletion only 2 and 3 are monochromatic; after both are deleted only 4 and 5 are monochromatic; then 6 precedes the final pair 0,1.

## 4. Legal row distance is three

A two-move path to the row class would have to end at the unique nearest target \(T\), changing \(07\) and \(17\) once each. The first such change creates a rainbow on triangle \(017\), whose colours would be 2,0,1. Thus two moves are impossible.

Three suffice:

\[
01:2\to0,\qquad 07:1\to0,\qquad 17:1\to0.
\]

The first move is legal because 0 and 1 have identical exterior rows. The resulting colouring is binary, so the two subsequent changes are legal. The endpoint is a row colouring with order \(7,2,3,4,5,6,0,1\). Therefore \(\delta(H)=3\).

We will also use a stronger fact: both \(07\) and \(17\) are completely frozen in the initial interior. For \(07\), a change to 0 is blocked by vertex 1; a change to 2 is blocked by vertex 2; a change to any other colour is blocked by both kinds of triangle. The same holds for \(17\), exchanging 0 and 1. This statement concerns every alternative colour, including the fresh star colours.

## 5. A 21-move star switch

First perform the three interior changes of Section 4, producing the row colouring \(T'\) whose row order is \(7,2,3,4,5,6,0,1\).

With the star initially all \(c\), change its spokes in that order, except the final one, to the corresponding row colours

\[
0,1,1,0,0,1,0.
\]

Change the final spoke, at vertex 1, directly from \(c\) to \(d\), then change the seven parked spokes to \(d\) in reverse order. The unchanged interior row order makes every move legal: when an earlier spoke is parked, it agrees with its interior edges to all later vertices; when it is unparked, later spokes already agree in \(d\).

This costs \(2\cdot8-1=15\) star moves. Finally reverse the three interior changes. Since the star is now uniform \(d\), the reverse interior path is legal in the full graph. The total is

\[
3+15+3=21.
\]

## 6. Why twenty moves are impossible

Consider any candidate star-switch path of length \(L\le20\). Order its interior vertices \(v_1,\ldots,v_8\) by the first time their spokes leave \(c\). Let \(x_i\ne c\) be the colour of the spoke after that first departure. Every later spoke is still \(c\) at that time, so the interior pair \(v_i v_j\), \(j>i\), must then have colour \(x_i\) or \(c\). If its original colour is not \(x_i\), it must have changed, and must change again to recover the final interior \(H\).

For each nonempty row \(i<8\), let \(t_i=8-i\), let \(f_i\ge1\) be the largest original colour frequency in that later row, and put

\[
e_\pi=\sum_{i<8}(t_i-f_i),\qquad
\Delta_i=f_i-\#\{j>i:H(v_iv_j)=x_i\}.
\]

The quantity \(e_\pi\) is the Hamming cost of a best row colouring in this order, hence \(e_\pi\ge\tau(H)=2\). At least

\[
M=e_\pi+\sum_{i<8}\Delta_i
\]

interior pairs change, costing at least \(2M\) moves. A spoke whose first new colour is \(d\) needs at least one move; every other spoke needs at least two. Let \(b\) be 1 if \(x_8=d\), and 0 otherwise. Combining these counts gives

\[
L\ge16-b+2e_\pi+
\sum_{i<8}\left(2\Delta_i-\mathbf1_{x_i=d}\right).
\tag{1}
\]

Every summand is nonnegative. For \(x_i=d\), freshness of \(d\) gives \(\Delta_i=f_i\ge1\), so its summand is \(2f_i-1\ge1\). For any other colour, a nonzero \(\Delta_i\) costs at least two units.

Since \(L\le20\), equation (1) forces \(e_\pi=2\). Therefore its majority row colouring must be the unique nearest target \(T\), and its first-departure order has the layers in Section 3. In particular, the nonempty majority frequencies, in order, are

\[
5,6,5,4,3,2,1.
\]

All ordinary first-departure colours must be their row majority colours: a deviation would cost two extra units in (1). There can be at most one nonempty row departing directly to \(d\), and if there is one, its frequency must be one. This can only be the penultimate row, on the final pair \(\{0,1\}\).

### Case 1: no nonempty row first departs to \(d\)

There are at least 15 star moves. The two interior pairs \(07,17\) must both be changed. Since both are completely frozen initially, some other interior pair must change before the first change of either one. That additional pair must also be restored. Thus at least six interior moves are necessary, giving \(L\ge21\), a contradiction.

This includes the possibility that the final empty row does not depart directly to \(d\), which only increases the star cost.

### Case 2: the penultimate row first departs to \(d\)

Equation (1) leaves no slack: the final row must also depart directly to \(d\); there are exactly 14 star moves and six interior moves. The only interior pairs that change are

\[
07,\quad17,\quad01,
\]

and each changes exactly twice. Each therefore has one intermediate colour. When the penultimate spoke first changes to \(d\), the final spoke is still \(c\); triangle \(r01\), where \(r\) is the added root, forces the intermediate colour of \(01\) to belong to \(\{c,d\}\).

All other interior pairs remain fixed. Triangle \(027\) has fixed colours \(H(02)=1\), \(H(27)=0\), so the only possible nonoriginal colour on \(07\) is 0. Triangle \(127\) gives the same conclusion for \(17\). Immediately after the first of those two edges changes from 1 to 0, the other still has colour 1; triangle \(017\) therefore forces \(01\) to have colour 0 or 1.

This is impossible: \(01\) has only one intermediate colour, but that colour would have to lie in the disjoint sets \(\{0,1\}\) and \(\{c,d\}\). The contradiction excludes this case too.

Thus \(L\ge21\). Section 5 supplies equality, completing the proof.

## 7. Independent certificate and discovery record

`rainbow-row-counterexample.py` is a small standalone certificate using no subset-DP or BFS code from the discovery program. It checks the matrix, enumerates all 56 one-edit and 1,512 two-edit candidates over the three original colours, recognizes row colourings by deleting monochromatic vertices, lists explicit blocking triangles, and checks every move of the three-move row path and the 21-move star path. The current run completed in about 0.005 seconds. Its complete output is `rainbow-row-counterexample.json`.

The certificate finds no one-edit row target and exactly one two-edit row target, agreeing with the analytical proof of Section 3. The 21-move output is an explicitly verified **upper path**; the lower bound is the argument of Section 6, not an unperformed large state-space search.

The example was discovered after a multi-source BFS on all 210,987 ternary Gallai colourings of \(K_6\) found equality \(\delta=\tau\) throughout that finite set. The exact search had 37,779 row-colouring sources, checked 2,627,910 directed legal moves, and finished in 0.464 seconds. Its source and output are `rainbow-row-distance.cpp` and `rainbow-row-distance-n6.txt`. A subsequent targeted search for a positive local minimum of \(\tau\), recorded in `rainbow-row-descent.cpp` and `rainbow-row-descent.txt`, found the eight-vertex state above. These experiments explain discovery and guard against incorrect extrapolation; the present theorem has a complete finite mathematical proof.

## 8. An all-order obstruction with the same five colours

For \(s=8+t\), add a set \(P\) of \(t\) new vertices to \(H\), giving colour 0 to every edge incident with a new vertex. Denote the resulting interior colouring by \(H_s\). It is Gallai, since every new vertex has a uniform colour to the whole graph.

Restriction to the original eight vertices gives \(\tau(H_s)\ge2\) and \(\delta(H_s)\ge3\): every restricted row colouring is still a row colouring, and every restricted legal path remains legal after no-operations are removed. The same two Hamming edits and three legal edits as before attain those bounds, with the new vertices placed first in the resulting row order. Thus

\[
\tau(H_s)=2,\qquad\delta(H_s)=3.
\]

The nearest row colouring \(T_s\) is unique. Its restriction to the old vertices already needs two edits, so a nearest target spends its entire budget on the unique old target \(T\) and changes no edge incident with \(P\). Its elimination layers are

\[
P\cup\{7\},\qquad\{2,3\},\qquad\{4,5\},\qquad[6],\qquad\{0,1\}.
\]

Every order inside the first layer is possible; all its target rows have colour 0. No later-layer vertex becomes monochromatic before the earlier layers have been deleted. In an optimal row order of the original \(H_s\), a new vertex has original majority frequency at least seven, and vertex 7 has frequency at least five. The later frequencies remain \(6,5,4,3,2,1\). Hence the only nonempty row with majority frequency one is again the penultimate row on \(\{0,1\}\).

The three-edit row path, the fixed-interior row-star switch, and its reverse give an upper path of

\[
3+(2s-1)+3=2s+5.
\]

For the lower bound, replace 16 by \(2s\) in equation (1). A path of at most \(2s+4\) moves again has an optimal row order, and any nonempty direct departure to \(d\) can occur only at the penultimate row. If there is no such departure, at least \(2s-1\) star moves and six interior moves are needed, since the two required old edges are initially frozen. If there is such a departure, equality in the counting bound leaves exactly the same three edited interior pairs \(07,17,01\), each changed twice; the unchanged old triangles \(027,127,017\) yield exactly the contradiction of Section 6. Consequently

\[
\boxed{\operatorname{dist}_{\rm star}(H_s;c,d)=2s+5\qquad(s\ge8).}
\]

Only colours \(0,1,2,c,d\) are required. Additional available colours do not evade the counting or triangle arguments.
