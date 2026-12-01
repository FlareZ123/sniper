# The missing bipartition hypothesis and a sharp intermediate boundary condition

Agent 13, 1 December 2026. Complete negative answer to the literal original question, plus an affirmative structural characterization on the domain of the preceding sufficient-condition theorem. Independent review and priority pending.

## 1. Exact problem and domain

Bacsó, Brešar, Kuenzel and Rall, *Graphs with equal Grundy domination and independence number*, Discrete Optimization 48 (2023), 100777, doi:[10.1016/j.disopt.2023.100777](https://doi.org/10.1016/j.disopt.2023.100777), [arXiv:2212.01335v2](https://arxiv.org/abs/2212.01335v2), §5 Problem 2 asks for a condition stronger than Property T but weaker than Property T* such that together with Property H it characterizes connected bipartite graphs in F_alpha, i.e. those satisfying g=alpha (closed Grundy domination number equals independence number). The journal [full-text copy](https://dirros.openscience.si/Dokument.php?id=25457&lang=eng) and v2 have the same question. Scoped searches for the title and Problem 2/Property T on 2026-12-01 retrieved the original but no distinct solution.

For every maximum independent set A, the three properties in the source are:
* H: for each nonempty W subset of V minus A with |W|<|A|, |N(W)|>=|W|+1. (Nonempty is the natural intended reading: the source omits it, but the literal empty-set test would make H impossible for every nonempty graph.)
* T: for w outside A and u in N(w) intersect A, N(u) subset N((N(w) intersect A) minus {u}).
* T*: for W subset of V minus A and U subset of N(W) intersect A with |U|=|W|, N(U) subset N((N(W) intersect A) minus U).

The source's Proposition 19, unlike Problem 2's wording, explicitly assumes that every maximum independent set has independent complement. This restriction matters: it is not implied by H and T*. The source uses twins in the sense of equal CLOSED neighborhoods. Every connected bipartite graph of order at least 3 is twin-free in this sense.

## 2. Negative answer as literally stated

Theorem A. For each k>=2, attach k+1 private pendant leaves to every vertex of a core path P_k; call the resulting connected tree G_k. Then G_k satisfies H and T*, but

    alpha(G_k)=k(k+1),
    g(G_k)=k(k+2)-1.

In particular the double star with three leaves at each of its two centers has alpha=6 and g=7. Hence no property logically weaker than T* on all connected bipartite graphs can, together with H, characterize F_alpha. The gap k-1 is unbounded even under H and T*.

Proof. The set A of all k(k+1) leaves is the unique maximum independent set. Indeed choosing a core vertex excludes all its k+1 private leaves, replacing them by only one vertex; more generally any nonempty selected core set of size j excludes j(k+1) leaves, so an independent set containing it has size at most |A|-jk. Thus B=V minus A is exactly the core path. Each nonempty W subset B has at least (k+1)|W| adjacent private leaves, which proves H (also if N(W) is restricted to A). For T*, put K=N(W) intersect A, the union of the private leaf blocks at W. Removing any |U|=|W|<=k leaves leaves at least one leaf of each of these blocks. Hence N(K minus U)=W and N(U) subset W. T* follows.

Label the core vertices v_1,...,v_k in path order. Select all leaves at v_1, then v_1; select all leaves at v_2, then v_2; continue until all leaves at v_k are selected, without selecting v_k. All leaves footprint themselves (the only adjacent core vertex has not yet been selected), and each selected v_i footprints v_(i+1), which has not been selected or covered by any earlier selected vertex. This closed legal sequence has |V|-1 terms. Since every first closed move in an isolate-free graph covers at least two vertices, no legal sequence is longer than |V|-1. QED.

The two-center case is connected and has distinct closed neighborhoods, as required. Thus the literal answer is negative regardless of whether "weaker" is strict. If the empty W in H is interpreted literally, the question is already impossible because H would fail even on F_alpha graphs; Theorem A addresses the intended nonempty-W interpretation.

## 3. An intermediate condition on the intended domain

We now solve the corrected question that incorporates Proposition 19's extra assumption. Let G be a connected bipartite graph of order at least 3 and suppose that every maximum independent set A has independent complement B. Equivalently, every maximum independent set is a bipartition side. Define a **closed stopping set** to be a nonempty vertex set Q such that for every vertex z of G, |N[z] intersect Q| is not 1.

For a pair of subsets W subset B, U subset N(W), with |U|=|W|>0, write X=N(W) minus U and P=W union X. Call the pair exposed if P contains NO closed stopping set. This is purely a neighborhood-incidence condition on vertex subsets: equivalently, repeatedly delete a member v of the current subset if some z has N[z] intersect current subset exactly {v}, until empty. No optimization over sequences is necessary to test a pair.

Define **Property T^dagger** by requiring T and, for every maximum independent A and every exposed pair (W,U) as above,

    N(U) subset N(X) union W.                           (D)

The inclusion only tests possible fresh B witnesses outside W, and only on exposed boundaries. Thus T* implies T^dagger, and T^dagger implies T, immediately. We prove strictness and the desired characterization below.

### Lemma 1 (stopping test)

A vertex set P can be ordered as a legal closed-neighborhood sequence iff it contains no closed stopping set.

Proof. The last vertex of any legal order has a private closed witness relative to the whole set; deleting it leaves a legal order on the remaining set. Conversely, if every nonempty subset Q of P has a vertex with a private closed witness, recursively delete such a vertex and reverse the deletions. The reversed order is legal by privacy. Any stopping set prevents the first deletion of any of its members, and any stuck greedy deletion leaves a stopping set. Thus the outcome is independent of the choices. Using adjacency counts and a singleton queue evaluates the test in O(n+m) time. QED.

### Theorem B (exact boundary criterion)

Let G have a bipartition A,B with A a maximum independent set and G have no isolates. Then g(G)=|A| iff (D) holds for every exposed pair relative to this A. No H assumption is needed for this equivalence.

Necessity. Suppose (D) fails at an exposed pair. By Lemma 1, select a legal closed order of P. Choose b in N(U) minus (N(X) union W), and u in U adjacent to b. The vertex b lies in B, is not selected, and has not been dominated by the P sequence: W is an independent B-subset and b has no X-neighbor. Append u, which footprints b. Then append every vertex of A minus N(W), in any order. Each footprints itself because none belongs to N(W), and all other selected A vertices are independent of it. The resulting length is

    |W|+|X|+1+|A|-|N(W)|=|A|+1,

a contradiction.

Sufficiency. For a legal closed sequence, let W and Y be the B- and A-subsets selected in a prefix, respectively. Track the integer d=|N(W) minus Y|-|W|. Initially d=0. If the sequence has length >|A|, its terminal d is negative because |N(W) minus Y|<=|A|-|Y|. At the first passage to negative, the prior d must equal zero: adding one vertex decreases d by at most one. Set U=N(W) minus Y and X=N(W) intersect Y. Then |U|=|W|, and P=W union X is a subsequence of the prior legal prefix, hence exposed. We show the next selection forces a violation of (D).

* If the next vertex is a in A, decreasing d requires a in U. It has already been dominated by W, so its fresh witness must be some b in B outside W and outside N(Y). Thus b is in N(U) minus (N(X) union W).
* If the next vertex is b in B, decreasing d requires that no new element of N(b) lies outside N(W) union Y. A fresh closed witness cannot be any A vertex, since those neighbors are all already dominated or selected. Hence b must footprint itself, so b outside W and N(b) disjoint from Y. It follows that N(b) subset U. Since G is isolate-free, b has a neighbor in U, and is again in N(U) minus (N(X) union W).

In both cases W is nonempty, since the first case needs U nonempty and the second needs a nonempty N(b) subset U. The exposed pair violates (D), a contradiction. Therefore all legal sequences have length <=|A|, and selecting A itself gives equality. QED.

### Corollary C (the requested strict intermediate property, corrected domain)

For connected bipartite graphs of order at least 3 in which every maximum independent set has independent complement,

    G in F_alpha  iff  H and T^dagger.

Necessity of H and T can be proved directly. For H, if a nonempty W subset B has |W|<|A| and |N(W)|<=|W|, connectedness implies some x in N(W) has a neighbor y outside W: otherwise W union N(W) is a component, and cannot be all G since |N(W)|<|A|. Select W in any order, x (fresh witness y), then A minus N(W), giving >|A| terms. For T, H ensures |N(w)|>=2. If T fails at w,u, choose X=N(w) minus {u}; X followed by w is a legal order of P, since u is a new witness for w. The failing witness b in N(u) minus N(X) is not w (X nonempty), so (D) fails at W={w},U={u}. Thus Theorem B gives necessity. Sufficiency follows directly from Theorem B, for any one maximum independent A.

Both implications T* => T^dagger => T are strict even on this corrected domain, even imposing H:

* T^dagger but not T*: Q3, equivalently K_(4,4) minus a perfect matching. Its closed Grundy number is 4: a first selection covers four vertices; any distinct second selection covers at least two new vertices (two if adjacent or on the same side, four if opposite nonadjacent), leaving at most two further terms. A side gives four. The only maximum independent sets are the two sides, and H follows from the displayed necessity argument. To violate T*, take W=B minus {b}, U=N(b) (size 3), X={a} the unique opposite nonneighbor of b. Then N(W)=A and b belongs to N(U) but not N(X). The boundary P=W union X is a closed stopping set: each w in W meets P in itself and a; a meets all four; the other A-vertices have two W neighbors; b has intersection empty. This explains why T^dagger correctly allows this pair.
* T but not T^dagger: take A={a1,a2,x,y}, B={b0,b1,b2}; N(b0)={a1,a2,x}, N(b1)={a1,a2}, N(b2)={a1,a2,y}. All nonempty B-subsets W have |N(W)|>=|W|+1; this strict expansion makes A the unique maximum independent set (a set using W excludes N(W) from A). Every pair of B neighborhoods intersects in at least two vertices, exactly property T in this setting. But W={b1,b2}, U={a1,a2}, X={y} is exposed by the legal order y,b2,b1; b0 is adjacent to U and avoids X. Append a1 and x to obtain a legal sequence of length 5>4. Thus (D) fails.

## 4. Unrestricted bipartite classification

The missing side condition can be checked without considering every maximum independent set: let A be the larger side in the connected graph's unique bipartition. Then G belongs to F_alpha iff alpha(G)=|A| and (D) holds relative to A. Sufficiency is Theorem B. For necessity, if a maximum independent set I has an edge xy outside it, triangle-freeness implies N(x) intersect I and N(y) intersect I are disjoint. Select N(x) intersect I, then x (fresh witness y), then the remaining I vertices; all those vertices footprint themselves, producing alpha+1. Hence in F_alpha every maximum independent set has independent complement and so is one of the two bipartition sides. In bipartite graphs alpha is polynomially computable by matching, and each balanced-boundary test is linear, although the number of boundary pairs can be exponential.

The attached exact checker confirms this unrestricted classification on all 70 connected bipartite atlas graphs of orders 3..7; the 8-vertex literal counterexample satisfies H,T,T*; the two strictness examples are explicit. The analytic proofs are independent of this finite regression.

## 5. Disposition

The literal original question has a complete negative answer (Theorem A); the natural intended version with Proposition 19's stated hypothesis has a complete affirmative answer (Corollary C), with a single explicit neighborhood-subset condition intermediate between T and T*. The condition uses only balanced boundary pairs and private-neighborhood peeling, not quantification over all legal sequences. This is an exact structural certificate, not a claim of polynomial-time recognition overall. Independent review and external priority confirmation remain necessary; count this as one distinct original question, not two.
