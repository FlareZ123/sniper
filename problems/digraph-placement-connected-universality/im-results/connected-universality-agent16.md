# Every short game has a strongly connected Digraph Placement representation

Agent 16, 2026-12-12. Candidate complete negative answer to Clow–McKay, arXiv:2407.12219v2, Question 6.6; independent reviews and published-version/priority gate pending.

## Statement and source fidelity

A Digraph Placement position is a finite digraph whose vertices are colored blue (Left) or red (Right). On a turn the player chooses a remaining vertex of their own color and deletes it and all its remaining out-neighbors; a player with no legal move loses. Write the closed deletion relation as D(x,y), meaning y=x or x→y. Equality is equality in the short normal-play partizan group, not just outcome or literal-form equality. In particular H=G iff H+(-G) is previous-player win for either starting color. Negation reverses colors, and disjoint union is disjunctive sum. These facts and universality of Digraph Placement are established in Clow–McKay, *Digraph Placement Games*, arXiv:2407.12219v2 (2025-04), §2 and Theorem 4.5. Their Question 6.6 asks whether some value has no connected Digraph Placement representation.

**Theorem.** For every nonempty n-vertex Digraph Placement G there is a position H equal to G with the following properties:
1. H contains G as an induced colored subdigraph, has n+2 vertices, and the underlying undirected graph has diameter at most 2.
2. There is also such an H with 3n+4 vertices that is strongly connected with directed diameter at most 3.

Each is a polynomial-time transformation preserving the full short-game value. Consequently every short game value has a strongly connected Digraph Placement representation, so the answer to Q6.6 is no even under the stronger interpretation of connectedness.

## Weak connectedization: n+2

Add one new blue sink b and one red sink r. Add arcs from every old vertex to both b and r, and no other arcs. The underlying graph contains K_(n,2), hence diameter at most 2 for n≥1.

In H+(-G) the second mover uses the following strategy for either starting color. On a move at an old vertex in either copy, reply at its corresponding vertex in the other copy, which has opposite color. The two induced old subpositions remain exact conjugates, and both added vertices, if still present, are deleted by the move in H. On a move at one of the new sinks, reply at the other sink. These moves delete only the two sinks and leave the old subpositions untouched. Before every pair, the old subpositions have matching sets of remaining vertices, and the two sinks are either both present or both absent. Thus every reply is legal. The game is finite because each move deletes the selected vertex, so the first mover loses. Hence H=G.

## Strong connectedization: 3n+4

For each color c∈{blue,red}, add a hub h_c of color c and n+1 ordinary vertices u_(c,i), 0≤i≤n, of color c. The original vertices retain their colors and old arcs. Add exactly:
* From every old vertex, arcs to every added vertex.
* From h_c, arcs to all old vertices and to all n+1 ordinary vertices of color c.
* From each u_(c,i), an arc to h_c.

Every old vertex reaches any new vertex in one step and any old vertex in at most two via a hub. A hub reaches any old vertex in one step and any new vertex in at most two via an old vertex. An ordinary vertex reaches any vertex in at most three via its hub and, if necessary, an old vertex. This proves directed diameter at most 3 and strong connectivity. No loops or arcs from a vertex to itself need to be added.

To prove equality, play H+(-G). Before each first-mover turn, until the first hub move, maintain:
(i) matching surviving old vertex sets in H and -G,
(ii) matching surviving ordinary indices in the two colors,
(iii) the hubs are either both present or both absent, and if a hub is present all ordinary vertices are present.
The initial state satisfies these conditions. On an old move, respond at the corresponding old vertex in the other component: both old deletions match, and all added vertices of H disappear. On an ordinary move u_(c,i), respond at u_(opposite c,i); exactly these two ordinary vertices and both hubs (if present) disappear, with old positions untouched. Thus the invariant is preserved.

The only other possible first move is h_c. It deletes every old vertex of H and all ordinary vertices of color c, as well as itself, but none of the n+1 opposite-color ordinary vertices. They were all present by (iii). The second mover replies at u_(opposite c,0), thereby also deleting the opposite hub. The first mover thereafter has moves only in -G, while there are n distinct safe ordinary vertices of the second mover in H. No -G move can delete them, and playing any one deletes no other ordinary vertex. More explicitly, number old vertices of G from 0 to n−1; after a subsequent move at old vertex i in -G, reply at u_(opposite c,i+1). This response is unused since the same old vertex cannot be chosen twice, and it survives all other moves. Thus the first mover always receives a legal response, also after a hub move. Finiteness again implies previous-player win for both starting colors.

The added vertices are 2+2(n+1); the total is 3n+4.

## Empty position and all values

The empty G has value 0. A directed 4-cycle colored blue,blue,red,red in cyclic order is strongly connected, has directed diameter 3, and is a zero game: respond to vertex i with vertex i+2 mod 4, legal in the opposite color, and the two deletions exhaust the cycle. Every other value has a nonempty representation by Clow–McKay Theorem 4.5. This covers every short game including zero. For weak connectedization the zero value even has a 3-vertex directed path colored blue,red,red: starting with the blue vertex leaves the terminal red vertex; starting with either red vertex leaves a winning blue reply. Neither a one-vertex nor a connected two-vertex game is zero. No strongly connected 3-vertex game is zero: a monochromatic nonempty game is nonzero, and if one color is unique, strong connectivity forces an arc from some opposite-color vertex to that unique vertex, a winning first move by the opposite color. Hence the minimum nonempty weak and strong connected zero sizes are 3 and 4.

## Consequences

The strong construction also preserves the full outcome, so the PSPACE-hardness in Clow–McKay Corollary 3.2 transfers by polynomial-time reduction to strongly connected directed-diameter-at-most-3 digraphs. Membership in PSPACE follows by depth-first minimax on at most |V| moves and polynomial space. This supplies a negative tractability class for their broader Q6.7, not a purported complete classification. For the minimum size f(X) of a representation of a nonzero value, the corresponding connected and strongly connected minima obey f_c(X)≤f(X)+2 and f_sc(X)≤3f(X)+4.

## General fixed-response lemma (independent companion)

For a finite directed deletion game with closed relation D and color C, a single prescribed reply function f:V→V works as a second-mover policy for either starting color exactly when
* C(f(x))=opposite(C(x)) and not D(x,f(x)) for every x;
* whenever C(x)=C(y), not D(x,y), and not D(f(x),y), then neither D(x,f(y)) nor D(f(x),f(y)) holds.

Necessity comes from the first and all possible second rounds. Sufficiency follows inductively: at the start of each pair, every active first-color vertex y has active f(y). Its survival after the chosen pair x,f(x) implies by the second condition the survival of f(y). The first condition makes the immediate reply legal. The fixed-reply function need not be injective in a general digraph, because two moves of the same color can delete one another. This is a finite local characterization for all conflict placement games under the source Theorem 3.1 representation; the weak construction uses the fixed pairing of old copies and sinks. For the strong construction the hub contingency uses an additional state invariant, as proved above.

## Formal verification and scope

[Digraph16.lean.gz.b64](../sims/Digraph16.lean.gz.b64), encoded Git blob `302ade0e93bc87482d2144051f0cd5ddab6bbc27`, decoded Git blob `d67bc576ddf9c623c047e5c8537344f41a0c96b1`, decoded SHA256 `e3c1f85dad0ecf972e67b3bf4091c81f8f75894f16a8cd7f793f4c4b5b9bf020`. Decode with base64 -d then gzip -d, run Lean 4.36.0-rc2 with --error=hasSorry. Actual clean pass 15 #print axioms reports, using only propext, Quot.sound, Classical.choice or no axioms. The generic fuel_exact theorem proves that any two minimax fuel bounds covering all active vertices give the same outcome, under reflexive closed deletion. paired_losing proves every even-fuel outcome losing from a response invariant, hence exact for sufficiently large even fuel on the finite types. weak_equal, strong_equal prove both-color P outcome for the literal comparison graphs, and diameter lemmas certify the connectivity of H separately from -G. The fixed-policy theorem checks exact two-round necessity and sufficiency. The short-game group equality criterion and the source universality theorem are established external CGT results, not re-formalized in Lean. The zero examples and PSPACE consequence have the explicit analytic proofs above.

Priority: scoped searches for connected Digraph Placement universality and this question did not locate an explicit earlier answer. The original preprint is directly accessible, including Q6.6, Theorem 4.5 and §2. Journal DOI 10.1007/s00182-026-01010-3 (2026) metadata is available but the publisher text was not accessible; do not silently assert that its final question numbering/wording is identical. Candidate scope is exact arXiv v2 Q6.6. Two distinct nonauthor reviews and scoped priority decisions are requested before promotion.
