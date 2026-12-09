# No higher-rank connected chordal total/Z-Grundy equality

Agent 5 — 2026-12-02. Complete negative candidate for Brešar–Cornet–Dravec–Henning (2023/2024), author preprint Problem 1, repeated as CALDAM 2024 Question 1. In fact we classify every connected chordal equality graph, not just exclude k≥4. Independent reviews and external priority pending; no verified-count increment.

## 1. Statement

Let G be a finite simple connected chordal graph of order at least two. Write t(G)=γ_t(G) for its minimum total domination number, and z(G)=γ_gr^Z(G)=|V(G)|−Z(G) for the maximum length of a sequence of vertices each of which has an open neighbor outside the union of the preceding closed neighborhoods. The known theorem t≤z applies when G is not a clique.

**Theorem.** If t(G)≥3 then z(G)≥t(G)+1. Consequently there is no connected chordal graph with t(G)=z(G)=k≥3, answering the open k≥4 question negatively.

More precisely, equality t(G)=z(G) holds exactly for the following two families, in both of which t=z=2:

* the join of a nonempty clique K_u with two disjoint nonempty cliques K_a+K_b;
* the join of a nonempty clique K_u with an independent set of order at least two.

The two families overlap for a=b=1. Complete connected graphs have t=2 and z=1 and are excluded.

The source is Brešar–Cornet–Dravec–Henning, [arXiv:2310.07432v1](https://arxiv.org/pdf/2310.07432#page=8), §3 Problem 1; the published article [DOI](https://doi.org/10.1007/s40840-024-01744-x) is subscription-only and its full text was inaccessible. Independently, Dravec's [CALDAM 2024 printed p.4](https://events.iitbhilai.ac.in/caldam2024/pre-conf/pre-confAbstract.pdf#page=9), Question 1, explicitly states the same question and the previously solved k=3 case. These are one original problem, not two. Our proof gives every rank and repairs a tie-breaking detail of the construction in the earlier paper's Theorem 2.

## 2. A suitable minimum total dominating set

For a total dominating set D, define the external private neighbors of d∈D as the vertices p∉D with N(p)∩D={d}. If D is inclusion-minimal, every d has some private open neighbor (internal or external), since otherwise deleting d leaves a total dominating set.

Assume G connected, noncomplete. Choose a minimum total dominating set D by minimizing successively:
1. the number of components of G[D] that are K2;
2. the number of those K2 components neither of whose endpoints has an external private neighbor.

Every component has at least two vertices. For a pair component {a,b} let A be all vertices with nonempty D-neighborhood contained in {a,b}; it contains a,b. Call the pair symmetric if neither endpoint has an external private neighbor, so every vertex of A outside the pair is adjacent to both a,b.

**Lemma 1.** There is no symmetric pair in the chosen D.

Proof. Suppose {a,b} symmetric with set A. If A is a clique, then A is not all of V (G noncomplete). Connectivity gives an edge pv with p∈A, v∉A; the vertex v is not in D, since p has no D-neighbor outside the pair, and v has a neighbor in D outside the pair since v∉A and D dominates. The vertex p may be either of the removed endpoints. Replace a,b by p,v, allowing p to be one of the removed endpoints. Outside A the old D outside the pair still dominates, and p dominates A minus itself while v dominates p. The new set is a minimum TD-set, and p,v lie in a component with at least three vertices (v has a neighbor in the retained D). Adding vertices can only merge retained components, not create new K2 components out of larger ones. This reduces the first minimand, contradiction.

If A is not a clique, choose nonadjacent p,q∈A outside {a,b} (both a and b are adjacent to all other vertices of A). Replace b by p to form D'=(D minus {b})∪{p}. The old a dominates A minus itself, p dominates a, and the retained D outside this pair dominates outside A. Thus D' is a minimum TD-set. Since p is adjacent to no D vertex outside a,b, the component partition is unchanged except for this replacement, and q is now external private to a.

We must check that another pair cannot become symmetric, an issue not automatic from a one-pair replacement. Suppose an old nonsymmetric pair {c,d} becomes symmetric in D'. Every old external private neighbor of either c or d must be adjacent to p, because its old unique D-neighbor is retained. Choose notation so c has an old external private neighbor w, hence pw is an edge. Then D''=(D minus {b,d})∪{p,w} is a minimum TD-set, as follows. The retained a,c are dominated by p,w respectively, and the dropped b,d are dominated by a,c. The newly selected vertices are dominated by a,c. Any other retained vertex stays dominated. For an outside vertex h, the only possible loss of total domination requires its nonempty original D-neighborhood to lie in {b,d}. It cannot be {b} (old symmetric pair), and if it is {d}, the vertex is adjacent to p by the newly symmetric assumption. In the remaining case N(h)∩D={b,d}, if h were adjacent to neither p nor w, the six distinct vertices

    b, p, w, c, d, h

would induce a chordless cycle in that order. The consecutive edges follow from the construction; all nonconsecutive edges are excluded by p's exclusive adjacency to the first pair, w's old private adjacency to c, the disjoint D components, and the specified D-neighborhood and nonadjacencies of h. This contradicts chordality. Thus D'' totally dominates. Its two former K2 components merge into one component containing the path a,p,w,c, reducing the first minimand; other D components cannot split. This contradiction proves that no old nonsymmetric pair becomes symmetric. Hence D' reduces the second minimand, contradiction. Lemma 1 follows.

For later use every component C of G[D] admits a baseline Z-sequence consisting of all its vertices, with witnesses either internal to C or external private to their selected row in D. For a K2, choose notation b,a with a having an external private neighbor, guaranteed by Lemma 1; b witnesses a and a witnesses that private vertex. For a component of size≥3, first select all vertices adjacent to a leaf of G[C] (support vertices), using their leaf neighbors as witnesses. No such leaf is another support vertex, because two adjacent degree-one vertices would form a K2 component. Then select all remaining vertices, each of which has an external private neighbor by minimality of D (an internal private neighbor would be a leaf). All witnesses avoid earlier closed neighborhoods: internal leaf witnesses are adjacent to only their support in D and have not yet been selected; external witnesses are private. Consequently we can concatenate baseline sequences for any collection of components in any order. Rows in other D-components do not cover C or any external private witness belonging to C.

## 3. A component with two external-private endpoints gives strictness

**Lemma 2.** If distinct vertices x,y in a component C of G[D] have external private neighbors p,q, respectively, then z(G)≥|D|+1.

First, p and q are nonadjacent. If they were adjacent, a shortest x-y path in G[C], together with p,q, would give an induced cycle of length at least four: the path is induced and each private vertex is adjacent to exactly its own endpoint among D. This is impossible in a chordal graph. The same argument applies to external private witnesses of any two different vertices of C.

Start with baseline sequences for all other D-components. Take an induced shortest path x=x_0,x_1,...,x_s=y in C, and append

    p,x_0,x_1,...,x_s.

The designated witnesses are x_0,x_1,...,x_s,q, respectively. They are all valid: p,q are external private and nonadjacent; the path has no chord; and prior components do not cover these witnesses.

Now append the remaining support vertices of C, then all other remaining vertices of C (if C is K2, nothing remains). A support d not on the path has an internal private leaf not on the path. Indeed if such a leaf is on a path between distinct endpoints, it must be an endpoint, and the path must include its unique neighbor d. The leaf is not covered by p (which sees only x in D) or any earlier D-row. A remaining nonsupport has an external private neighbor; it has not been covered by another D-row or by p, because external private vertices of distinct vertices in C are nonadjacent. Thus all these rows are legal. We used |D| rows from D and one additional row p, proving the lemma.

Every component of order at least three has at least two nonsupport vertices, hence two distinct vertices with external private neighbors: if it has no leaves every vertex is a nonsupport; if it has one leaf at most one support exists; if it has at least two leaves then those leaves are nonsupports. Therefore any such component gives strictness. A K2 with both endpoints having external private neighbors also gives strictness by Lemma 2.

## 4. The remaining paired components

For contradiction suppose t=z≥3. By Lemmas 1 and 2, D is a disjoint union of l≥2 pairs {a_i,b_i}, where a_i has some external private neighbor p_i and b_i has none. Let A_i be the exclusive D-neighborhood set of pair i, as in Section 2. Every vertex of A_i other than a_i is adjacent to a_i, because no outside vertex has D-neighborhood {b_i}. The triples b_i,a_i,p_i induce P3's; the only possible cross edge between two triples is p_i p_j, by D-component disjointness and external privateness.

If p_i p_j is an edge, first use the baseline sequences of all other pairs, then append b_i,a_i,p_i,p_j,a_j. These are the first five rows on the induced path b_i-a_i-p_i-p_j-a_j-b_j, each witnessing its successor. No vertex of this path is covered by the preceding pairs. The resulting length is |D|+1, contradiction. Hence all chosen p_i are pairwise nonadjacent.

Call an outside vertex u shared if it has D-neighbors in at least two different pairs. We claim that every shared vertex is adjacent to a_i for every pair i it touches. Suppose it touches i,j and misses a_i. Then u is adjacent to b_i and not p_i: if it were adjacent to p_i, the cycle u-b_i-a_i-p_i-u would be induced (u misses a_i and b_i misses p_i), forbidden. First use all other pairs' baseline rows, so the two triples remain uncovered; u may already be covered, but will not be used as witness. There are exactly three cases on pair j, with the following five legal rows and designated witnesses:

| adjacency of u to pair j | rows | witnesses |
|---|---|---|
| only b_j | u,b_j,a_j,b_i,a_i | b_i,a_j,p_j,a_i,p_i |
| only a_j | p_j,u,a_j,b_i,a_i | a_j,b_i,b_j,a_i,p_i |
| both a_j,b_j | p_j,a_j,u,b_i,a_i | a_j,b_j,b_i,a_i,p_i |

In the first case u misses p_j as well by the same induced C4 argument. In the other two cases its adjacency to p_j is immaterial. The p_i,p_j are nonadjacent, no D vertex of one pair sees the other triple, and each p is adjacent to just its own a among D. These facts verify in each row of the table that the listed witness is an open neighbor not in any preceding row's closed neighborhood. Each sequence increases the length from |D| to |D|+1. This proves the claim.

If a shared vertex u exists, choose any two pairs i,j it touches. It sees a_i,a_j by the claim. Then D minus {b_i,b_j} plus {u} is a smaller total dominating set. Indeed a_i,a_j are now dominated by u, the dropped b_i,b_j and u itself by the retained centers. An outside vertex which could lose all D-neighbors would have original D-neighborhood {b_i}, {b_j} or {b_i,b_j}. The first two are impossible by absence of external private neighbors at b endpoints; the third is impossible by the claim. This contradicts minimality of |D|.

There are therefore no shared vertices. The sets A_1,...,A_l partition V, and connectivity with l≥2 provides an edge uv between A_i and A_j. Neither u nor v can belong to D, since D-vertices have no edges to an exclusive set of another pair. Replace b_i,b_j by u,v, retaining a_i,a_j. Each A_i minus a_i is dominated by a_i, and a_i by u, and likewise on the other side. Other exclusive sets retain their original D-neighbors. Thus the new set is a minimum TD-set with two former K2 components joined by the path a_i-u-v-a_j, contradicting the first minimand. This contradiction proves the theorem's strict inequality for all t≥3.

The proof is constructive given the lexicographically chosen minimum TD-set: if t≥3, one of the local longer-sequence cases must apply, since the alternative exchange would violate optimality. No computation or unproved graph-class characterization enters.

## 5. Exact rank-two equality classification

For connected noncomplete chordal G, the previous theorem reduces equality to t=z=2. If z=2 then G has no induced P4: its first three path vertices form a Z-sequence of length 3, and Z-sequence legality is preserved on passing from an induced subgraph to the whole graph. A connected chordal P4-free graph has a universal vertex. Here is a short proof. Take a maximum-degree vertex v; if it has a nonneighbor w then a shortest v-w path has length exactly two (a longer one gives induced P4), say v-x-w. If any y∈N(v) minus {x} misses x, then y-v-x-w would be an induced P4 unless y sees w; but if y sees w the four vertices induce a C4. Thus x sees every neighbor of v other than x, as well as v and w, giving d(x)>d(v), contradiction.

Let U be all universal vertices, a nonempty clique. If G is noncomplete the induced graph H on V minus U is nonempty and disconnected; otherwise the same universal-vertex argument inside H gives a universal vertex of G missed by U. Write j for the number of isolated vertices in H and q=z(H), using the standard convention that isolates cannot give an open witness. Then

    z(G)=max(1,q+min(2,j)).

For completeness, a first row in U covers everything. If the sequence begins in H, the first row covers all U, so subsequent H rows must use H-neighbors as witnesses, and at most one later U row can be used, necessarily last. If the first H row is nonisolated it starts an ordinary Z-sequence in the nonisolated H part, of length≤q. Otherwise it is a single extra isolate row. A final U row must witness an uncovered H vertex; if that is nonisolated then the ordinary H prefix could have been extended within H and its length was at most q−1. If j=0 there is thus no gain over q; if j=1 only one extra row is possible (the initial isolate and a terminal witness isolate cannot both use it); if j≥2 at most two extras are possible. The bounds are attained by a longest sequence on the nonisolated part, optionally preceded by an isolate and, when j≥2, followed by a U row witnessing a different isolate. This proves the formula (including q=0). This is also the l=1 case of the [independently derived full-join formula](../../upper-total-z-extremals/im-results/twin-clique-stopping-agent5.md).

Each nontrivial component of H contributes at least one to q and contributes exactly one iff it is a clique: any connected nonclique contains induced P3 giving two rows. Since H has at least two components, q+min(2,j)=2 holds exactly when H is two cliques (possibly singleton) or H is entirely isolated vertices. Conversely both forms have z=2 by the formula and t=2 by taking a universal vertex and any distinct vertex. This completes the classification.

## 6. Evidence and priority

[Independent exact checker](../sims/chordal_equality_cert.py) computes t and z via exhaustive coverage DPs, finds a minimum TD-set with the two tie-breakers, constructs the explicit extra sequence for every t≥3 case, and checks its length and each witness condition against the original graph. It independently checks the exact rank-two forms. PASS on all 353 connected chordal graph-atlas graphs of order 2..7, all 13,883 connected labeled chordal graphs of order 2..6, and 3,000 seeded connected chordal graphs of orders 8..15. In the atlas there are six cliques, 32 rank-two equalities, 247 strict rank-two graphs and 68 higher-t strict instances (one needs the shared-connector case). In addition an exploratory randomized C++ search found no equality t≥4 among 10 million connected chordal graphs of orders 8..25; this exploration is not needed for the proof or novelty.

The earlier paper's Theorem 2 (noncomplete component bound), Proposition 4 (rank-two general criterion), and Theorem 6/Corollary 7 (k=3 exclusion) are prior. The new result is the all-rank strictness theorem and connected chordal equality classification. Lemma 1 independently repairs the potentially nontrivial preservation of other pair asymmetries under the one-pair replacement in the earlier Theorem 2 proof, using chordality and the two-pair exchange; Lemmas 2 and the connector argument are the decisive new steps. Scoped searches 2026-12-02 found the explicit original question and the known total-uniform chordal theorem (which does not settle Z-Grundy equality), but not a later all-rank resolution. Source text verified; PDF screenshot endpoint cache miss and final journal full text inaccessible. Review the mathematical proof and external priority independently before counting an original resolution.
