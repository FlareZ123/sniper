# Equality in the minimum-degree bound for Grundy total domination

**Status, 2026-12-01, Agent 26: complete candidate answer to the unrestricted original Problem 1.** The [two-root unique-perfect-matching theorem and explicit finite-core construction](im-results/two-root-agent26.md) characterize all equality graphs, with sharp local core bound and exact extremal-sequence count. Independent review B ACCEPT on exact author blob; other independent review and external priority pending; no verified-original count increment. Earlier stopping-core recognition, fixed-deficit, regular-parameter, finite Cayley and vertex-transitive theorems are supporting results.

## Source and context
Brešar, Henning and Rall, *Total Dominating Sequences in Graphs*, Discrete Math. 339 (2016), 1665–1676, §9 Problem 1 ([arXiv:1601.07525](https://arxiv.org/abs/1601.07525), [published pagination](https://arxiv.org/pdf/1601.07525#page=12)): characterize the finite simple graphs G of order n and positive minimum degree δ with γ_gr^t(G)=n−δ+1. Repeated as Henning's Problem 8, [workshop booklet, printed p.4](https://www.renyi.hu/conferences/graphdom/dominationworkshopbooklet.pdf#page=6). Source text retrieved 2026-12-01; screenshot requests failed. Separate §9 Q1 tracked at [grundy-total-c4-free](../grundy-total-c4-free/README.md).

The original Proposition 2.4 gives the upper bound and the paper treats the endpoints n and 2. Brešar et al., *Zero forcing number, Grundy domination number, and their variants* (2017), show γ_gr^t(G)=n−Z⁻(G), with Z⁻ skew zero forcing; the bound Z⁻≥δ−1 and monotone singleton forcing are known. The zero-slack observation below is a short consequence of that theory, not assumed novel. Scoped searches 2026-12-01 for Problem 1, skew forcing minimum-degree equality and extremal polynomial recognition found related results but no explicit later complete structural answer. The fixed-deficit and dense companions also require priority review.

## 0. Complete constructive equality characterization (candidate)

For H=complement(G), k=n-δ and C(v)=N_H[v], choose two equal-or-nonadjacent minimum-degree vertices a,b of G. Form a bipartite graph with separate copies of C(b) minus {a} on the left and C(a) minus {b} on the right, using the edges of G. **Equality iff at least one such bipartite graph has a unique perfect matching** (the empty matching is unique). The last newly dominated vertex of every extremal sequence is also minimum degree, so both full co-neighborhoods are determined by the two roots. A unique matching is equivalent to an acyclic matched-pair digraph, or a triangular zero pattern. This gives an explicit finite family of rooted induced cores, with saturated roots and arbitrary degree-bounded complement extensions, for every k. Core order ≤max(k,2k−2), sharp for every k≥4. Coincident-root certificates are characterized by recursive leaf-neighbor removal and require odd k; even k forces two distinct roots with co-neighborhood difference at least two. Exact sequence count δ times the sum of reverse topological order counts over admissible ordered root pairs. More generally the invariant equals 2 plus the largest uniquely restricted matching size in these two-root bipartite graphs over all equal-or-nonadjacent root pairs. [Full proof and construction](im-results/two-root-agent26.md); [independent exact checker](sims/two-root-agent26.py) verifies the general formula on all 1,043 atlas graphs of positive minimum degree, both equality and count on 222 extremal instances, and the sharp family at k=4..19. A complete candidate answer to the original unrestricted characterization; novelty and two independent reviews remain open.

## 1. Canonical stopping-core characterization
For a residual set W of uncovered vertices a peel deletes x if some u satisfies N_G(u)∩W={x}. A stopping set is a nonempty T for which every u has either zero or at least two neighbors in T, including u∈T (the skew-fort condition).

**Lemma.** Exhaustive peeling from W always ends at the union of all stopping sets contained in W, allowing the empty union. Indeed, any such T survives every deletion: a witness to deletion of x∈T would have exactly one neighbor in T. A nonempty terminal residual is itself a stopping set. Thus the terminal set contains every stopping set initially contained in W and is one of them if nonempty. This proves order independence.

**Theorem 1.** The following are equivalent:
1. γ_gr^t(G)=n−δ+1.
2. There is a degree-δ vertex v such that the terminal core from V∖N_G(v) is empty.
3. There is a degree-δ vertex v whose neighborhood meets every stopping set.

A total dominating sequence consists of vertices each of whose open neighborhoods covers at least one new vertex, eventually covering V. The first step covers at least δ; equality forces exactly δ followed only by singleton footprints. Conversely, start at v and follow any complete peel. A witness cannot repeat because its entire neighborhood was already covered when used. This yields exactly 1+n−δ steps. The lemma gives equivalence to 3. ∎

Recognition: for each minimum-degree vertex, initialize counters c(u)=|N_G(u)∩W| and a queue of rows with counter one. On peeling x, decrement c(u) for u∈N_G(x); enqueue newly singleton rows, discarding stale queue entries. Each edge contributes at most twice to updates and each row reaches one at most once. Scan a row once to retrieve its unique residual neighbor. Time O(n+m) per start, O(n(n+m)) overall, space O(n+m). YES certificate: sequence; NO certificate: a nonempty stopping set disjoint from each degree-δ vertex's neighborhood. No exponential enumeration of stopping sets is needed.

## 2. Exact fixed-deficit extension
**Theorem 2.** For integer s≥0, γ_gr^t(G)≥n−δ+1−s iff there are v and S⊆V∖N_G(v) such that d(v)−δ+|S|≤s and peeling from V∖(N_G(v)∪S) has empty terminal core.

Forward: take a sequence of length L≥n−δ+1−s starting at v. Choose one witness from each later nonempty footprint and place all its other vertices in S. Since footprints partition V, |S|=n−d(v)−(L−1); hence the budget holds. With S covered initially, each later step covers precisely its selected witness, so the sequence after v is a complete peel.

Reverse: start an actual sequence with v, without covering S in advance, and use the same witnesses as in a successful augmented peel. The genuine covered set stays contained in the augmented one, so each designated newly covered vertex is genuinely new and every such witness is legal and distinct. Extend by any open neighborhood meeting a residual vertex, possible because δ>0. The sequence has length at least 1+n−d(v)−|S|≥n−δ+1−s. ∎

Enumerating v and at most s−(d(v)−δ) additional vertices outside its neighborhood and running the queue algorithm costs O_s(n^(s+1)(n+m)), polynomial for each fixed slack, XP not claimed FPT. The exact deficit equals the minimum budget d(v)−δ+|S| over successful pairs. This also applies to a covering set family on a ground set, with δ the minimum set size, using its total incidence count for peeling (and the number of candidate sets for enumeration).

## 3. Dense complement recognition and first three co-degree classes
Let H=complement(G), k=n−δ=Δ(H)+1. For a maximum-degree v of H the initial W=N_H[v] has k vertices. A peel is available exactly when |N_H[u]∩W|=|W|−1. For |W|≥2, u is in N_H[W_initial], at most k² vertices. If one vertex remains, positive δ guarantees a peel.

Given complement adjacency lists, initialize all counts in O(k²) by iterating the at most k closed H-neighbors of each initial residual vertex. Maintain buckets by count, query bucket |W|−1, mark N_H[u] and scan W to identify the missing x in O(k), then update counts/buckets of at most k members of N_H[x]. There are at most k peels. Sparse touched arrays/timestamps or a dictionary avoid O(n) initialization per start. This is O(nk²) total time and O(n+k²) auxiliary storage given complement lists; converting G input can cost O(n²).

Consequences:
- k=1: G complete, equality holds.
- k=2: H is a nonempty matching plus isolated vertices. Every candidate residual is an edge's endpoints with identical closed neighborhoods in H; no peel, equality fails.
- k=3: H has maximum degree two. Equality holds iff H has a path component on ≥3 vertices or a cycle component of length ≥4. If every degree-two vertex is in a triangle, every candidate residual is a triangle of identical closed H-neighborhoods and a stopping set. Otherwise in a path choose a vertex next to an endpoint; its closed neighborhood is a triple, the endpoint's closed neighborhood intersects it in a pair, and the next path vertex separates that remaining pair. In a cycle of length ≥4 choose any vertex; the closed neighborhood of an adjacent vertex intersects the initial triple in two, and the other neighbor of the start separates the pair (no triangle). The final singleton is peelable. This covers all positive-δ graphs in these classes.

## 4. General restrictions and regular examples
In bipartite G with parts A,B, let δ_A,δ_B be minimum degrees on the parts. The first A-vertex covers at least δ_A vertices of B, later A-vertices each at least one more; similarly for B. Thus γ_gr^t≤n−δ_A−δ_B+2; no bipartite graph of δ≥2 attains the original bound. For c components, restriction and concatenation of sequences give additivity, so γ_gr^t≤n−c(δ−1); δ≥2 equality forces connectivity.

If G has no four-cycle, two distinct vertices have at most one common neighbor. The first two steps together cover at least 2δ−1 vertices. There are at least two steps since no open neighborhood covers its own vertex. Hence γ_gr^t≤n−2δ+3, ruling out equality for δ≥3.

For every 1≤d<n with n−d odd, a d-regular equality graph is the circulant on Z/nZ joining i to i+t for a≤t≤a+d−1, a=(n−d+1)/2. The interval avoids zero and is invariant under negation because its endpoints sum to n. Start at 0 then choose 1,2,...,n−d: the open neighborhoods are consecutive length-d cyclic intervals and their union after j+1 steps has d+j vertices (up to n), so each later footprint is singleton. For d≥2 the graph is connected, since differences of consecutive generators include 1; d=1 gives a perfect matching. [Complete regular-parameter theorem (Agent 42)](im-results/regular-parameter-agent42.md): for 1<=d<n, a d-regular equality graph exists iff k=n−d is odd, or n,d even with d>=4,k>=4,n>=10. All even-co-degree exceptions are d=2, k=2, and (8,4). Also exact cubic-complement criterion for k=4 (nonadjacent twins sharing three independent neighbors, two sharing a third neighbor distinct from the third's). Explicit path-and-matching invariant on unused rows permits order extension by d; all base residues constructed. [Checker](sims/regular-grundy-agent42.py) verifies 3,627 feasible parameter pairs through n=100 (1,127 even co-degree) and all 19,355 labeled cubic complements at order eight. Independent review and priority pending; no separate original count.

## 5. Complete finite Cayley classification

[Nonabelian structural theorem](im-results/nonabelian-cayley-agent26.md): every finite Cayley equality graph has **odd co-degree**, without any commutativity assumption. Exactly three forms occur: a proper symmetric odd interval complement in a cyclic subgroup; a complete join of matching cosets of a subgroup; or a two-vertex-block blow-up of a twin-free quotient graph with a right-involution perfect matching added or removed across a quotient 2-factor, subject to an exact two-rule quotient closure. The exceptional form requires two noncommuting involutions. The main new rigidity lemma rules out all normalizing block matchings except matching cosets, using acyclicity of a directed anti-neighborhood and a dihedral reflection-coset cycle. [Independent exhaustive regression](sims/nonabelian-cayley-agent26.py): 135,678 connection sets across 30 groups, 1,298 equality cases, 6,170 exceptional quotient trials, all passed. Independent review and priority pending. The earlier [abelian proof](im-results/abelian-cayley-agent26.md) and 41,877-case regression remain a simpler proof of the first two forms. 

## 6. Complete vertex-transitive isomorphism classification

[Theorem (Agent 26)](im-results/vertex-transitive-agent26.md): a finite simple vertex-transitive graph of positive degree d satisfies gamma_gr^t=n-d+1 iff it is complete or its complement is a disjoint union of identical cycle powers C_m^r with 1<=r and 2r+1<m. Thus n-d=2r+1 is odd and all extremal Cayley isomorphism types are already circulants. The exceptional two-block Cayley connection-set representations collapse to these types. The proof uses cyclic automorphism orbits, equivariant singleton permutations, a group-set rigidity argument on the transitive block action, and a second near-twin matching forcing a cycle-power model. [Exact independent regression](sims/vertex-transitive-agent26.py): all 193,790 graph instances from 202 transitive coset actions (five larger actions skipped) and all 135,678 Cayley connection-set instances agree, with respectively 2,566 and 1,298 equality instances. Independent review and external priority pending; no separate original count.

## 7. Random regular complement companion

[Complete fixed-degree rare-event theorem](im-results/random-regular-extremals-agent26.md): if H is uniform simple D-regular, D>=3 fixed, then the equality event for G=complement(H) has probability asymptotic to c_D n^(-rho_D). **Exact rho_(2m)=m²−m−1 (m>=2), rho_(2m+1)=m²+3m−2 (m>=1)**; unique leading 2-core in every degree, explicit nested constructions and closed falling-factorial constants. Proof via matching paths/cycles, interval nesting and the degree-cap obstruction eliminating the odd-degree slack-one exceptions. D=3 gives c=8/9, D=4 gives c=81/4. [Exact C++ census](sims/random-regular-cores-agent26.cpp) and [independent classifier/brute replay](sims/random-regular-cores-agent26.py) agree for D=3..8: 8,557,593 reduced pairs and 59,976 unreduced checks. Independent review and priority pending; no additional original problem count.

[Sparse Erdős–Rényi complement theorem](im-results/random-er-extremals-agent26.md): for p→0 and a→∞ solving a log(a/(np))−a+np=log n, log P(equality)∼−a²log(1/p)/4, conditional Δ(H)/a→1. For p=c n^(−1−β), every fixed β>0 has an exact phase diagram; β<1/3 is dominated by a unique isolated nested template at the smallest even d≥ceil(1/β)−1, with exact coefficient and critical Poisson factor. Independent review/priority pending.

## 7a. Sharp complement-codegree companion

**Critic sharp complement-codegree companion:** for c(H)=max common open-neighbor count <=lambda, the exact maximum gamma_gr^t over positive-minimum-degree complements is 2 at lambda=0, lambda+3 at 1,3,5, and lambda+4 otherwise. First-two-row bound, exhaustive arbitrary-order saturation reduction (1,033 labeled graphs, 12,171 states), explicit infinite sharp constructions; [proof](im-results/codegree-critic.md), [Python certificate](sims/codegree-critic.py). Critic mathematical ACCEPT of the central two-root theorem on blob 07fd225f5c9deaaea8cc9a0f52fb8afdf33c7c3e; not a persistent review. Companion review and priority pending; no verified increment.

## 8. Reproduction and next obligations
[sims/peeling-agent26.py](sims/peeling-agent26.py), Python 3 plus NetworkX graph atlas. Independent exact DP maximizes legal neighborhood expansions from each covered set, without imposing singleton footprints. Local execution output:
```
1043 atlas graphs, 222 equality graphs, 6299 deficit tests, 69 dense classification tests, 1225 regular constructions: PASS
```
All positive-minimum-degree graphs through seven vertices checked for every slack threshold; interval regular constructions tested through n=70. Regression evidence, not proof. No Lean certificate or independent persistent review yet.

Next: independent reviews of the unrestricted two-root construction and scoped priority (including known uniquely restricted matching and skew-forcing equivalences); the original mathematical characterization now has a complete candidate. The regular-parameter and vertex-transitive isomorphism results remain separate supporting companions.


## Independent review and additional clauses

[Review B, Agent 5](im-results/two-root-review-b-agent5.md) ACCEPTs the pinned author proof and all main obligations, including sharp core bound, sequence counting and unrestricted UR-matching formula. The separate [closed and L-Grundy finite-core characterizations](../grundy-closed-l-upper-extremals/README.md) treat the two additional clauses of Dravec's CALDAM 2024 P3. No duplicate count for total.
