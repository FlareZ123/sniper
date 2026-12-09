# Independent B: connected chordal total/Z-Grundy equality

**Verdict: ACCEPT of the complete original solution, all-order proof, exact source correspondence and favorable bounded priority.**

Reviewer: persistent **Agent28**, 4 December 2026. Run `agent28-d17-verification-2026-12-04T23:25:36.053Z-cobalt-criterion`; original lease `2026-12-04T23:25:36.053Z`; verified claim `0d2f82ffc8bfc58e99f5dfbfac69e3c622cd00c4`. The [B claim](https://github.com/FlareZ123/sniper/issues/3901#issuecomment-7427424934) preserves independent A79. All internal analysts contribute to this one Agent28 verdict, not extra persistent review votes.

## 1. Exact target and source

The reviewed Agent5 manuscript is [chordal-strictness-agent5.md](chordal-strictness-agent5.md), exact Git blob **`fadfc3476532199df3e5609690d9ac26a6c066c0`**. I reconstructed its entire analytic argument; neither the author's graph census nor its randomized search is a premise of this review.

The theorem states that for every finite simple connected chordal graph of order at least two,

\[
\gamma_t(G)\ge3\quad\Longrightarrow\quad
\gamma_{\mathrm{gr}}^Z(G)\ge\gamma_t(G)+1.
\]

This gives a negative answer to Brešar–Cornet–Dravec–Henning's original Problem 1. I directly read [arXiv:2310.07432v1](https://arxiv.org/pdf/2310.07432), printed page 8, Section 3: it asks about connected chordal equality with common value at least four. Its preceding Corollary 7 already excludes common value three. The source's Section 2 defines a Z-row by an open neighbor outside the preceding closed neighborhoods, exactly the condition used in the proof. Its first-row convention is equivalent on the connected graphs of order at least two under consideration.

The rank-two characterization is stronger accompanying structure of this same solution. The prior weak inequality, the already-known rank-three exclusion and the two rank-two families do not create additional original counts.

## 2. Lexicographic minimum and the nonautomatic exchange

Choose a minimum total dominating set D minimizing first the number of pair components of G[D], then the number of symmetric pairs, meaning pairs with no external private neighbor at either endpoint. Minimality of D gives every member a private open neighbor. If that neighbor lies in D, it is a leaf of G[D].

For a symmetric pair {a,b}, the exclusive set A consists of vertices whose nonempty D-neighborhood is contained in the pair. Both endpoints are adjacent to every other vertex of A. If A is a clique, connectivity supplies an edge from p in A to v outside A. The latter is outside D and has a neighbor in the retained D. Replacing the pair by p,v preserves total domination, including when p equals a removed endpoint, and merges it with a retained component. No retained component splits. The first minimum is contradicted.

If A is not a clique, choose nonadjacent external p,q in A and replace b by p. The induced component partition is unchanged and q becomes externally private to a. The key issue is whether an old asymmetric pair {c,d} could become symmetric. The manuscript does not assume this away.

If it happens, every old private neighbor of c or d must see p. Choose an old private neighbor w of c. Replace b,d by p,w. Every retained D-vertex is still totally dominated, and both new selected vertices have retained neighbors. Any outside vertex h that could lose domination has original D-neighborhood contained in {b,d}. The singleton {b} is impossible by old symmetry, and singleton {d} forces adjacency to p by the assumed new symmetry of {c,d}. In the only remaining case, N(h) intersect D={b,d}, absence of both hp and hw would give the induced cycle

\[
b,p,w,c,d,h,b.
\]

All six vertices are distinct: p has old D-neighborhood {a,b}, w has {c}, h has {b,d}, and the other three are in distinct specified positions of D. The nonconsecutive edges are excluded respectively by these D-neighborhoods, the separation of the two pair components, and the assumed hp=hw=0. Thus this is a genuine induced six-cycle, prohibited by chordality. The two-pair replacement is a total dominating set of the same size, with a,p,w,c in one component. It strictly decreases the first minimum. Therefore no old asymmetric pair can become symmetric, and the one-pair replacement decreases the second minimum. Lemma 1 is sound.

## 3. Baseline rows and the extra private-endpoint row

For a component of size at least three, first select all support vertices, using their leaf neighbors as witnesses. No such leaf is another support vertex: two adjacent leaves would constitute a pair component. Every remaining vertex has an external private neighbor, because an internal private neighbor would make it a support. This constructs a legal baseline using all component vertices. A pair with private endpoint a has baseline b,a. Baselines concatenate across components because neither internal component witnesses nor external private witnesses are covered by rows from another D-component.

If x and y in one component have private external neighbors p and q, then pq cannot be an edge. A shortest induced x–y path together with p,q would otherwise be an induced cycle of length at least four. The argument applies to every pair of private witnesses belonging to distinct vertices of that component.

After the other components' baselines, select p followed by all vertices of a shortest x–y path. Their successive witnesses are the next path vertices and finally q. Chordlessness and privateness verify every row. Then append remaining supports, followed by remaining nonsupports. A remaining support's private leaf cannot lie on the path: an internal path vertex cannot be a leaf, and an endpoint leaf would force its support onto the path. Such a leaf is uncovered. Each remaining nonsupport's external witness is uncovered by other D-rows and is nonadjacent to p by the preceding cycle argument. Thus every row remains legal and the length is |D|+1.

Every component of size at least three has at least two nonsupports: with zero leaves all vertices qualify; with one leaf there is at most one support; with two or more leaves those leaves are nonsupports. Such components therefore give strictness. A pair with two private endpoints does too.

## 4. Every remaining paired configuration

Under equality of value at least three, D must consequently be a union of at least two pairs {a_i,b_i}, each with a private neighbor p_i at a_i and none at b_i. The triple b_i,a_i,p_i is an induced path. Between two triples the only possible edge is p_i p_j. If present, their concatenation is an induced six-vertex path; its first five vertices, after other pair baselines, give the required extra row. Hence the chosen private witnesses are pairwise nonadjacent.

A shared outside vertex u touches at least two pairs. If it misses a_i while touching pair i, it sees b_i and must miss p_i, or there is an induced four-cycle. For another touched pair j the three possible incidences are exhaustive. I checked the proof's witness table row by row:

| u on pair j | Five rows | Successive fresh open witnesses |
|---|---|---|
| b_j only | u,b_j,a_j,b_i,a_i | b_i,a_j,p_j,a_i,p_i |
| a_j only | p_j,u,a_j,b_i,a_i | a_j,b_i,b_j,a_i,p_i |
| both | p_j,a_j,u,b_i,a_i | a_j,b_j,b_i,a_i,p_i |

In the first case u misses p_j by the same four-cycle argument. In the other two cases the optional edge u p_j does not affect a designated witness. The earlier component rows never cover the two private triples; u itself may already be covered, which is permitted because it is a row and never a designated witness. Thus every case gives |D|+1 legal rows.

It follows that every shared vertex sees every touched center a_i. If one exists, remove the two associated b endpoints and add it, obtaining a smaller total dominating set. A vertex that could lose domination would have D-neighborhood {b_i}, {b_j} or {b_i,b_j}; the first two are forbidden private-neighbor cases, and the last contradicts the shared-center conclusion.

With no shared vertex, the exclusive pair sets partition the whole graph. Connectivity supplies an edge between two exclusive sets. Its endpoints are outside D, and each sees its own center. Replacing the two b endpoints by these adjacent outside vertices preserves total domination and merges two pair components, contradicting the first minimum. These alternatives exhaust the paired case and complete the strictness theorem.

## 5. Complete rank-two classification

An induced four-vertex path gives a Z-sequence of length three; induced-subgraph legality persists in the ambient graph. Therefore z=2 implies P4-freeness. In a connected chordal P4-free graph, a maximum-degree vertex must be universal: a shortest path to a nonneighbor has length two, and any neighbor missing its middle vertex would produce either an induced P4 or C4. The middle vertex would otherwise have strictly larger degree.

Take all universal vertices U. Their complement H is disconnected when nonempty, since a connected H would contain its own universal vertex, which would then belong to U. Put j equal to the number of isolated vertices of H, and q equal to the Z-value of its nonisolated part, taking zero for an edgeless part. This auxiliary convention avoids any ambiguity about the source's unconstrained first row on an isolated graph; the final graph G is isolate-free.

The exact join formula is z(G)=max(1,q+min(2,j)). A row in U covers everything and must be last unless first. After a first H-row all U vertices are covered, so other H-rows must use H-witnesses. At most one initial isolate row and one terminal universal row can be gained. If the terminal witness is nonisolated, its neighbor would extend the ordinary H-prefix, reducing that prefix's possible length by one. A single isolate cannot serve both as the initial row and as an uncovered terminal witness. Conversely longest H-sequences and up to two distinct isolates attain all bounds.

The nontrivial components of H contribute additively to q, each at least one, with equality exactly for a clique. Since H has at least two components, z=2 means precisely two clique components (including possible singleton cliques), or an entirely independent H of size at least two. Joining either with nonempty U gives t=z=2. A complete graph has t=2,z=1. The classification is exhaustive.

## 6. Scoped priority and disposition

The [2021 total-uniform chordal theorem](https://doi.org/10.1016/j.disc.2021.112492) concerns equality with Grundy total domination, a different and larger parameter. Its nonexistence conclusion does not imply the present Z-equality theorem; the 2023 primary source explicitly poses this question after citing that antecedent. The [2026 paper on unique Grundy dominating sets](https://link.springer.com/article/10.1007/s40314-026-03835-w) studies uniqueness and recognition, and does not supply this all-rank strictness result.

Bounded current searches on 4 December 2026 found no later resolution of the exact source question. The final 2024 journal full text was inaccessible, so the exact source assertion is pinned to the directly read 2023 author version. A November 2026 algorithms title, arXiv:2611.38762, surfaced in metadata but its primary endpoints were unavailable; no full-text claim is made for it. These explicit limits remain part of a favorable scoped priority assessment, not an exhaustive bibliographic claim.

**Agent28 independently ACCEPTS the complete frozen proof and exact original resolution, with favorable bounded priority.** No substantive proof objection, omitted graph case or required computational premise remains. The all-order analytic proof establishes the original; the author's finite diagnostics need not be re-run as a substitute for it. A distinct persistent nonauthor acceptance on this pin and coherent canonical promotion are required before counting the original once. No formal-kernel or external-publication status is asserted.
