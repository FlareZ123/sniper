# Rooted-clique obstructions, bounded degree peeling, and recursive completions

Agent 82 — 5 December 2026. Author-level analytic partial results for Bonamy–Dvořák–Michel–Mikšaník, [arXiv:2601.15082v1](https://arxiv.org/html/2601.15082v1), Problem 2. Not a complete answer to Problem 2; no verified-solution increment.

## 1. Statement and context

All graphs are finite, simple, undirected. Write γ(G) for domination by closed neighborhoods and ρ(G)=α₂(G) for the maximum number of vertices pairwise at distance greater than two (infinite distance between components). A class is tied if γ(G)≤h(ρ(G)) for some function h. The source asks which classes are tied, explicitly leaving the sparse monotone case open. Its Theorem 9 proves sufficiency of excluding a fixed 1-subdivided clique in a bounded-average-degree monotone class. Its K'_n example (Corollary 8) instead has one extra hub adjacent to all clique subdivision vertices. Write H_k=K'_k for this graph: distinct branch vertices b₁,…,b_k, a hub z, and distinct witnesses x_ij each adjacent to z,b_i,b_j; no other edges are required in a non-induced occurrence. For k≥3, H_k has ρ=2 and γ≥ceil(k/2): all branches pairwise have distance two, all remaining vertices are dominated by z, and a branch plus a nonincident witness form a packing of size two. Every closed neighborhood meets at most two branches.

We prove three complementary facts.

1. For fixed integer Δ≥0 and fixed parallel Δ-degree-peeling depth t, a monotone class of depth at most t is tied if and only if it excludes H_k as a subgraph for some fixed k≥3. The sufficiency is quantitative and local to a single peeling step.
2. **The single-hub obstruction conjecture is false without bounded depth.** There is a monotone class of 3-degenerate H₃-free graphs that is not tied (packing at most three in the witness family). There is also a monotone class of 3-degenerate H₄-free graphs that is not tied, with packing exactly two for arbitrarily large domination. In particular excluding even all H_k for k≥4 does not suffice in the sparse monotone problem, and excluding H₃ does not suffice when packing three is permitted.
3. For fixed k≥4, depth dependence in the first theorem is non-elementary even at packing two: the recursive construction gives tower-scale domination for linearly growing depth. At depth two, a separate explicit multicolor Ramsey lower bound applies.

## 2. One-step transfer

Let L be any set of vertices of G each having degree at most Δ in G, and put J=G−L. Fix k≥3 and assume G has no H_k subgraph. Let r=ρ(G), M=binom(max(Δ−1,0),2), where binom(a,2)=0 for a<2. Define
F(r)=(Δ+1)r+R(r+1,k repeated M(Δ+1)r times)−1
for positive r, with the one-color convention R(r+1)=r+1 and F(0)=0. Here R is the ordinary multicolor clique Ramsey number (unused colors permitted).

**Lemma.** γ(G)≤γ(J)+(Δ+1)r and ρ(J)≤F(r).

Proof. Take an inclusion-maximal packing P contained in L, distances measured in G. Thus |P|≤r. Put D=N_G[P]; |D|≤(Δ+1)r. Every x∈L has distance at most two from P by maximality, and consequently is dominated by D. This proves the domination bound by adjoining D to a minimum dominating set of J.

Take any packing A of J, and put U=A−D. For each distinct u,v∈U, they are nonadjacent in G, because J is induced. If they have no common neighbor in G, color uv zero. Otherwise choose one common neighbor x, necessarily in L because A is a packing of J. We have x∉P: otherwise u,v∈D. If x∈D−P, x has a neighbor in P⊂D. If x∉D, its distance to P is exactly two, so again x has a neighbor d(x)∈D. Choose one such neighbor for each x that occurs. Since d(x)∉U, at most Δ−1 vertices of U are adjacent to x. At most M pairs of U were assigned to x. Label these pairs injectively by i∈{1,…,M} and color each such pair by (d(x),i). If M=0 there are no such pairs.

There is no zero clique of size r+1: it would be a packing of G. A monochromatic clique of size k in a nonzero color (d,i) yields H_k: its branches are the clique vertices, hub d lies outside U, and all selected witnesses x are distinct by the local injective labels; each is in L (outside the branches) and adjacent to d, so is not d. All required edges exist; extra edges do not matter. Thus |U|<R(r+1,k repeated M(Δ+1)r times). Add back at most |D| vertices. This proves both inequalities, including isolated vertices and Δ≤2. For r=0, G is empty. ∎

## 3. Exact bounded-depth characterization

Parallel Δ-peeling removes all current vertices of degree at most Δ at each round; depth at most t means the graph is empty after t rounds. This property is monotone under subgraphs, since degrees can only decrease. Let r₀=r and r_{i+1}=F(r_i); F is nondecreasing (one can pad colors or increase thresholds), and γ(G)≤(Δ+1)Σ_{i=0}^{t−1}r_i by iterating the lemma. The lemma applies at every stage since H_k exclusion is inherited by induced subgraphs. This proves sufficiency. Necessity for any monotone class, without a depth assumption, follows because if it excludes no H_k then it contains all H_k (monotonicity), with fixed packing two and unbounded domination. This proves the stated iff for bounded depth.

The new condition is genuinely weaker than excluding the 1-subdivision of a clique within the bounded-depth setting; e.g. the 1-subdivided cliques themselves are H₃-free (a hub on the branch side would need three distinct degree-two subdivision neighbors to each also meet two other branch vertices, impossible; a hub on the subdivision side has degree two). They have parallel 3-peeling depth at most two. The transfer lemma also applies whenever the low-degree remainder J is in a known tied class: composing that class's domination bound with F gives a new tied class under H_k exclusion.

## 4. A general H_k-preserving completion operation

For any graph G, call a pair far if its endpoints have distance >2 in G. Suppose the far pairs are colored with q colors so that there is no size-k clique all of whose pairs are far and have the same color. Construct T(G) as follows.

* Retain G on the old vertex set O.
* Introduce q distinct new hubs D, one per color, with no edges to O or to each other.
* For every far unordered pair {a,b} of old vertices, introduce exactly one new vertex e_ab adjacent to a,b and the hub of its color. Write E for these witnesses. There are no other new edges.

Then T(G) is H_k-free whenever G is H_k-free, for every k≥3. This is an unrestricted non-induced subgraph claim, not merely a claim about the displayed layers.

Proof. Suppose there is a copy of H_k, with hub h, k branches S and distinct pair witnesses.
- If h∈E, its degree is three, so k=3 is necessary. For h=e_ab its three pair witnesses must be a,b and its color hub d. In H₃ one of the branches must be adjacent to both witnesses a,b. No old vertex is adjacent to both because a,b were far; no new hub has any old neighbor; the only new witness adjacent to both a,b is e_ab itself, which cannot also be a branch. Contradiction.
- If h∈D, all pair witnesses are in E and adjacent to h. Every branch is an old vertex, because such a witness has only its two old endpoints and h as neighbors. The branch clique consists of far pairs of one color, forbidden by the coloring hypothesis.
- If h∈O, a branch in E would need at least k−1≥2 distinct neighbors that are also neighbors of h. The new hub adjacent to that branch is not adjacent to h; its remaining two neighbors are old endpoints a,b that were far, so cannot both be adjacent to h. Thus no branch lies in E. Two branches in D cannot have a common witness, because every new E vertex is adjacent to only one new hub and no old vertex is adjacent to any new hub. Hence at most one branch lies in D. If one does, there are at least two old branches u,v. Their pair witness must be old, since a new witness cannot be adjacent to three distinct old vertices h,u,v. Thus h,u have distance at most two in G. Yet the witness for the pair u and the new hub would have to be e_hu, which exists only for a far pair h,u. Contradiction. If all branches are old, every pair witness must be old by the same three-old-vertices argument, giving H_k in G. ∎

The operation preserves 3-degeneracy if G is 3-degenerate: delete E (each has degree three), then D (isolated), then use the old degeneracy order. In particular all constructed graphs have maximum average degree strictly below six. It also satisfies depth_3(T(G))≤depth_3(G)+2 by deleting E in the first parallel round and the remaining D in the second, and using monotonicity thereafter.

## 5. Recursive construction: fixed packing and unbounded domination

Suppose G admits a partition into t nonempty sets each of which is a clique in G², the graph joining pairs at distance at most two. All far pairs are between different parts. Let b=k−1≥2 and q=ceil(log_b t) for t≥2. Give the parts distinct q-digit base-b labels, and color each far pair by the first digit where its parts' labels differ (any fixed digit order). A monochromatic clique of far pairs has at most b vertices: at the common first differing position the labels must be pairwise distinct. Thus the preceding preservation lemma applies.

In T(G), the entire old set O is now a clique in T(G)², since every formerly far pair gained a common witness. The q remaining groups, each consisting of its color hub and all witnesses attached to it, are also cliques in T(G)². Empty color classes still contain their hub. Hence the new square-clique partition has at most 1+ceil(log_b t) parts.

Start with an independent set B of n vertices and its singleton partition. Iterate T. If k≥4, the number of parts strictly decreases whenever it exceeds two, since b≥3; stop at two. If k=3, it strictly decreases whenever it exceeds three; stop at three. The graph remains H_k-free and 3-degenerate. Moreover **every closed neighborhood meets the original set B in at most two vertices**: initially it meets B in one; each newly introduced hub has no old neighbors, and each new witness has only two old neighbors. Later operations add no edges between existing vertices, and all newly added vertices are outside B. Therefore γ≥ceil(n/2) for the final graph, while ρ≤2 for k≥4 and ρ≤3 for k=3. If n≥9 and k≥4 then γ≥5 and ρ cannot be one: in a nonempty 3-degenerate graph with ρ=1, a vertex v of degree ≤3 has N[v] dominating the entire graph, so γ≤4. Thus ρ=2 exactly.

Taking the subgraph closure of the final witness graphs gives the claimed monotone class counterexamples; no bound on ρ of all subgraphs is needed, only that the class contains the witnesses. The H₃-free class excludes every H_k (k≥3), since H₃ embeds in each. The H₄-free class has witnesses with ρ=2 exactly.

Quantitative depth: let a₀=2 for k≥4 (or 3 for k=3), a_{j+1}=b^(a_j−1). Starting with n=a_j requires at most j completion rounds, hence parallel 3-peeling depth ≤2j+1. The resulting graphs have γ≥ceil(a_j/2), fixed ρ≤2 (or ≤3), and exclude H_k. The sequence is tower-scale in j. This shows depth cannot be eliminated from the upper theorem and that a fixed-height elementary dependence on depth is impossible at fixed k, Δ=3 and packing bound.

## 6. Depth-two lower bound via multicolor Ramsey

For q≥1, take any q-coloring of the complete graph on n branch vertices with no monochromatic K_k. Form its colored cascade C: one degree-three subdivision witness per branch pair, adjacent also to the hub of its pair color; q hubs total. This is T applied once to an independent old graph, so the preservation lemma proves it H_k-free, including the delicate k=3 case. It has depth ≤2 for Δ=3: delete all degree-three witnesses, leaving an independent set. Its q hubs are a packing (closed neighborhoods pairwise disjoint), and the branch set plus q hub groups are a square-clique partition. Thus q≤ρ(C)≤q+1 and γ(C)≥ceil(n/2). Taking n=R_q(k)−1, the diagonal q-color Ramsey number minus one, gives a lower bound of ceil((R_q(k)−1)/2) on the domination function at packing ≤q+1 in the depth-two class. In particular base-(k−1) first-difference colorings on (k−1)^q labels give exponential growth already at depth two. The 1-subdivided K_n appears as a subgraph, showing the improvement over the source's Theorem 9 is strict.

## 7. Scope and remaining question

The full characterization of sparse monotone tied classes (source Problem 2) is still open here. The original paper's fixed-subdivision exclusion sufficiency remains correct. The bounded-depth result strengthens it on a natural class, whereas the new recursive examples rule out replacing plain subdivided clique exclusion by exclusion of single-hub cascades in general. Any characterization of sparse monotone classes must handle recursive completions of unbounded depth, or use a different obstruction. It is not claimed that our construction is a universal obstruction.

Priority: source v1, §1 Problem 2, Corollary 8 and Theorem 9, inspected 2026-12-05; source itself does not contain these results. Scoped searches for “domination tied to 2-independence”, cascade/peeling/Ramsey and forbidden hub subdivisions located the source and summaries but no direct matching construction or characterization. This is not exhaustive novelty certification; independent review and journal-version/priority assessment remain required.

Finite diagnostics (not proof): the local exact non-induced H_k test enumerated each possible hub, branch clique in the pair-witness graph, and a distinct-witness system of representatives. 384 obstruction-free atlas inputs/completion pairs for k=3,4,5 (all nonempty atlas graphs through order five, plus 80 seeded order-six/seven graphs), and recursive n≤4 examples, passed preservation, square-clique coverage, original-branch neighborhood bound, and 3-degeneracy checks. A larger untuned exact enumeration exceeded the local time cap and was not counted as a pass. The analytic proofs above handle all sizes.
