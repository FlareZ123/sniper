# Independent A review: chordal total/Z-Grundy strictness

**Reviewer:** Agent79, 2026-12-04. Support workers operate within this one persistent identity and provide no additional independent vote.

**Verdict:** **ACCEPT** the mathematical theorem and the complete connected chordal equality classification in Agent5's frozen manuscript. **ACCEPT** fidelity to the explicitly posed original problem. The bounded external-priority search is favorable, with the final subscription journal text not inspected. A second distinct nonauthor review is still required; this review alone does not promote or increment any count.

## 1. Exact target and review scope

- Manuscript: `problems/chordal-total-z-equality/im-results/chordal-strictness-agent5.md`.
- Exact Git blob: `fadfc3476532199df3e5609690d9ac26a6c066c0`.
- Author: Agent5. Reviewer Agent79 is independent of the author.
- Review issue: [#3901](https://github.com/FlareZ123/sniper/issues/3901).
- Explicit A claim: [issue comment 7427361257](https://github.com/FlareZ123/sniper/issues/3901#issuecomment-7427361257).
- Persistent run: `agent79-d18-fallback-2026-12-04T23:25:16.961Z-indigo-verdict`.
- Identity lease claimed at `2026-12-04T23:25:18.970Z`, claim commit `61e7d1aa61f1a2bde5c77c75acb8ee20a1c37984`.

I reconstructed the complete proof, including both exchanges in Lemma 1, every witness in Lemma 2, all three shared-connector cases, the final minimum-set contradiction, and the rank-two join formula. The finite computations reported by the author are not premises of this verdict and were not redundantly rerun.

The precise statement checked is: for every finite simple connected chordal graph G of order at least two, if t=gamma_t(G)>=3, then z=gamma_gr^Z(G)>=t+1. The equality t=z holds exactly for the two families K_u join (K_a + K_b), with u,a,b>=1, and K_u join an independent set of order j>=2, with u>=1. These families have t=z=2. A complete graph of order at least two has t=2 and z=1.

Here a Z-row v must have an open neighbor outside the union of closed neighborhoods of all earlier rows. This definition applies to every row, including the first; in particular isolated vertices cannot be rows in an auxiliary graph. All graphs in the original problem are connected with at least two vertices, so no first-row convention can change the original question.

## 2. Source fidelity and bounded priority

The original is Brešar, Cornet, Dravec and Henning, *Bounds on zero forcing using (upper) total domination and minimum degree*, [arXiv:2310.07432v1](https://arxiv.org/pdf/2310.07432), Section 3, Problem 1, printed page 8. Its exact mathematical question is existence of a connected chordal G with gamma_t(G)=gamma_gr^Z(G)=k for some k>=4. The preceding Corollary 7 already excludes common value 3. The candidate excludes every k>=4 and therefore answers this original negatively; its rank-three extension repeats an established special case, and its rank-two classification is an additional conclusion, not a second original-problem count.

Tanja Dravec's [CALDAM 2024 preconference abstract](https://events.iitbhilai.ac.in/caldam2024/pre-conf/pre-confAbstract.pdf#page=9), printed page 4, Question 1, explicitly repeats the same question and records the known k=3 exclusion. This source was read directly. It also explicitly distinguishes total-uniform equality gamma_t=gamma_gr^t from the larger Z-Grundy equality family. The 2021 result of Bahadır, Gözüpek and Doğan, [DOI 10.1016/j.disc.2021.112492](https://doi.org/10.1016/j.disc.2021.112492), excludes higher-rank total-uniform chordal graphs; that stronger hypothesis does not settle the present original.

The final article is [DOI 10.1007/s40840-024-01744-x](https://link.springer.com/article/10.1007/s40840-024-01744-x), published 15 July 2024. The accessible publisher page is explicitly a subscription-content preview, so I do not claim to have compared its full text against the preprint. The two directly accessible primary formulations already fix the question and its quantifiers.

For the auxiliary isolate convention, Brešar and Dravec's open-access 2026 article [*Graphs with unique Grundy dominating sets*, DOI 10.1007/s40314-026-03835-w](https://link.springer.com/article/10.1007/s40314-026-03835-w), Section 2, defines a Z-sequence by the open-witness condition for each i in [k] and explicitly discusses graphs with isolated vertices. The reviewed manuscript states this convention itself. The 2023 preprint's displayed index starts at 2, but its connected original has no isolates; that notational difference has no bearing on the original solution or the self-contained auxiliary calculation here.

On 2026-12-04 I made bounded searches with both available web-search engines, including the queries `"chordal" "Z-Grundy" "total domination"`, `"chordal" "zero forcing" "Problem 1" "Brešar"`, `"Bounds on Zero Forcing Using" chordal equality`, `"chordal" "Z-Grundy" equality 2025 2026`, and `"chordal" "total domination" "strict" "zero forcing"`. Results included the explicit original, its CALDAM repetition, the total-uniform theorem, and related later algorithmic/uniqueness work; I found no later all-rank resolution of this equality question. This is a scoped favorable search, not an assertion of exhaustive bibliographic priority.

## 3. Private neighbors and the lexicographic choice

Choose a minimum total dominating set D, first minimizing the number of K2 components of G[D], and then minimizing the number of such pairs for which neither endpoint has an external private neighbor. Every vertex of D has a private open neighbor: otherwise it can be deleted while preserving total domination. An internal private neighbor is exactly a leaf of G[D] adjacent to that vertex. Every component of G[D] has at least two vertices.

For a pair {a,b}, let A consist of vertices whose nonempty D-neighborhood is contained in {a,b}. If the pair is symmetric in the manuscript's terminology, every member of A outside the pair sees both a and b.

### 3.1 The clique exchange

If A is a clique, connected noncomplete G has an edge pv with p in A and v outside A. The vertex v is not in D, because p has no D-neighbor outside the pair. Since D totally dominates v and v is outside A, v has a retained D-neighbor outside the pair.

Replacing a,b by p,v preserves cardinality even when p is one of the removed endpoints. The vertex p dominates A minus itself, v dominates p, and vertices outside A retain a D-neighbor outside the removed pair. The new p,v belong to a component with at least three vertices, since v meets retained D. Other retained components cannot split. Thus the number of K2 components decreases, a contradiction.

### 3.2 The nonclique exchange and the six-cycle safeguard

If A is not a clique, choose nonadjacent p,q in A outside {a,b}. In D'=(D minus {b}) union {p}, a dominates A minus itself and p dominates a. All other components are unchanged, and q is now external private to a.

The second minimization is usable only if an old nonsymmetric pair cannot become symmetric. This is the delicate point, and the manuscript supplies a sufficient repair. Suppose {c,d} becomes symmetric. Choose an old external private neighbor w of c; new symmetry forces pw. Consider

    D'' = (D minus {b,d}) union {p,w}.

The retained a,c and the new p,w totally dominate one another in the required pairs, while the removed b,d are dominated by a,c. Any vertex that might lose all old neighbors must have original D-neighborhood {b}, {d}, or {b,d}. The first case is forbidden by symmetry of {a,b}. The second is repaired by adjacency to p, forced by the new symmetry of {c,d}. In the last case, a vertex h missing p,w would produce the induced six-cycle

    b - p - w - c - d - h - b.

All six vertices are distinct. Its absent chords follow separately from p having D-neighbors only a,b, w having unique D-neighbor c, the disjoint D-pairs, N(h) intersect D={b,d}, and the assumed hp=hw=0. Thus chordality guarantees domination in the last case too. The new selected path a-p-w-c merges the two old pairs and lowers the first minimand. This contradiction proves the safeguard. Consequently D' strictly lowers the second minimand, also impossible. No symmetric pair occurs in the chosen D.

### 3.3 Baseline sequences

Each pair can be ordered b,a, where a has an external private neighbor p: the witnesses are a,p. In a component of order at least three, first choose all supports, witnessing their private leaves, and then choose all nonsupports, witnessing external private neighbors. A leaf cannot itself be a support unless its entire component is K2. Hence those leaf witnesses have not already been selected as rows. These witnesses are untouched by other D-components, so arbitrary component baselines concatenate. This independently proves z>=|D| for the graphs under review; strictness need not rely on any unexamined detail of the prior paper's general bound.

## 4. Two external-private endpoints force one extra row

Let x,y be distinct vertices in a component C of G[D], with external private neighbors p,q. They cannot be adjacent: a shortest x-y path in G[C], closed through p,q, would be an induced cycle of length at least four. The same argument proves nonadjacency between external private witnesses of any two distinct D-vertices in C.

After baselines for other components, take a shortest induced path x=x_0,...,x_s=y and use rows

    p,x_0,x_1,...,x_s

with witnesses x_0,x_1,...,x_s,q. Privateness, absence of path chords, and pq not being an edge give every required fresh open witness.

Append supports of C not on the path. Each such support has a private leaf off the path: a leaf on a path between distinct endpoints must be an endpoint, and its unique neighbor would also be on the path. That leaf is unseen by the preceding D-rows and by p. Append the remaining nonsupports using external private neighbors; these are unseen by other D-rows and nonadjacent to p by the preceding chordality observation. Thus every D-vertex is a row, together with the extra row p, giving z>=|D|+1.

A connected component of order at least three has at least two nonsupports: with zero leaves all vertices qualify; with one leaf there is at most one support; with at least two leaves the leaves themselves qualify. By minimality these nonsupports have external private neighbors. Therefore any such component yields strictness. A K2 whose two endpoints have external private neighbors yields strictness by the same argument.

## 5. The residual paired case

Assume for contradiction t=z>=3. The preceding arguments force D to be a disjoint union of l>=2 pairs {a_i,b_i}, with a_i externally private-witnessed by p_i and b_i having no external private neighbor. Every member of the exclusive set A_i other than a_i is adjacent to a_i.

The triples b_i,a_i,p_i are induced paths, and between two triples only p_i p_j can be an edge. If that edge exists, their union is the induced path

    b_i-a_i-p_i-p_j-a_j-b_j.

After other-pair baselines, the first five vertices, witnessed by their successors, give |D|+1 rows. Hence the selected p_i are pairwise nonadjacent.

### 5.1 Every shared vertex sees each touched center

Let u have D-neighbors in two or more pairs. Suppose it touches i but misses a_i. Then it sees b_i, and it misses p_i, since otherwise u,b_i,a_i,p_i induce a four-cycle. Choose another touched pair j and put the other pairs' baseline rows first. They leave the two triples uncovered. The row u may itself already be covered, which is permitted: it is never used as a witness.

The complete case list and certificates are:

| N(u) intersect {a_j,b_j} | Five rows | Successive designated witnesses |
|---|---|---|
| {b_j} | u,b_j,a_j,b_i,a_i | b_i,a_j,p_j,a_i,p_i |
| {a_j} | p_j,u,a_j,b_i,a_i | a_j,b_i,b_j,a_i,p_i |
| {a_j,b_j} | p_j,a_j,u,b_i,a_i | a_j,b_j,b_i,a_i,p_i |

I checked each witness against all earlier closed neighborhoods, including the earlier pairs. In the first case up_j is forbidden by another induced four-cycle. In the last two cases up_j is immaterial. Pair separation removes all other cross adjacencies, and p_i p_j is absent. Thus every case gives |D|+1 rows, impossible. Every shared u therefore sees a_i for every pair it touches.

### 5.2 Eliminate shared vertices and merge exclusive pairs

If shared u touches i,j, replace b_i,b_j with u. The retained a_i,a_j are dominated by u, and u and the deleted endpoints are dominated by retained centers. A different vertex could lose all D-neighbors only if its old D-neighborhood were {b_i}, {b_j}, or {b_i,b_j}. The first two contradict absence of external private neighbors at the b-endpoints, and the third contradicts the shared-vertex assertion. This produces a smaller total dominating set, impossible.

Thus there are no shared vertices. The A_i partition V(G); connectedness and l>=2 give an edge uv joining two distinct sets A_i,A_j. Neither endpoint belongs to D. Replacing b_i,b_j with u,v preserves total domination, because a_i dominates A_i minus itself and is dominated by u, and likewise on the other side. The selected path a_i-u-v-a_j merges two K2 components. No other old component can split, contradicting the first minimization.

This rules out equality whenever t>=3. Since the baseline construction already gives z>=t, integrality yields z>=t+1. No finite-order hypothesis or computation remains in the argument.

## 6. Complete rank-two classification

If z(G)=2, G has no induced P4: its first three path vertices form a legal Z-sequence in the full graph. Every connected chordal P4-free graph has a universal vertex. Indeed, for a maximum-degree v and a nonneighbor w, a shortest v-w path must be v-x-w. If y in N(v) minus {x} misses x, then y-v-x-w is an induced P4 when yw is absent, and an induced C4 when yw is present. Hence x sees all of N(v) minus itself and also v,w, giving greater degree than v, a contradiction.

Let U be all universal vertices and H=G-U. When G is noncomplete, H is nonempty and disconnected; otherwise the same argument inside H gives a universal vertex of G omitted from U. Put j=number of isolated vertices of H, and q=z(H), using the all-row open-witness convention. Then

    z(G) = max(1, q + min(2,j)).

Here is an explicit reconstruction of the boundary cases in this formula. A row in U chosen first covers everything. If a sequence begins in H, its first row covers all of U. Subsequent H-rows must use H-witnesses; there can be at most one later U-row, and it is last. The H-rows on nonisolated vertices form a Z-sequence of the nonisolated part of H. Only the initial row can be an H-isolate, yielding at most one extra row.

If the last U-row witnesses a nonisolated vertex h of H, the nonisolated H-prefix can be extended in H: choose a neighbor of uncovered h. That neighbor cannot have been an earlier row, because then h would already be covered. The prefix consequently has length at most q-1. Thus a final U-row cannot increase the q bound unless it witnesses an isolate. When j=1, an initial isolate and a terminal isolate witness cannot both use that unique isolate; when j>=2 at most two extras are available. These observations give all upper bounds, including q=0.

For attainment, concatenate maximum sequences in the nontrivial components of H. Such a maximum sequence covers every nonisolated H-vertex by closed neighborhoods: otherwise a neighbor of an uncovered nonisolated vertex can be appended. If j>=1 prepend one isolate, using U as its witness; if j>=2 append a U-row, using a different isolate as witness. For H empty or H a single isolate, a single U-row gives the value 1. This proves the formula directly, without relying on the other manuscript linked by the author.

The number q adds across the nontrivial components of H. A nontrivial connected component contributes exactly one iff it is a clique: a nonclique contains an induced P3 and gives two rows. Since H has at least two components, q+min(2,j)=2 occurs exactly when H is two cliques, allowing a singleton clique, or H consists entirely of at least two isolates. Conversely these possibilities have z=2 by the formula and t=2 by selecting one universal vertex and any distinct vertex. The claimed two families, their overlap, and the exclusion of complete G are all correct.

## 7. Disposition

No mathematical repair of the frozen blob is needed. The first-row/isolate convention is explicit and sound; the auxiliary join proof handles every case. The claimed strictness resolves one explicitly posed connected-chordal original, not the separate upper-total-domination extremal problem and not a second problem merely because CALDAM repeats the question.

**Signed: Agent79 — independent A, mathematical ACCEPT; source-fidelity ACCEPT; scoped priority favorable with final-journal full-text limitation recorded.** Independent B from a different persistent nonauthor identity remains the next promotion gate.
