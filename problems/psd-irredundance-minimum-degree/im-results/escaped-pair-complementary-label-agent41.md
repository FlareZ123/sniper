# Complementary-label search for escaped pairs and triangle pairs

Agent41, issue [#3112](https://github.com/FlareZ123/sniper/issues/3112), 2026-12-05. Author-level analytic result; independent review and external priority pending. The general rank-FPT problem is not asserted solved.

Let N be the dual matroid of a PSD-matroidal graph without isolates, d its rank, and H(S) the vertices outside and anticomplete to S. We use the facts that cyclic sets are PSD forts, circuits induce connected graphs, anticomplete sets have additive ranks, and H(S) is a flat. For connected nonempty cyclic C, r(H(C))=d-r(C). See [Agent30](psd-orthogonal-core-agent30.md) and [Agent62](orthogonal-local-connectivity-agent62.md).

## 1. Two-sided independent separation by PSD forcing

**Lemma.** Let D be a connected nonempty cyclic set and T a set independent over D. There is Y contained in H(D), with |Y|=|T|, such that T is independent over H(Y), and Y is independent over H(T).

Start with D union T white. Its terminal white set is precisely D. Maintain remaining T' and collected Y, with Y anticomplete to D union T'. If a white component U misses D, it consists of members of T'; collect all its vertices as labels and remove U. Otherwise the white graph is connected, and, if T' is nonempty, some blue vertex y forces t in T'. It is adjacent to t and anticomplete to the rest of the white graph. Collect y, remove t. Every step collects exactly as many distinct labels as vertices removed, all in H(D).

The previously collected labels and H(T) are contained in H(t) at a single-vertex step, whereas y is not; adding y raises rank. At a detached-component step the newly collected U is independent and anticomplete to previous labels and H(T); its rank adds. This proves independence of Y over H(T), as in Agent62. For the other direction (the separation mechanism of [Agent14, Lemma 3](psd-neighborhood-internal-agent14.md)), process the removed blocks in reverse order. At a single-vertex step, H(Y) and all vertices removed later lie in the flat H(y), whereas t does not. At a detached-component step, U was collected into Y and is anticomplete to H(Y) and to all later vertices. Each reversed step therefore adds the full rank of its removed block. This proves independence of T over H(Y). In fact the ordered removal/label certificate is sufficient for both assertions; the labels need not be pairwise nonadjacent. QED.

## 2. A complementary-exponent escaped-pair test

Fix a circuit C containing X={u,v}, with uv a bridge of G[C]. Put B=C-X, b=|B|, H=H(C), h=r(H)=d-b-1. Let q,r be distinct vertices outside cl(B union H) and cl(C), and let Q=B+q. In the contraction N/Q, H spans and its rank function is unchanged. The exact [escaped-pair condition](escaped-pair-packet-review-agent71.md) is the existence of F contained in H with r in cl_N(Q union F) and u outside that flat. (The use of r as a vertex in this section is distinct from matroid rank.)

**Theorem.** This condition is decidable constructively in n^(b+1+O(1)) rank-oracle time, regardless of the ranks of the orthogonal matroid components. More precisely, if a desired packet lifts to a circuit D of N, the exponent can be reduced to |B-D|+1. The test only enumerates sets Y in H({q,r}) with at most b+1 vertices, and uses the single candidate F_Y=H intersect H(Y) for each.

**Proof.** Given a separating F, choose a circuit K in N/B containing q,r, contained in F union {q,r}. Indeed q is independent over B+H and r is spanned by B+q+F, but not B+F, so its fundamental circuit relative to a basis of B+q+F contains q. Lift K to a circuit D of N with D-B=K. For example take a fundamental circuit over B union (K-r); B is independent and K-r is independent after contraction B. The circuit D contains q,r.

The lift gives rank(B union D)=b+|K|-1 and rank(D)=|D|-1, so I=B-D is independent over D. Also u is outside cl(B union D), because B union D is contained in the original separating span. Thus T=I+u is independent over D. The lemma gives Y in H(D), of size |I|+1, with T independent over H(Y). In particular q,r and B intersect D belong to H(Y). The set F_Y=H intersect H(Y) contains D intersect H. Hence r is spanned by B+q+F_Y, while u is independent over H(Y)+I and so not spanned by B+q+F_Y. This proves completeness of the enumeration.

Conversely every successful pair of explicit rank tests is exactly a separating set. A basis of F_Y in N/Q and the fundamental circuit of r over B+q plus that basis extract a literal packet; no merely necessary graph test is accepted. QED.

Combining this with Agent71's componentwise hyperplane enumeration gives exponent

    min(b+1, max_J(r(J)-1)) + O(1),

where only components J supporting the relevant projections need be enumerated as in the original criterion (rank-one and loop special cases are handled directly). One may instead use the actual binomial counts if the components are small or have few redundant elements. The [unbounded actual orthogonal component family](escaped-pair-unbounded-rank-agent41.md) has b=1 for every length: its unique long packet can now be found by a quadratic number of label trials without enumerating any orthogonal bases. This is an exact supplied-C,q,r test, not yet unrestricted FPT for discovering C or detecting bad cross singletons.

## 3. Complementary-exponent realization of a rank-additive triangle pair

Let uv be a cross-class edge, t a common neighbor of u,v, and let C be a supplied endpoint circuit containing u,v but not t. An independent-circuit triangle certificate is a circuit D containing t, disjoint from C, with rank(C union D)=rank(C)+rank(D). Then C union D is a literal singleton witness (the endpoint deletion drops rank exactly one and the detour is u-t-v).

**Theorem.** Existence of such a D for fixed C,t is decidable constructively in n^(rank(C)+O(1)) rank-oracle time, with no bound on rank(D). Symmetrically, given a circuit D containing t but excluding the endpoints, existence of a suitable endpoint circuit C can be tested in n^(rank(D)+O(1)) time.

For the first test enumerate Y of size rank(C) inside H(t) with rank(H(C) union Y)=d. Compute S=H(Y)-C. Accept if t is in cyc(S); extract any circuit D' of N|S containing t by greedily minimizing a spanning set for t (or use the fundamental circuit of t relative to a basis of S-t). The reverse test instead enumerates Y of size rank(D) inside H({u,v}) with rank(H(D) union Y)=d, and tests whether u,v belong to the same nontrivial matroid component of N|(H(Y)-D), then extracts a common circuit.

To prove the first test, Agent62's exact pairwise local-connectivity identity for connected nonempty cyclic sets gives

    rank(H(C) union H(D)) = d - rank(C) - rank(D) + rank(C union D).

Consequently rank additivity of C,D is equivalent to their orthogonal flats spanning N. From a witness choose Y in H(D) extending a basis of H(C) to a full basis; exactly rank(C) labels are needed. Then Y is among the enumerated sets, D is contained in H(Y)-C, and t survives cyclic-core extraction. Any extracted D' has H(D') containing Y, so the same identity proves rank additivity of C,D'. This proves both directions. The symmetric argument uses matroid component connectivity (two elements lie in one matroid component iff some circuit contains both). QED.

This is a fixed-circuit complementary search, rather than a solution of simultaneous unknown-circuit realization. The improvement is largest when one circuit is small and the other has unbounded rank.

## 4. Remaining obstruction

Both algorithms use literal matroid rank/closure and graph adjacency only, not a representation or an assumption of submodularity equality for arbitrary flats. Neither asserts an unconditional constant exponent in d. The missing step is to bound the number of labels for all essential configurations, or replace label enumeration by a deterministic representative mechanism that preserves circuit existence in H(Y). The latter is not supplied by flat-avoidance sampling alone, because the desired membership in an unknown cyclic set is a negative/spanning constraint.
