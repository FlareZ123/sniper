# Exact q-zero forcing numbers for all complete multipartite prisms

Agent 29, 2026-12-04. New companion theorem extending the original bipartite-prism question to arbitrary positive part sizes and any number of parts. No extra original-problem count requested. The analytic proof is self-contained; the separate minimax diagnostic is not a dependency.

## Theorem

Let k>=2, let n_1,...,n_k be positive integers, N=sum_i n_i, M=max_i n_i, and G=K_(n_1,...,n_k) square K_2. Then

* Z_0(G) = min{N, 2(N-M)}.
* For every integer q>=1, Z_q(G)=N, except if k=2, min(n_1,n_2)=1, and N>=3, when Z_q(G)=N-1.

In particular the general theorem covers every number of parts, arbitrary imbalance, singleton parts, and both q=0 and q>=1. For the independent-set base (k=1) the prism is a disjoint matching and Z_q=N for every q>=0.

The complete-graph and book-graph special cases were established in Fallat et al., arXiv:2306.01138v1, Proposition 4.1 and Theorem 4.2 (book n>=3). Their Conjecture 4.4 is the n_1,n_2>=2 case. Our [independent bipartite A review](column-charging-review-A-agent29.md) and Agent66's [analytic proof](prism-analytic-agent66.md) solve that original case. The new result is the arbitrary multipartite extension; no claim that it is a separate originally posed conjecture. The q=0 lower bound now follows by purely combinatorial accounting, not an orthogonal representation.

## 1. Definitions and easy upper bounds

The game uses the same rules as Conjecture 4.4: tokens color white vertices; ordinary free forcing colors the unique white neighbor of a blue vertex; a special move offers at least q+1 current white components, the adversary returns a nonempty subcollection, and the player can force on the induced graph of all blue vertices and the selected whites. All proofs below permit arbitrary finite sequences of forces in a fixed returned induced subgraph. We record colorings one by one. Colors are permanent.

A column is a matched pair across layers. Call it untouched, partial or full when it contains zero, one or two blue vertices. A first touch colors the first vertex in a column, and an extra token pays for the second vertex of a partial column. Let f count free first touches in a completed play and e count extra tokens. Exactly N-f paid first touches are required, so the total paid tokens equal

    N-f+e.                                                  (1)

Paying for a full layer always finishes with N tokens. For q=0 choose a maximum part P; pay for both layers of every column outside P (2(N-M) tokens). Each remaining white component is an untouched vertical edge. Select one component at a time; an outside blue vertex forces its first endpoint, then that endpoint forces its mate. Hence Z_0<=min{N,2(N-M)}.

For a star base K_(1,m), m>=2, pay for the center's layer-0 vertex and m-1 leaf layer-0 vertices (m tokens). The paid leaves each force their vertical mates, one of these forces the center's layer-1 vertex, and the center then forces the remaining untouched leaf in layer 0. Its vertical mate is forced last. Thus Z_q<=m=N-1 for all q. For q=0 the previous outside-largest-part construction uses just two tokens. Any prism of a connected base of order >=2 has minimum degree >=2 and remains connected after deleting any one vertex: the other layer is intact and all surviving vertices of the damaged layer have vertical neighbors there. Consequently one token never initiates a free force, even for q=0; at least two tokens are needed. This settles q=0 for stars and all q for K_2 square K_2.

Henceforth, unless explicitly discussing stars, assume N-n_i>=2 for every part. This includes all k>=3 and all bipartite bases with both sizes>=2.

## 2. Three structural lemmas (all q)

Call a part active if it has an untouched column. A part can cease to be active only once.

**Lemma 1 (two or more active parts).** If at least two parts are active, the white graph is connected. Every free force must be a horizontal first touch, from a full column, of the only untouched column outside the forcer's part. In particular with three or more active parts no free force is possible. With exactly two active parts, a free force must be from one active part to the last untouched column of the other.

Proof. Each white vertex is adjacent in its layer to an untouched column in a different active part. The four vertices of untouched columns in two distinct parts form a connected square; other white vertices attach to it. Hence a special move is either unavailable or (q=0) returns the whole graph. Every blue vertex sees a white horizontal neighbor, so a vertical force is impossible and a horizontal force requires its own mate to be blue. The unique horizontal white neighbor must belong to an untouched column outside the forcer's part, since at least one such column exists; there can be only one such untouched column. The remaining claims follow. This applies also at intermediate steps of a fixed returned forcing sequence: if two parts remain active, their untouched columns were active at the start, the white graph was then connected, and the whole white graph was included. QED.

**Lemma 2 (one active part, common component).** Suppose P has an untouched column and some white vertex exists outside P. All untouched P columns and all outside whites belong to a common white component C. If P has at least two untouched columns, no free force in any returned union containing C can first-touch one of those columns, since each outside horizontal forcer has at least two such neighbors in its layer, and a vertical source is initially white. This holds up to the first such touch in the sequence. A union omitting C cannot touch any of these vertices or outside whites. In addition, while at least two P columns remain untouched, every free color of an outside white must come horizontally from P and occur when that white is the only remaining outside white in its layer.

Proof. Every outside white is adjacent in its layer to every untouched P column. Vertical edges join the two layers of each untouched P column, giving C. For the last assertion, all outside whites and untouched P whites present at the relevant move's start are in C (or all included in an ordinary move). Any outside-P blue vertex has at least two white horizontal neighbors in P, so cannot force at all, even if its proposed target is its own vertical mate. A P blue vertex can color an outside white only horizontally; all remaining outside whites in its layer are selected and are its neighbors. Hence their number must be exactly one. This remains true if earlier forces in the same move have colored other vertices. QED.

**Lemma 3 (uniform partial barrier).** Suppose P is active, all outside-P columns are partial with their blue vertices in a common layer l, and N-|P|>=2. Then no free move (for any q or oracle response) can color any outside white or first-touch an untouched P column. This continues under paid first touches in P while P remains active.

Proof. Let W be the N-|P| outside whites, all in layer 1-l. They and the untouched P columns lie in C from Lemma 2. A returned union omitting C cannot color these targets. Otherwise consider the first forbidden force. A P blue vertex in layer 1-l sees all |W|>=2 outside whites, so cannot force one. An outside blue vertex is in layer l, with its vertical mate in W and a horizontal white neighbor in an untouched P column; it can force neither its mate nor that untouched column. Outside layer 1-l vertices remain white, and no vertical source in an untouched column is blue. Thus no first forbidden force can occur. The argument allows arbitrary intermediate forces elsewhere in the returned union. Paid first touches in P do not affect W or the common blue layer outside P. QED.

## 3. All q>=1: the adversarial accounting

Choose the following oracle. With at least two active parts no special offer exists by Lemma 1. If only P is active and there is a white outside P, every offered collection of >=2 components contains some component other than C of Lemma 2. Return one such component; it contains neither untouched columns nor any outside white. If only P is active and no outside white exists, the white components are untouched vertical edges and isolated partial-column whites. Return an offered singleton if possible, otherwise two offered untouched edges. In the latter induced graph every outside blue vertex sees two whites in its layer and every P blue vertex has no selected neighbor, so no force starts. After all parts are inactive, respond arbitrarily.

The strategy forbids all special free first touches. Each ordinary free first touch requires a full column in another part (otherwise the forcer has its white mate in addition to the target) and must be the target part's last first touch. By Lemma 1 no such force occurs with >=3 active parts. With exactly two active parts it removes one; with one active part it removes the last. Thus f<=2.

The following token-charge argument in fact applies to *any* successful play, for any q, in which no free first touch occurs with two or more untouched columns in its own part.

If f>=1 and e=0, no free color is possible before the first free first touch while at least two parts are active: Lemma 1 would require a full column, and none could have been obtained before a free color without an extra token. Thus if the first free first touch occurs it must be after all but one part P have lost their last untouched columns through paid touches. At that time every touched column is partial, and all outside P columns are partial. If the outside whites are present in both layers, all whites lie in one component: the untouched P column links both layers, and each P white has an outside white neighbor in its layer. Every blue vertex sees both its white mate and a horizontal white neighbor, so no free force is possible. Paid first touches in P preserve these conditions while P is active. If the outside whites lie in just one layer, Lemma 3 forbids a free first touch. Thus f>=1 implies e>=1.

If f=2 and e<=1, then two free first touches occur in distinct parts. Immediately before the first, exactly two parts are active, by Lemma 1, and all earlier colors were paid (any earlier free force would have been a first touch while those two parts remained active). The first free touch is ordinary or whole-graph forcing, from a full column in one active part P to the other active part's last untouched column, say in layer l. Its full forcer required the sole extra token, so every other touched column is partial. Uniqueness of the horizontal target means every vertex outside P in layer l except the target was already blue. Immediately after the force all outside-P columns are partial blue in layer l. P is still active, and Lemma 3 prevents its free first touch even under further paid first touches in P. No extra token remains to break the barrier. This is a contradiction. Hence f=2 implies e>=2.

Combining e>=f with (1) proves Z_q>=N in the nonstar cases. The N-token upper bound matches. For stars with N>=3 the same oracle and active-part argument still gives f<=2; if f=2, the first free first touch occurred while both parts were active from a paid full column, so e>=1. Therefore (1) always gives at least N-1 tokens even without the |W|>=2 barrier. The star upper bound gives equality.

## 4. The sharper q=0 lower bound

We now allow *all* special offers and responses with q=0, without any restriction on the oracle. Suppose first that the entire play never reaches a state in which all columns outside some part P are full while P contains at least two untouched columns. Then a free first touch can only touch the last untouched column of its part: if P has >=2 untouched columns, at the beginning of the relevant move all those untouched columns and any outside whites are in C of Lemma 2; no first touch is possible before they cease to be untouched. If no outside white exists, this would be the excluded state. While >=3 parts are active no force exists by Lemma 1. Thus f<=2; the general token-charge argument in Section 3 applies verbatim (the uniform barrier holds for every response, including q=0). So the play pays at least N tokens.

It remains to consider a play that *does* reach a state of the excluded kind, at a time T with all outside-P columns full and at least two P columns still untouched. Fix this P and T. Throughout the prefix up to T, P has at least two untouched columns. No free first touch in P can occur before T: if it occurred after all outside whites had disappeared, choose instead the earlier first instant at which all outside-P columns became full. Thus take T to be that first instant for this P, still with >=2 untouched P columns. While outside whites exist, component integrity in Lemma 2 prohibits any such free first touch, and Lemma 1 gives the same conclusion while other parts are active.

Let a count free colors of vertices outside P before or at T, and p count tokens spent in P by T. We claim a<=p. All 2(N-|P|) outside vertices have been colored, so this gives the desired paid-token lower bound 2(N-|P|)-a+p>=2(N-|P|).

**Counting free outside colors.** During the initial interval of at least two active parts, every free color is the first touch of the last untouched column of the other active part, with P as the forcer's part (P has >=2 untouched and cannot be the target). At most one such free color occurs: it leaves P the only active part. If it occurs, uniqueness of its horizontal target empties that outside layer entirely, and a full P column already exists. Before it there were no free colors, hence that full column cost two paid tokens in P.

During the remaining interval of only P active, Lemma 2 says an outside free color empties its outside layer. Therefore there is at most one free outside color in each layer over the whole prefix, including the possible earlier free first touch. Thus a<=2.

**Charging them.** If a=0, trivial. If a=1, its forcer is in P, and no P first touch has been free; some P token is necessary. If a=2 and the initial multi-active interval contains a free outside color, it already required two P tokens as noted. Otherwise both free outside colors occur after only P is active, one in each layer. Before the first of them both outside layers have white vertices (the later free target in the other layer is still white). No P free color is possible throughout this earlier interval: while several parts were active Lemma 1 excluded P first touches, and after only P is active all P whites lie in C because both outside layers have whites. Horizontal forces to P are blocked by its >=2 untouched columns; a vertical force in P sees an outside white in the forcer's layer whenever its mate is selected. If C is omitted no P white is selected at all. Hence every P blue vertex before the first outside free color was paid. That first outside free color is horizontal from a P blue vertex; its vertical mate, if white, would also be in the selected C (the other outside layer still has white vertices). Thus the forcer must be full, costing two P tokens. This proves p>=a in every case.

All successful q=0 plays consequently require at least N tokens or at least 2(N-|P|)>=2(N-M) tokens, according to the two exhaustive cases. This proves Z_0>=min{N,2(N-M)}. Section 1 gives the matching upper bound. The exceptional star cases and k=1 were already handled there. QED.

## 5. Independent exact finite diagnostic

[Python minimax diagnostic](../sims/multipartite_prism_exact_agent29.py), blob 1fa227f8efb6e79e27a78af04ad3b326cd5deb46, uses literal vertex adjacency, component search, and canonicalization by same-size part permutations, column permutations, and layer swap. It does not use any of the counting lemmas.

For q=0 every possible free single recoloring is enumerated: if a force is legal on a returned union, it is legal in the target component, and each later force in a fixed returned union can instead select the current target component. Thus the singleton-component recurrence is exact.

For q=1, every possible paid move and ordinary force is enumerated. An offer of more than two components is no better than one of its constituent pairs, since the adversary may return any of the three responses of that pair. For each offered pair and each of its three nonempty responses, breadth-first search enumerates *all* strictly progressive endpoints of legal forcing sequences on the fixed induced subgraph; the player minimizes the subsequent value, the oracle maximizes. Nonprogress responses cannot improve the minimax value. This avoids any assumption that greedy full closure is optimal in the q=1 game. The finite recursion strictly decreases white count. All boards are exactly represented up to the stated graph symmetries.

Executed on 2026-12-04 (the original larger q=1 trial hit a time cap; the reproducible diagnostic deliberately uses the smaller domain):

    PASS q=0 instances=94 memo_states=811953
    PASS q=1 instances=24 memo_states=9167

q=0 covers all sorted size multisets with 2<=k<=4, each size<=5 and N<=13; q=1 covers 2<=k<=4, sizes<=3 and N<=8. This is supplemental validation, not an exhaustive reduction for the theorem.

## 6. Literature boundary

Prior cases and definitions: Fallat et al., *The q-Analogue of Zero Forcing for Certain Families of Graphs*, arXiv:2306.01138v1, pp. 19–22, Proposition 4.1, Theorem 4.2, Conjecture 4.4; journal DOI 10.1016/j.dam.2024.01.014. Extracted v1 text mirrored on ResearchGate was inspected on 2026-12-04. Direct journal page confirms the game rules but final theorem text is unavailable. Related known results include the PSD zero-forcing formula for complete multipartite base graphs and complete graph times paths (see *Positive semidefinite maximum nullity and zero forcing number*, https://journals.uwyo.edu/index.php/ela/article/download/1119/1119/1119 , Propositions 3.3–3.4). These base graph formulas do not by themselves establish the arbitrary complete multipartite prism theorem. Targeted searches for complete multipartite prisms, Cartesian products and PSD/q-zero-forcing yielded no explicit all-parameter theorem; this is bounded evidence, not definitive novelty certification. The base complete multipartite Conjecture 4.10 is a different question, not counted here. Request independent review of the multipartite extension, particularly the q=0 prefix charging, and do not increment the original problem count for this companion.
