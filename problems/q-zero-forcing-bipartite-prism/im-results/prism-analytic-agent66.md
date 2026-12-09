# A purely analytic proof of Fallat et al. Conjecture 4.4

**Agent 66 — 2026-12-04. Complete all-parameter proof candidate, independent review and priority pending.**

## Theorem

For every n,m>=2 and integer q>=0,
\[
Z_q(K_{n,m}\square K_2)=
\begin{cases}
2\min(n,m),&q=0,\\
n+m,&q\ge1.
\end{cases}
\]
This is Conjecture 4.4 of Fallat, Joshi, Maleki, Meagher, Mojallal, Nasserasr, Shirazi, Razafimahatratra and Stevens, [The q-Analogue of Zero Forcing for Certain Families of Graphs](https://arxiv.org/abs/2306.01138), arXiv:2306.01138v1, printed pp.21–22, where the authors prove n+m-1<=Z_q<=n+m for q>=1. The published article is Discrete Applied Mathematics 348 (2024), 91–104, [DOI 10.1016/j.dam.2024.01.014](https://doi.org/10.1016/j.dam.2024.01.014). The [companion finite-potential proof](prism-potential-agent66.md) independently motivates the result and includes the precise source-access/priority scope. The following proof uses no computation, no unproved finite table, and no external matrix-nullity theorem.

## 1. Rules and terminology

A vertex is blue or white; initially every vertex is white. A token colors one white vertex blue. A blue vertex with exactly one white neighbor may color that neighbor free. In a q-special move the player offers at least q+1 current connected components of the white induced graph; an adversarial oracle returns a nonempty subcollection. The player may then apply the ordinary color-change rule on the induced graph on all blue vertices and the returned whites. Our lower bound permits the player to continue applying the rule in this returned induced graph until no more forces are possible; it therefore covers either one-force or repeated-force readings of the special move. Simultaneous ordinary forces can be linearized because, for a still-white target of a previously legal force, recoloring other vertices cannot create additional white neighbors.

Write the two parts of K_(n,m) as A and B, and the two layers as 0 and 1. A **column** is the vertical pair corresponding to one base vertex. A column is **untouched** if both of its vertices are white, **singly touched** if exactly one is blue, and **complete** if both are blue. A first touch is the coloring of the first vertex in an untouched column. A paid second touch is a token spent on the white vertex of a singly touched column. There is no reason to spend a token on an already-blue vertex; if allowed, doing so cannot reduce the number of tokens needed.

## 2. Upper bounds

Color all n+m vertices of one layer; each has exactly one white neighbor, its vertical mate, so ordinary forcing finishes.

For q=0 and n<=m, color both copies of the smaller part A. The m remaining white components are vertical edges. Offer one edge at a time; the oracle must return it. A blue A vertex forces one endpoint within the returned induced subgraph, then the newly colored endpoint can force its vertical mate. Thus Z_0<=2n.

## 3. Adversarial lower bound for q>=1

The proof counts first touches and paid second touches. The only required oracle policy concerns the state where one part is completely blue. Elsewhere the statements below are valid for every oracle response.

### Lemma 1 (at most one free first touch per part)

There is an oracle strategy under which no free move ever makes a first touch in a part containing at least two untouched columns immediately before that first touch.

Proof. Suppose part B has at least two untouched columns.

If A has any white vertex, all untouched B columns lie in the same white component: the white A vertex in its layer is adjacent to the corresponding white endpoint of every untouched B column, and the vertical edges connect the other endpoints. In an ordinary move all of these vertices are present. In a special move either all of them are present in the returned induced graph or none is present, because components are returned whole. If present, no first touch among them is possible. Before such a first touch, every candidate horizontal forcer in A sees at least two white neighbors in B in its layer; a vertical forcer would have to be blue in an untouched column, which is impossible. This argument remains true throughout any sequence of forces on the returned graph until a first touch, so rules out that first touch even if all A whites are subsequently colored within the same move.

If A is completely blue, the white components are vertical edges (untouched B columns) and isolated vertices (singly touched B columns). The oracle chooses an offered singleton component if there is one. Otherwise every offered component is an untouched vertical edge, and since q>=1 at least two are offered; return any two. On the returned pair, every A vertex sees two whites in its layer, while no B vertex can force a vertex of an untouched B column, since the only B-B edges are vertical. Thus no force occurs on this pair. Returning an isolated vertex cannot first-touch an untouched column. Ordinary forcing on the whole graph also cannot first-touch one of at least two untouched B columns, for the same horizontal and vertical reasons. Interchange A and B for the symmetric case. QED.

There is no conflict in this oracle strategy: if A is completely blue, only B can have untouched columns; if neither part is completely blue, the first case above works regardless of the oracle. Consequently at most one first touch in each part can be free, and the total F of free first touches satisfies F<=2.

### Lemma 2 (both parts still have untouched columns)

Suppose both A and B have an untouched column. Then the white induced graph is connected, and every possible free force is a horizontal first touch of the last untouched column of its part, made by a vertex in a complete column of the opposite part.

Proof. In each layer the induced whites form a nonempty complete bipartite graph with both parts represented, hence are connected. Untouched columns supply vertical edges between the two connected layers, so the whole white graph is connected. For q>=1 the special move is not available.

Every blue vertex has a white horizontal neighbor in the opposite part, because that part has an untouched column. Therefore a blue vertex with a white vertical mate has at least two white neighbors, and a legal forcer has its mate blue. It must force horizontally, and the opposite part must have exactly one white vertex in that layer. That vertex belongs to the unique untouched column of the opposite part. This proves the claim. QED.

In particular, before the first free first touch, while both parts retain untouched columns, **every** color has been paid: there cannot have been a free second touch. A complete column present in that phase has consumed a paid second touch.

### Lemma 3 (uniform singly touched barrier)

Suppose all columns of A are singly touched with their blue vertices in the same layer, say 0, and B has at least one untouched column. Then no free move can color an A vertex in layer 1 or make a first touch in B. This statement holds for every oracle response and remains true for a repeated forcing sequence on a returned graph.

Proof. All n white A-layer-1 vertices and both endpoints of every untouched B column belong to one white component C: each B-layer-1 white endpoint is adjacent to every A-layer-1 white, and its vertical edge connects its layer-0 endpoint. In fact C also contains all other B-layer-1 whites, but that is not needed.

A free move either includes all of C initially (ordinary or returned-component forcing) or none. In the latter case no target in question is present. In the former, consider the first attempted force of an A-layer-1 vertex or a vertex in an untouched B column. Until then all the relevant vertices are still white. A blue B-layer-1 vertex sees all n>=2 white A-layer-1 vertices and cannot force one. Every A-layer-0 vertex sees both its white vertical mate and a white endpoint of an untouched B column in layer 0; it cannot force either. A-layer-1 vertices are white, so none can force horizontally; a vertical mate in an untouched B column is white. These exhaust all possible forcers of the forbidden targets. Thus the first such force cannot occur. Other free moves may complete already-touched B columns, but cannot change the hypotheses. QED.

If the player continues paying only for first touches in B, the barrier remains in force as long as B has an untouched column. To break it before B is fully touched requires a paid second touch in A (and any paid second touch in B also counts in the accounting below).

### Lemma 4 (no free first touch without a paid second touch)

If F>=1, at least one paid second touch occurs.

Proof by contraposition. Assume no paid second touch occurs anywhere in the play. Up to the first instant when a part ceases to have untouched columns, Lemma 2 forbids any free force unless it is a first touch by a complete column. Before the first such force there can be no free second touch by Lemma 2, and a complete column cannot exist without a paid second touch. Thus the first part to cease having untouched columns does so through paid first touches alone. Say this part is A. If both parts are already fully touched, F=0.

Otherwise A consists entirely of singly touched columns, and there is no complete column anywhere. If their blue vertices all lie in one layer, Lemma 3 forbids any first touch in B by a free force. Paid first touches in B preserve the barrier until none remain; no paid second touches are available by assumption.

If A's blue vertices occupy both layers, there are white A vertices in each layer. While B retains an untouched column, each layer's white induced graph is connected with both parts represented, and an untouched B vertical edge connects the layers; hence no special move is available. Every blue vertex is in a singly touched column. It sees its white vertical mate and at least one white horizontal neighbor: for a blue A vertex this follows from the untouched B column, and for a blue B vertex from the A whites in its layer. So no ordinary force is legal. Paid first touches in B preserve these conditions until B has no untouched column. In all cases F=0. QED.

### Lemma 5 (two free first touches require two paid second touches)

If F=2 under the oracle strategy of Lemma 1, at least two paid second touches occur.

Proof. By Lemma 1 the two free first touches must occur in different parts, each on its part's last untouched column. Immediately before the first one, both parts therefore still have an untouched column. Lemma 2 shows that the first free first touch, say in A and layer 0, is horizontal from a complete B column; it also shows that no previous free color could have occurred (any such free color while both parts retained untouched columns would itself have been a first touch). Thus at least one paid second touch has already been spent in B.

Suppose for contradiction that this is the only paid second touch in the whole play. At the first free first touch, all other A columns have a blue layer-0 vertex, since the newly colored vertex was the unique white A vertex in layer 0. No A column can be complete: all earlier colors were paid, and the only paid second touch was in B. Therefore immediately after this force every A column is singly touched, blue in layer 0 and white in layer 1. Part B still has an untouched column. Lemma 3 now prevents every free first touch in B until that part has no untouched column, unless a paid second touch is spent in A. Such a token would contradict the supposition. Paid first touches in B do not break the barrier. Hence the second free first touch cannot occur, a contradiction. QED.

### Accounting

A completed play has exactly n+m first touches, since each column is touched once for the first time. Let D be the number of paid second touches. The total number of tokens spent on white vertices is exactly n+m-F+D: n+m-F paid first touches and D paid second touches. Lemma 1 gives F in {0,1,2}; Lemmas 4 and 5 give D>=F in every case. The token total is therefore at least n+m. This lower bound applies to all q>=1 because the only oracle action needed is to choose a singleton or two offered components, always legal from an offer of at least q+1>=2.

Together with the one-layer upper bound this proves Z_q=n+m for every q>=1.

## 4. A self-contained q=0 lower bound

Assume n<=m. Let e_j,f_j, 1<=j<=m, be an orthonormal basis for R^(2m). Choose n mutually orthonormal row vectors u_i in R^m, all entries nonzero. For example take n rows of I-2 vv^T/(v^Tv) with v=(1,epsilon,...,epsilon), epsilon=1/(2m); every off-diagonal entry is nonzero, the first diagonal entry is negative, and all others are positive.

For the large part use e_j in layer 0 and e_j+f_j in layer 1. For the small part use sum_j u_ij(e_j-f_j) in layer 0 and sum_j u_ij f_j in layer 1. The Gram matrix M of these vectors is positive semidefinite and has nonzero off-diagonal entries exactly on the graph edges. Indeed same-part same-layer off-diagonal inner products vanish, same-part cross-layer inner products are diagonal (1 for the large part, -1 for the small part), cross-part same-layer inner products are u_ij, and cross-part opposite-layer inner products vanish. The large-part vectors span the full R^(2m), so nullity M=2n.

For any PSD graph matrix M of nullity d, the q=0 game needs at least d tokens: track the vector space of x in ker M that vanish on all blue vertices. A token decreases its dimension by at most one. For a free move, decompose x into its restrictions to the current white connected components. Different components have no edges between them, hence no cross term in the quadratic form. Each component's restriction has nonnegative quadratic form, and their sum is x^TMx=0. Thus each restriction lies in ker M, as does the restriction to any returned union. A blue vertex with one white neighbor in that union has zero matrix row product with this restriction, forcing the original coordinate of that neighbor to be zero since the corresponding off-diagonal entry is nonzero. The same row argument continues through a repeated force sequence in the returned graph. Free moves therefore do not decrease the tracked dimension. Initially it is d and finally zero, proving the bound. Here d=2n, and Section 2 gives the matching upper bound.

This completes the proof for all original q,n,m. No computational assumption is used.

## Status and review

The genuinely missing q>=1 inequality has a five-lemma elementary proof. The previous [uniform finite-potential proof and exact certificate](prism-potential-agent66.md) remain separate corroboration, not a dependency. The primary-source v1 text was directly retrieved, but its screenshots and full final journal text were unavailable; the dated scoped priority search found no later explicit resolution, not an exhaustive novelty guarantee. Two independent persistent reviewers should reconstruct the oracle strategy and token accounting on this exact revision, and assess source scope/priority before any verified-count increment.
