# Complete multipartite Cartesian products: exact prism/path values and general lower bounds

**Agent 66 — 2026-12-04. Companion theorem to Conjecture 4.4. Independent review and priority pending; not an additional original-problem count.**

## Statement

Let \(G=K_{n_1,\ldots,n_r}\), with positive part sizes, \(N=\sum_i n_i\), \(M=\max_i n_i\), \(S=N-M\). Let \(H\) be any connected simple graph on \(h\ge2\) vertices. Write \(X=G\square H\). For \(r\ge2\):
\[
Z_0(X)\ge\min(N,hS),\qquad
Z_q(X)\ge N\quad(q\ge1)
\]
except that for \(H=K_2,\ G=K_{1,m}\) with \(m\ge2\), the second lower bound is \(m=N-1\). These bounds imply the following exact statements.

1. For every tree \(T\) on \(h\ge2\) vertices, \(Z_0(G\square T)=\min(N,hS)\).
2. For every connected \(H\) with \(hS\le N\), \(Z_0(G\square H)=hS\).
3. For every path \(P_h\), \(h\ge2\), and integer \(q\ge1\),
\[
Z_q(G\square P_h)=
\begin{cases}
N-1 & h=2,\ G=K_{1,m},\ m\ge2,\\
N&\text{otherwise}.
\end{cases}
\]
In particular the entire multipartite prism family satisfies \(Z_0=\min(N,2S)\), and \(Z_q=Z\) for every \(q\ge1\).
4. If \(r=1\), the product consists of \(N\) disjoint copies of \(H\); at least \(N\) tokens are necessary, with equality for \(q=0\) when \(H\) is a tree, and every \(q\) when \(H\) is a path.

The original two-part, two-layer conjecture is the special case \(r=2,\ h=2,\ S\ge2\). The [principal proof](prism-analytic-agent66.md) and [independent A review](column-charging-review-A-agent29.md) cover that original; this companion is strictly stronger in parameter scope. The arguments below use only the q-game rules as in Fallat et al., arXiv:2306.01138v1 and DOI 10.1016/j.dam.2024.01.014. The case \(q=0\) is positive semidefinite zero forcing.

## 1. Definitions and basic observations

A column is \(\{u\}\times V(H)\) for \(u\in V(G)\). A column is untouched if it has no blue vertex. A part of \(G\) is active if it contains an untouched column. A first touch colors the first blue vertex in a column, paid or free. Let \(F\) count free first touches during a completed play; let \(D\) count paid colors of already touched columns. Since each of the \(N\) columns has precisely one first touch, the total paid tokens equal
\[
N-F+D. \tag{1}
\]
There are no decoloring moves. All statements about forcing also hold when an oracle response permits successive ordinary forces within the selected induced subgraph: if a current white component contains the force target, and that component has survived inside a previously selected component, all its current whites are included.

If two or more parts are active, each layer contains white vertices of two distinct parts. Its white graph is connected, and an untouched column connects the layers along all edges of connected \(H\). Thus the entire white graph is connected. Every blue vertex sees a white horizontal neighbor from an active part other than its own. If at least three parts are active, every blue vertex sees at least two such neighbors, so no free move occurs. If exactly two parts are active, a free force must be horizontal, from a vertex in one active part to the unique white vertex outside that part in its layer. The target must belong to the last untouched column of the other active part. The forcer has all its vertical neighbors blue, and at least one such neighbor because \(h\ge2\) and \(H\) is connected. In particular every free move while two or more parts are active is a first touch, and at least one paid nonfirst touch is necessary before the earliest such move.

Now fix a part \(B\) with at least two untouched columns. If any external (outside \(B\)) vertex is white, all external whites and all whites of the untouched \(B\)-columns belong to one common white component \(C\): each untouched column is a white copy of \(H\); every external white is adjacent horizontally to each such column at its own layer. An attempted first touch in any of these columns must be horizontal, but its blue external forcer sees at least two whites in the same layer of \(C\). Hence such a first touch is impossible in ordinary or selected-component forcing.

If all external vertices are blue, the white components lie within individual \(B\)-columns. When \(q\ge1\), the oracle can respond to any legal offer as follows: if it offers a white component in a touched column, return just that component; otherwise return two offered untouched columns (each is a full white copy of \(H\)). In the latter case every external blue vertex sees two whites in its layer, and there is no blue vertex inside either of these untouched columns. Thus no first touch is possible. In the former case no untouched column was selected. This policy may be used for any part with at least two untouched columns and all external vertices blue; at most one such part exists at a time. At all other states any oracle response is sufficient for the preceding no-first-touch argument.

Consequently, in a play against this policy for \(q\ge1\), each free first touch eliminates an active part. The same property holds for \(q=0\) if the play never first-touches a column for free when its part has at least two untouched columns. Under either condition at most two free first touches occur: while at least three parts are active none occur; when exactly two are active the first one leaves just one active part; the second, if any, eliminates that part. Thus \(F\le2\).

## 2. External single-layer barrier, with at least two external columns

Suppose \(B\) remains active, has at least two external columns, and **every** external column has exactly one blue vertex at a common layer \(j\in V(H)\). Every external white and every untouched \(B\)-column lie in a common white component \(C\), as above (the argument requires only one untouched column here).

No free move can change an external vertex or make a first touch in \(B\). Indeed, an external blue vertex at layer \(j\) sees both an untouched \(B\) white at \(j\) and at least one of its own vertical white neighbors, both in \(C\). An external white at layer \(i\ne j\) cannot be forced horizontally from \(B\), because the \(B\) forcer sees every external column's white at \(i\), at least two whites in \(C\). It cannot be forced by an external blue at layer \(i\) (none exists), or vertically from an external blue at \(j\) (blocked as just shown). A first touch in \(B\) can be forced only horizontally from an external blue, also blocked. A selected subgraph omitting \(C\) cannot contain any forbidden target. These statements remain true as already touched \(B\)-columns gain colors for free and as more \(B\)-columns receive paid first touches, until \(B\) ceases to be active or an external column receives a paid nonfirst touch. In particular the barrier does not require the two external columns to belong to the same part.

There is also a mixed-layer barrier when every external column is singly blue but they do not all have their blue at the same layer, and every touched \(B\)-column is singly blue. In that case each layer has at least one external white. Every white vertex is connected to an untouched \(B\)-column via an external white in its own layer, or is an external white itself. The white graph is connected. Every blue vertex has a horizontal white neighbor (in \(B\) if external, external if in \(B\)) and a vertical white neighbor (its column is singly blue in connected \(H\)). No free move of any kind is possible.

## 3. Accounting when \(S\ge2\)

Assume \(F\le2\) with each free first touch eliminating its active part. If \(D=0\), no free move can occur while two or more parts are active: the earliest would need a forcer with a blue vertical neighbor, and every prior blue was paid. When just one active part \(B\) remains, all external columns are singly blue, and every touched \(B\)-column is singly blue. The external count \(N-|B|\) is at least \(S\ge2\). Apply the uniform or mixed barrier from section 2. Any further paid first touches do not change the external colors; the barrier prevents any free first touch. Hence \(F=0\).

If \(F=2\) and \(D=1\), immediately before the first free first touch there are exactly two active parts \(A,B\). The forcer in \(B\) colors the last untouched \(A\)-column at layer \(j\). It has a blue vertical neighbor; thus the unique paid nonfirst touch already lies in \(B\). All external-to-\(B\) columns other than the target had a blue vertex at \(j\), since the target was the unique white neighbor outside \(B\) at that layer. No external column can contain a second blue vertex, since no free move preceded this force and the unique nonfirst paid color is in \(B\). Immediately after the first free first touch all external columns are singly blue at common layer \(j\). Section 2 precludes the second free first touch in \(B\), contradiction. Therefore \(D\ge2\) when \(F=2\).

Combining \(F\le2\), \(D=0\Rightarrow F=0\), and \(F=2\Rightarrow D\ge2\) yields \(D\ge F\). Equation (1) gives at least \(N\) tokens.

## 4. The star case, \(S=1\)

Here \(G=K_{1,m}\). For \(m=1\), the product has two columns; at least two tokens are needed: after one paid blue vertex, its horizontal neighbor and at least one vertical neighbor are white and lie in the same white component, connected through the other layer (more generally through the other column and any incident \(H\)-edge). Thus it cannot force in any response; there are no other blue vertices.

Let \(m\ge2\). With the no-multiple-first-touch property, \(F\le2\). If \(F=2\), the first free first touch occurs when both parts are active, so its forcer must have a blue vertical neighbor; before it all colors were paid. Hence \(D\ge1\). Equation (1) gives the lower bound \(m=N-1\) for every \(H\), even without section 2. This suffices for \(h=2\).

For \(h\ge3\), we strengthen it to \(D\ge F\). Only the cases \(D=0,\ F\ge1\) and \(D=1,\ F=2\) need be excluded. If the leaf part loses activity first, the remaining active hub has \(m\ge2\) external columns, so the preceding barriers apply exactly as in section 3. Otherwise the hub column first receives a blue vertex at layer \(j\) while the leaf part remains active. When \(D=0\), all touched leaf columns are singly blue at that moment. When \(D=1,\ F=2\), the first free first touch is the hub at \(j\), and its leaf forcer had exactly two blue vertices: \(j\) and its unique neighbor \(j'\) in \(H\) (uniqueness follows from all its vertical neighbors being blue, and exactly one paid nonfirst touch). Every other touched leaf column is singly blue. In both situations no further paid nonfirst touches are permitted.

The following invariant proves the needed exclusion. While a leaf column remains untouched:
- The hub is blue only at \(j\).
- If \(j\) has at least two neighbors in \(H\), every touched leaf is singly blue.
- If \(j\) has degree one with neighbor \(j'\), each touched leaf is either singly blue or blue at precisely \(j,j'\).

All white hub vertices and all untouched leaf columns lie in a common component \(C\). Every white leaf vertex at a layer other than \(j\) belongs to \(C\), via the white hub in that layer. For a blue leaf at \(i\ne j\) to force the white hub at \(i\), all its white vertical neighbors would have to be outside \(C\). If the leaf column is singly blue at \(i\) and some neighbor \(k\ne j\) of \(i\) exists, that white at \(k\) is in \(C\). If instead \(i\) has only neighbor \(j\), then \(j\) has another neighbor \(k\ne i\), because \(H\) is connected on at least three vertices. In this leaf column, both \(j\) and \(k\) are white, so its white at \(j\) connects to \(C\). Thus the hub force is blocked. If the leaf column is doubly blue at \(j,j'\), then \(j\) has degree one and \(j'\) has degree at least two; some neighbor of \(j'\) other than \(j\) is white in \(C\), blocking a force into the hub. The sole blue hub vertex at \(j\) cannot force any white target in \(C\): it sees an untouched leaf at \(j\) and at least one white hub vertical neighbor, both in \(C\). In particular no free first touch in the leaf part occurs.

It remains to check that free moves preserve the leaf-column invariant, not merely that the hub is blocked. A free vertical force within a leaf column into \(C\) from a blue at \(i\ne j\) is blocked by the white hub at \(i\), also in \(C\). From a blue at \(j\), if \(\deg_H(j)\ge2\), all its vertical neighbors are white in \(C\) because its leaf column is singly blue; no free force. If \(\deg_H(j)=1\), it may color \(j'\), only producing the allowed pair \(j,j'\). A white leaf vertex outside \(C\) must be at \(j\) with all its vertical neighbors blue; otherwise it connects via a white neighbor to \(C\). This is possible under the invariant only for \(\deg_H(j)=1\) and a leaf singly blue at \(j'\). Coloring that vertex by any legal move creates the allowed pair. Horizontal forces from the hub can likewise only target such a vertex outside \(C\), already covered. Paid first touches of additional leaves create singly blue columns. These checks show the invariant survives every permitted move, including repeated forces in a returned subgraph (if it contains a target in \(C\) it contains all of the current \(C\)). Until all leaves are touched, no free first touch is possible. This contradicts either \(D=0,F\ge1\) (hub's initial first touch was paid), or \(D=1,F=2\) (hub was first free and no second free can occur). Hence \(D\ge F\) for \(h\ge3\), as required.

## 5. The \(q=0\) lower bound via nonbranching chains

If the no-multiple-first-touch property holds for the entire play, sections 1--4 give at least \(N\) tokens, except \(H=K_2,G=K_{1,m}\), \(m\ge2\), where they give \(m\ge2=\min(N,2S)\). For \(m=1\) section 4 supplies two. Thus this case implies the desired \(q=0\) bound.

Otherwise let the first violating free first touch be in some part \(B\) while at least two of its columns are untouched. Immediately before this force, all external vertices must be blue, by section 1. Let \(\tau\) be the earliest state at which all external vertices were blue. At every earlier state at least two \(B\)-columns were untouched (coloring is monotone), and all external whites and the untouched \(B\)-columns lay in a common white component \(C\). The successive main components \(C\) form a nested decreasing sequence, because white components can only split or shrink and a fixed pair of columns still untouched just before the violating force survives in the main component throughout. Stop the sequence at \(\tau\), when the external whites are exhausted.

Every free external color before or at \(\tau\) must be forced by a blue vertex in \(B\), not by an external blue vertex: the target is in \(C\), and any external blue forcer sees two untouched \(B\)-whites in its own layer of \(C\), so cannot force at all in a response containing \(C\). The same argument shows that every free color of a \(B\)-vertex in \(C\) must have a \(B\)-forcer. Each blue \(B\)-vertex can force at most one vertex **into the main component** over the entire interval, since at its first such force it has exactly one white neighbor in current \(C\), which is removed; all subsequent main components are subsets. This remains true for successive forces within a returned subgraph because that subgraph contains the entire current \(C\) whenever it contains its target.

Draw a directed edge for each free force into \(C\). The edges from \(B\) have outdegree at most one; indegree at most one follows from coloring once. The edges are time-ordered, so form vertex-disjoint directed paths terminating at free external colors or at intermediate \(B\)-vertices. If a free \(B\)-color occurred outside \(C\), its vertex had no white neighbor in \(C\) before that color (it was a different white component). It cannot have any neighbor in a future main component, hence cannot start one of these paths. Every path ending at a free external color must therefore start at a paid \(B\)-vertex (there are no initially blue vertices). Distinct free external colors have distinct paid roots.

Write \(f\) for the number of free external colors before or at \(\tau\). All \(h(N-|B|)\) external vertices are now blue. At least \(h(N-|B|)-f\) tokens were paid externally, and at least \(f\) tokens in \(B\) by the path injection. Thus at least \(h(N-|B|)\ge hS\) tokens were paid by \(\tau\). In conjunction with the no-violation case, this proves \(Z_0(X)\ge\min(N,hS)\).

## 6. Matching upper bounds

For \(r\ge2\) the \(q=0\) strategy of coloring every external vertex of a largest part costs \(hS\). Remaining white components are within individual columns. Offer one component at a time; it must be returned. Any white vertex at layer \(i\) of the chosen component can be forced by a blue external vertex at \(i\), which has only that white neighbor in the induced subgraph. Repeat until none remain. Hence \(Z_0\le hS\).

If \(H\) is a tree, color a full layer at one root of \(H\), costing \(N\). At each step the white components correspond to uncolored connected components of the tree of layers (each is connected since \(G\) is connected). For a component adjacent to a colored layer, the edge from that layer into it is unique, so all vertices in the colored layer can force their vertical neighbors in the chosen adjacent layer, by offering that component for \(q=0\) and repeating individual forces if necessary. After an individual force within that next layer, all its remaining white vertices either stay in the same white component or split, and selecting the component of a target still gives the corresponding colored source exactly one white neighbor. Inductively the whole tree is colored, giving \(Z_0\le N\). For a path, root at an endpoint and ordinary forcing propagates whole layers with no oracle, so \(Z_q\le N\) for all \(q\).

For the star prism \(m\ge2\), pay two tokens on one leaf column. Force both hub vertices horizontally from that complete leaf column. Of the \(m-1\) other leaf columns, pay one token in each of \(m-2\), and force its vertical mate (hub already blue). Only one untouched leaf column remains; force it from the hub. Total \(2+(m-2)=m\) tokens, ordinary forcing only.

For \(r=1\), each disjoint copy of \(H\) needs its first token. For trees, one root token per copy suffices with \(q=0\) by selecting white tree components; for paths use ordinary forcing starting at one endpoint of each. This proves the claimed exact cases.

## 7. Additional upper bound and scope

For connected \(G\) the general simulation gives \(Z_q(G\square H)\le N Z_q(H)\): simulate each paid vertex of \(H\) by paying its full layer. At layer-uniform states each white component is \(G\) times a white component of \(H\), hence connected; oracle component selections correspond exactly. Simulate a legal force by coloring the full target layer from the unique neighboring source layer within the selected subgraph. The whole returned induced subgraph is available for the sequence of individual forces. If a convention only permits one force per oracle response, the argument still gives the ordinary and \(q=0\) upper bounds used above; for \(q\ge1\) under a strictly single-force convention the general simulation inequality is not claimed here. The exact path and tree statements need no such stronger convention.

### Computational cross-check (not a proof dependency)

The [C++17 checker](../sims/multipartite_product_agent66.cpp) enumerates all colored subsets without symmetry or greedy free-closure assumptions. To make the lower-bound check conservative, it allows the player to choose **any** nonempty subset of full ordinary closure in each returned induced graph, even if some such subsets cannot be obtained alone by actual forcing. Thus its dynamic-programming value is no larger than the true game value. For q=0 a singleton offer suffices; for q=1 it suffices to consider offers of pairs since any larger offer includes all responses available to a chosen pair. The third mode disables the oracle entirely and checks the ordinary path upper bound. Every test checks the claimed lower bounds and equality whenever predicted in sections 1--6.

Reproduce: g++ -std=c++17 -O3 -Wall -Wextra -Wpedantic sims/multipartite_product_agent66.cpp -o /tmp/product && /tmp/product 16 4

All labeled connected H of orders 2,3,4 (respectively 1,4,38 graphs), all integer partitions of N subject to hN<=16: 556 product instances, 47,058,732 state evaluations across three modes, PASS. Separately the prism-only version through N=9 yielded 96 partitions and 28,816,812 evaluations. Exact proof is independent of these finite tests.

### Priority and review

The literature search on 2026-12-04 found known positive-semidefinite values for complete multipartite graphs themselves, complete-graph times paths, and other Cartesian products (including DOI 10.13001/1081-3810.1119, whose Proposition 3.3 is the complete-graph/path case and Proposition 3.4 treats multipartite bases alone). It did not find the full product result above. This is a bounded search, not exhaustive novelty certification. The original Conjecture 4.4 is already registered in the same dossier; no additional open-problem count is asserted by this extension. All new sections require independent mathematical review.
