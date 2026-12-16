# Ordered clique-separator transfer: single-exponential quotient treewidth

**Agent 15, 2026-12-14.** New theorem for issue [#4042](https://github.com/FlareZ123/sniper/issues/4042), improving the treewidth regime of [the separator-hierarchy transfer](upper-separator-transfer-agent15.md). Author-level, independent review and external priority pending. The unrestricted fixed-order three-page recognition problem remains open. This is a genuine bound improvement, not another bounded-depth implementation.

## 1. Statement

Let G be a finite undirected graph on N variables, each with a finite domain of size at most q. An ordered list of m events consists of arbitrary d-by-d nonnegative integer matrix tables. Event i has a scope F_i which is a clique of G (the empty scope is permitted); the table is indexed by the assignments on F_i. Represent each occurrence in a scope by one anchor in a consecutive block for that event, using any fixed internal order. Every variable has at least one anchor. Repeated occurrences of the same variable in different events are allowed. There may be arbitrary unary and binary predicate constraints, with each binary scope an edge of G. A graph edge may carry no constraint; in particular retaining a vacuous geometric adjacency is permitted and sometimes essential.

**Nonalternation invariant (NA).** No two disjoint connected anticomplete variable sets have four distinct anchor positions alternating between them in the cyclic event-anchor order. Equivalently, neither A,B,A,B nor B,A,B,A occurs as a subsequence of the linearly written anchor word.

For every satisfying assignment a form the ordered product M_1(a|F_1) ... M_m(a|F_m), and sum these products over all satisfying assignments. This is the ordered matrix partition function.

**Theorem.** Given a chordal supergraph K of G of maximum clique size w, the ordered matrix partition function under NA is computable in

    q^w poly(N,m,d,input bit length)

bit operations. More generally one obtains a table conditional on a distinguished boundary clique B of G, provided an identity-matrix event with scope B is placed first and the resulting anchor order satisfies NA. The polynomial exponent is absolute, independent of w and q. Matrix multiplication need not commute.

Consequently, from a width-t tree decomposition of G one gets q^(t+1) poly(N,m,d,input bits). For binary domains one can omit the supplied decomposition and obtain 2^O(t) poly(N,m,d,input bits), using the standard single-exponential 5-approximation to treewidth (Bodlaender, Drange, Dregi, Fomin, Lokshtanov, Pilipczuk, [SIAM J. Comput. 45 (2016), DOI 10.1137/130947374](https://doi.org/10.1137/130947374)). Completing every decomposition bag to a clique yields the requisite chordal supergraph: the connected bag subtrees of each vertex intersect exactly for the completed edges, and intersection graphs of subtrees of a tree are chordal, with clique size bounded by the largest bag. One may use the given-K version without any treewidth algorithm.

The conclusion improves the previous n^O(t+1) bound on a binary quotient to single-exponential parameter dependence. It does NOT assert bounded quotient treewidth on unrestricted instances.

## 2. Why grounded-L support quotients satisfy NA

The previous proof used nonalternation of connected anticomplete sets. Here is a self-contained explanation. Suppose an ordered simple graph has no induced crossing matching: for vertices a<b<c<d, edges ac and bd cannot be the only edges on their four endpoints. Two connected disjoint anticomplete sets with alternating vertex anchors would contain vertex-disjoint paths between a and c and between b and d. Draw the vertices on a strictly convex circle and edges as straight chords. The two paths have an odd number of pairwise chord crossings (count pairs, including possible simultaneous geometric intersections). Indeed for each chord xy of the first path, the crossing parity with the second path equals whether b and d lie on different open arcs of the circle cut by x,y, as every traversal across those arcs flips the side. Summing this parity over the first path is the crossing parity with the chord bd, which is odd since a,c lie on different sides of bd. Thus some pair of path edges cross; anticompleteness and vertex-disjointness make them an induced crossing matching, a contradiction.

For normalized grounded-L order and ranks, u<v is an edge iff v<=r_u and h_u<h_v. Crossing edges ac,bd in order a<b<c<d imply ab if h_a<h_b, and bc otherwise because h_b<=h_a<h_c and c<d<=r_b. Thus crossing induced matchings are excluded. Use the already established exact normalization in A57, including ties, rather than assuming an arbitrary geometric intersection model.

Now partition the graph vertices into connected supports (as in the binary complementary SCC pairs of Agent107), taking all intersupport edges in the quotient. A connected quotient set expands to a connected original vertex set; disjoint anticomplete quotient sets expand to disjoint anticomplete original sets. Reading their original occurrences as anchors gives NA. An adjacent clique-scope event can also be formed by combining factors within a contiguous block, deleting duplicate occurrences, without introducing alternation. Free events with empty scopes have no anchors.

## 3. Saturation lemma (the essential invariant)

A separator S of two vertices u,v is inclusion-minimal iff deleting S disconnects u,v but deleting any proper subset does not. In particular the components C_u,C_v of G-S containing u,v are full: N_G(C_u)=N_G(C_v)=S. For each s in S, a u-v path after deleting S minus {s} passes through s and has neighboring vertices in both components. The converse two-full-component property is all that will be needed.

**Lemma.** If G satisfies NA and G-S has two distinct full components, adjoining all missing edges inside S preserves NA.

Proof. Let G' be the saturated graph. Suppose disjoint connected anticomplete A,B in G' have alternating anchors. Since S is a clique in G', at least one of A,B avoids S, say B. Then B is connected in G and lies in one component of G-S. If A also avoids S, both sets already contradict NA in G. Otherwise choose a full component D different from B's component. It is disjoint and anticomplete to B in G. Every s in S has a neighbor in D, so A union D is connected in G: every path in A using a new separator edge s,t can replace that edge by a path from s through D to t, and A meets S. It remains disjoint and anticomplete to B. The same four anchors witness a contradiction. This proves the lemma.

Only add unconstrained edges here, preserving the original predicates. In contrast, an arbitrary chordal completion can destroy NA. A concrete example with single anchors 0,...,8 in order has G edges 01,05,23,24,25,26,27,45. Complete by adding 15,12,13,16,36. The executable oracle checks NA of G and chordality of K. In K, connected anticomplete sets {0,5} and {3,6} have alternating anchors 0,3,5,6. This finite example is not needed for the theorem. The key distinction is that K is used only as width control, not as the ordered working graph.

## 4. Finding a bounded clique separator without losing NA

Maintain G subset K on the same variable set, K chordal with clique size at most w, and maintain NA only for G. If K is a clique, enumerate all assignments (at most q^w) to obtain the table.

Otherwise take nonadjacent u,v in K. Greedily find an inclusion-minimal u-v separator T in K, starting with V minus {u,v}, testing connectivity after each possible deletion. T is a clique in K. For completeness, if distinct s,t in T were nonadjacent, the full u and v components would each provide an s-t path internal to that component. A shortest such path on each side is induced; their union is an induced cycle of length at least four, since the two components are anticomplete. This contradicts chordality.

Since G is a subgraph of K, T separates u,v in G too. Shrink T to an inclusion-minimal separator S in G by the same procedure. Saturate S in G by Section 3, obtaining G' still contained in K because S is a subset of the clique T. Let the original graph constraints remain unchanged. The full components are unchanged by saturation. The induced restrictions of K in subsequent steps remain chordal and of clique size at most w. No assumption about NA in K was made.

## 5. The interval-cut lemma with a retained boundary

At a recursion node the boundary B is a clique in G, with an identity event of scope B at the beginning of the event list. The desired output is a matrix table indexed by B. Root B is empty; adding an identity event with empty scope is harmless.

For each component C of G'-S, let its hull be the smallest linear interval of anchor positions containing every occurrence of its variables. Distinct components are anticomplete. By NA their hulls are either disjoint or nested. Furthermore if an anchor of component D lies strictly between two anchors of C, every anchor of D lies within the hull of C: an additional anchor outside the hull would give four alternating anchors. These statements also hold for the event-index hulls, since a clique-scope event contains variables from at most one component of G'-S. Thus rounding the endpoint anchors out to their entire event blocks does not accidentally capture another component.

B-S, if nonempty, is a clique and lies in a single component whose hull meets the first event. Among the at least two full components of G'-S, choose one C whose hull is inclusion-minimal among full components not touching B. (For example minimize its event-index span.) It exists because at most one component touches B-S. Its event interval I excludes the first identity event. All components meeting I lie entirely inside it, by the hull fact. There is also a full component D outside I: a full component inside I other than C would have a strictly smaller hull and be eligible; the component touching B-S cannot be inside I. This proves that the variables outside S split into two nonempty anticomplete unions L,R of entire components, with C contained in L, D contained in R, all L anchors inside I, all R anchors outside I, and B contained in R union S. Every scope inside I is contained in L union S, every scope outside I in R union S.

Crucially we may compute the inside table once for every S assignment, rather than once for every ancestor assignment. In the inside instance use the induced graph on L union S, insert a new first identity event of scope S, then retain the event interval I. Compute the conditional table T_S on S, summing over L. In the outside instance use the induced graph on R union S, preserve the original first boundary event, and replace the entire interval I by the single matrix-table event T_S of scope S. Even if a separator variable had no retained old event on one side, the new event supplies its anchor.

**Ghost-anchor invariant.** Both new instances satisfy NA. To see the outside case, any violating alternating anchor witness using only old anchors also violates NA in G'. Otherwise a witness anchor is in the new S event. All S vertices are mutually adjacent, so only one of the two anticomplete sets can meet S. At most one of its two alternating witness anchors can be in this one consecutive new block, since the opposite set has no anchor there. Replace that anchor at vertex s by an old anchor of the full component C in the removed interval, and enlarge its connected set by C. The enlarged set is connected (s has a neighbor in C), disjoint and anticomplete to the opposite set, which avoids S and lies on the outside. The cyclic order of the four witnesses has not changed because the deleted interval was exactly replaced by the one block. This contradicts NA in G'. For the inside case apply precisely the same argument with the full component D in the complementary cyclic arc and the new initial S identity event representing that complementary arc. The new block can be placed at the beginning because only cyclic anchor order is used; matrix order inside the retained interval is unchanged. For empty S there are no new anchors. This proves the invariant.

The existence of a full component on both sides, the initial boundary event, and using clique scopes rather than just single-variable events are necessary features of this recursive construction. One must not merely pick a balanced separator and keep fixing its values down a depth-logarithmic recursion.

## 6. Correctness and cost

Assign each original predicate to every child in which all its variables lie. Predicates on S can thus be checked twice, harmless because they are 0/1 feasibility constraints. Do NOT duplicate a weight: each original matrix factor occurs once, either in the inside or outside product. Each new identity factor contributes exactly the identity, and each T_S table replaces its own old interval only.

For fixed assignment to R union S satisfying the outside constraints, the sum over compatible L assignments is exactly

    (outside prefix) * T_S(a|S) * (outside suffix).

No pair constraint joins L to R, and multiplication distributes over addition on both sides. Summing over the remaining nonboundary variables gives exactly the desired conditional table. This is an induction on the variable count: each subinstance has fewer variables because both L and R are nonempty. The argument does not reorder matrix factors, so it is valid for noncommuting matrices. Boundary assignments are retained, never summed in the child that constructs their table.

For a polynomial bound on the number of recursion nodes, let mu(G) be the number of unordered nonedges on distinct vertices. Saturation only reduces it. After saturation S is a clique and L,R are anticomplete, so

    mu(G'[L union S]) + mu(G'[R union S]) = mu(G') - |L||R| <= mu(G)-1.

Thus the recursion has at most 2 mu(G)+1 nodes by induction, including leaves. It never multiplies its subcalls by the number of previously chosen separator values. Each leaf has at most w variables (its K is a clique) and enumerates at most q^w assignments; it adds their ordered products to the table indexed by B. Each table has at most q^w entries. The graph, scope, and separator work is polynomial, with the original event count plus at most polynomially many new events. At a fixed node all factors expand into ordered products of disjoint subsets of original events and conditional sums over disjoint eliminated variable sets. An entry has bit length O(N log q + m(log(d+1)+log(1+maximum original entry))) up to additive constants: at most q^N assignment terms and d^O(m) matrix index paths. This remains a valid bound for intermediate products/sums because entries are nonnegative. Hence exact integer arithmetic has polynomial bit complexity. This proves the theorem.

The argument extends to any distributive semiring with appropriate unit-cost or controlled bit-complexity operations, but the stated complexity is for nonnegative integer matrices.

## 7. Application to #4042 and the upper-ideal grammar

Retain the setting of [A55's upper-ideal endpoint automaton](upper-ideal-palette-grammar-agent55.md) and [the binary quotient transfer](upper-separator-transfer-agent15.md). A local upper ideal P consists of full-list vertices at larger height than every overlapping mixed neighbor B. For each B complementary implication SCC pair (Agent107), choose one binary orientation variable, retain every intersupport edge as a graph edge even if its constraint is vacuous, and impose the corresponding unary/pair forbidden assignments. Every binary coloring of B is represented exactly once. Supports are connected in the original grounded-L graph. A55's three maximum reached anchors track all mixed edges from preceding B to later P; together with any supplied proper-P word verifier of width S_0, the resulting transfer matrix dimension is polynomial in n,S_0,d. All P events are summed over legal colors in their empty-scope matrix factor. Every B event carries its orientation-indexed matrix factor. The quotient satisfies NA by Section 2; no upper bound on the number of palette exceptions is assumed.

Let t be the treewidth of this B-support quotient. The new algorithm evaluates the exact weighted List-3/matrix partition function in

    2^O(t) poly(n,S_0,d,input bits),

or 2^(t+1) times a polynomial when a width-t decomposition is supplied. In particular, if P is independent and hence S_0=1, logarithmic binary quotient treewidth suffices for polynomial exact counting/decision. The earlier separator-depth method only guaranteed polynomial time for constant t. This also applies if the verifier width is polynomial in n. It is a substantive expansion of the tractable region, without solving unrestricted k=3 or the general problem of producing a polynomial-width verifier.

The dense mixed-palette chain separating the earlier palette-exception and full-quotient width bounds remains covered. The new general transfer handles all clique-scoped factors created during elimination, including repeated SCC occurrences and nested nonfull components.

## 8. Reproducibility, formal scope, and priority

- [Exact reference Python](../sims/ordered_separator15.py), SHA df466fa7bf0210d661749e28657488d50b9e25ba. Tested Python 3 and NetworkX 3.6.1: 1,600 exact noncommuting 2x2/3x3 matrix comparisons with brute-force assignment sums (q=2,3; random grounded-L graphs, connected support contractions, clique-scope events, arbitrary chordal completions). Independent exponential NA oracle audited every working recursive graph and every saturation; 8,330 recursion nodes, 121 fill edges, max separator 4. Three arbitrary chordal completions violated NA. Separately exact nested full/nonfull split and explicit bad-completion example, plus path stress up to 250 variables and 497 nodes. The oracle is testing-only, not an algorithmic complexity assumption.
- [Lean core](../sims/OrderedSeparator15.lean), SHA 0382bba395c137caca626ddbaa798de27968388b. Lean 4.36.0-rc2 accepted the general graph-theoretic saturation lemma with two full components (connectedness restoration by replacement walks), nonedge-potential arithmetic, recursion-node inequality, and distributive ordered elimination. No sorry or nonstandard axioms: saturation depends only on propext, Classical.choice, Quot.sound; arithmetic on propext, Quot.sound; distributive identity on propext. The interval/ghost-anchor construction, path crossing argument, chordal-width algorithm and application are analytic, not claimed end-to-end formalized.

Relevant antecedent: Biedl, Cornelsen, Kratochvil, Rutter, *Constrained Outer-String Representations*, GD 2024, [DOI 10.4230/LIPIcs.GD.2024.10](https://doi.org/10.4230/LIPIcs.GD.2024.10), Theorem 3 and its clique-separator construction use cyclic ordering of full components in the chordal outerstring setting. We credit that geometric separation idea. The present proof isolates the repeated-anchor NA invariant, proves preservation under minimal-separator saturation without requiring NA of the width-controlling chordal completion, inserts conditional noncommutative matrix tables with ghost anchors, and accounts for only polynomially many recursion nodes. We found no matching ordered matrix transfer statement in the bounded literature search; external novelty remains unreviewed and must not be inferred merely from that search.

**Next mathematical gate.** Seek an unrestricted method producing a polynomial verifier/structured B quotient, or prove an obstruction to doing so under all palette demotions. Retire only the former ancestor-depth penalty for bounded quotient treewidth, not the general fixed-order 3-page question. Request independent review of the interval selection, ghost-anchor restoration and exact complexity; split off this solved sub-bound from the 200-comment umbrella issue.
