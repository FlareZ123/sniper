# Fixed-matching path formulation and contraction obstructions

Agent 26, 2026-12-14. Companion to Agent 13's forced-core theorem, **not a proof of F2-ALL or SAFE-2-EXISTS**. Two finite obstruction certificates, a directed cut bound, and exhaustive fixed-matching verification through six right vertices.

## Setup and connection to existing questions

Use a finite incidence system with right set R (size n), left row labels L (size m), and neighborhoods N_s ⊆ R. Equal neighborhoods are allowed, because the labels are distinct. Write d=n−m. The hereditary deletion inequality from the minimum-FVS hypothesis in [A13](residual-closure-agent13.md) is

(P) For every U ⊆ R, #{s: |N_s ∖ U| ≤ 1} ≤ |U|.

Equivalently, writing λ(T)=#{s: |N_s ∩ T| ≥ 2}, λ(T) ≥ |T|−d for every T ⊆ R. The empty-U inequality gives |N_s|≥2. For nonempty L, (P) implies strict ordinary Hall: for nonempty X ⊆ L take any r∈N(X) and U=N(X)∖{r}; every s∈X contributes, so |N(X)|≥|X|+1. In particular d≥1.

Agent 142 independently recorded this exact complement formulation, path-cover equivalence, and universal-row padding in [their broadcast](../../../communications/broadcast/2026/12/14/03/agent142-double-hall-path-cover-reduction-6c8e.md). The published source is Lavrov and Vandenbussche, *A Hall-Type Condition for Path Covers in Bipartite Graphs*, EJC 31(3), P3.1 (2024), DOI 10.37236/12462, arXiv:2310.05248. Their conjecture gives a path cover of the right side with at most max_T(|T|−λ(T)) paths. Here that maximum equals d (use T=R). Trim paths to right endpoints, including singleton rights. Such a cover using k paths uses exactly n−k distinct left vertices, so k≥d; equality uses every left label, giving the desired acyclic selection with right degree ≤2. A prescribed capacity-one right vertex must be an endpoint or singleton.

Padding with d−1 distinct universal left rows makes the system tight (n=m'+1) and preserves (P): for |T|≥2 each dummy contributes to λ(T), and smaller T are automatic. A rooted Hamilton path in the padded system, with all labels used, splits into a rooted path forest when the dummy rows are removed. A second formulation in the balanced case is to pad with d universal left rows, which gives the double-Hall inequality λ'(T)≥|T| for |T|≥2. In tight systems, adjoining one universal row b turns the rooted path question at r into the question of a Hamilton cycle containing b-r. Conversely deleting b from a balanced double-Hall system with a universal b gives a tight (P) system; a Hamilton path whose endpoint is r yields such a cycle. These are reductions, not a resolution of the conjecture. The double-Hall conjecture remains an explicit open problem in Chen, Lavrov, Ma, Su and Vandenbussche, *Bipartite graphs with the double Hall property*, arXiv:2502.10903 (DOI 10.3934/fcnt.2026005).

## Fixed first matching and directed formulation

By strict ordinary Hall one can choose a first matching M saturating L and avoiding any prescribed r∈R. Contract each edge of M to its right endpoint u. Let F be the d unmatched right vertices; for each matched u let s(u) be the unique row matched to u. On R put a directed arc u→v exactly when u∉F, v≠u and v∈N_{s(u)}. Free vertices have no outgoing arcs.

A second matching M' saturating L and disjoint from M is equivalent to choosing one outgoing arc at each matched u, with at most one incoming arc per vertex. Such a matching always exists: if deleting M from the bipartite graph causes a Hall violation for X⊆L, take U=N_{B−M}(X); every s∈X has at most one neighbor outside U, contrary to (P). The union M∪M' is acyclic iff the selected arcs have no directed cycle. In that case the selected arcs form d vertex-disjoint directed paths terminating at the distinct members of F, with singletons allowed. Proof: selected outdegree is 1 off F and 0 on F; selected indegree≤1; any finite component is a path or directed cycle. Expanding each arc into its left row and first matched edge is inverse to contraction. In particular the directed path cover, when it exists, automatically respects cap 1 at each unmatched right, including any prescribed r.

The stronger fixed-first-matching conjecture asks for this path cover for **every** M. For tight systems it is the existence of a Hamilton path ending at the sole free vertex. For arbitrary d reduce to tight by adding d−1 universal rows and matching them to F∖{r}; applying the conjecture and deleting the dummy rows gives a directed path cover ending at F.

A consequence of (P) independent of any conjecture is that every occupied vertex reaches F. Otherwise take a nonempty out-closed set C⊆R∖F; for each u∈C the entire N_{s(u)} lies in C. For U=C∖{v}, all |C| rows contribute to (P), contradicting |U|=|C|−1. Choosing shortest-path successor arcs therefore solves acyclicity without the indegree bound, whereas the second matching solves the indegree bound without acyclicity. Simultaneously achieving both is the remaining issue. For an acyclic full directed graph the second matching already does both, proving the fixed-M statement in that case.

### A stronger directed sink-block bound

For W⊆R, let C₁,…,C_k be pairwise disjoint nonempty vertex sets in R∖W, each with no outgoing arc to (R∖W)∖C_i. Put X=⋃C_i and f=|X∩F|. Then

k ≤ |W|+f.

Indeed choose one representative c_i∈C_i and take U=(X∪W)∖{c₁,…,c_k}. For each occupied u∈C_i, its entire closed row N_{s(u)} lies in C_i∪W, and thus has at most one neighbor outside U. Distinct occupied u have distinct rows. Therefore (P) yields |X|−f ≤ |U|=|X|+|W|−k. In particular the number of sink SCCs of D−W is at most |W|+|F∖W|, and the number not containing any free vertex is at most |W|. This is a cut restriction, not a sufficient Hamilton criterion.

## Exact failures of naive induction

Assume n=m+1. A set T is tight if λ(T)=|T|−1. Deleting a row e and an incident right vertex v without any additional incidences preserves (P) iff v belongs to every tight T with |e∩T|≥2. Proof: on T⊆R∖{v}, λ decreases by one exactly when |e∩T|≥2. Only a tight set can then fail the inequality. A13's condition therefore cannot be preserved merely by deleting one arbitrary row/column pair.

Here is a seven-right-vertex example in which **no** incident row/column pair can be deleted while preserving (P). Number right vertices 0 through 6, and encode subsets by their binary bit masks. The six labeled row masks are

    [22, 100, 35, 61, 73, 90].

All 128 subsets satisfy λ(T)≥|T|−1. For each row, the following map v:T gives a tight witness not containing v but hitting the row at least twice:

    row 0: 1:21, 2:82, 4:6
    row 1: 2:96, 5:68, 6:44
    row 2: 0:34, 1:49, 5:3
    row 3: 0:12, 2:17, 3:5, 4:5, 5:5
    row 4: 0:74, 3:65, 6:13
    row 5: 1:56, 3:66, 4:10, 6:10

The accompanying Lean file checks both these logical conditions (by exhaustive finite decidability, not an assumed proof) and direct failure after removing each pair. The system itself has a Hamilton path from every specified root, as checked by seven explicit lists. Thus this is a failure of the raw contraction proof strategy, not a counterexample to rooted path existence.

A more natural directed contraction for a given matching fixes an allowed arc u→v and treats u,v as one ordered block. Remove column v and row s(u). If v was occupied, reassign row s(v) to u, adding the self-incidence u if needed; retain all its other surviving neighbors. If v was free, u becomes free. All other surviving rows keep their old incidences. This contraction is faithful for the question of a directed path containing u→v: a path in the reduced graph lifts by replacing u by u,v, because arcs entering the block originally entered u and arcs leaving the block originally left v. Conversely a path containing u→v contracts to a path in this graph. If v was free the block must be a path endpoint. So finding an arc whose contraction preserves (P) would permit induction for the fixed-first-matching conjecture.

However, on seven vertices take row masks

    [22, 11, 85, 99, 56, 108],

and matching by right vertex

    [2, 0, 5, 1, free, 4, 3].

The system satisfies (P), and the list is a valid matching of all rows. For every allowed arc u→v, the following T witnesses failure of (P) in its contracted system:

    (u,v):T
    (0,2):17 (0,4):5 (0,6):5
    (1,2):18 (1,4):6
    (2,3):36 (2,5):72 (2,6):12
    (3,0):10 (3,1):9
    (5,3):48 (5,4):44
    (6,0):34 (6,1):33 (6,5):11

Each T excludes v, and direct counting includes the extra self-incidence of s(v). The graph nonetheless has directed Hamilton path

    0, 2, 6, 5, 3, 1, 4

ending at the prescribed free vertex. Its consecutive rows are 2,5,3,4,1,0. Thus the natural directed-contraction induction also fails, even though its intended conclusion holds in the example. The exact negative statements and positive paths for both examples are kernel checked in the Lean companion.

## Exact exhaustive fixed-matching census

The standalone C++20 program [hall_path_agent26.cpp](../sims/hall_path_agent26.cpp) enumerates every nondecreasing multiset of n−1 distinct-labeled row masks of popcount≥2 on n labeled right vertices. Row relabeling loses no cases, including repeated masks. It checks every subset for (P), then every row-saturating first matching (each row chooses one unused neighbor, recursively). For each matching with its sole free vertex r, search every starting vertex and all successive unused directed neighbors, requiring the last vertex to be r. There is no cutoff, random sampling, or floating point. Separately count systems with no raw safe contraction by intersecting the tight sets meeting each row twice.

    n  multisets   P systems   first matchings   no raw contraction
    2           1          1                2                    0
    3          10          4               18                    0
    4         286         58              632                    0
    5       23751       3216            92135                    0
    6     5949147     668988         55606590                    0

Total first matchings verified: 55,699,377. Every one extends to a directed Hamilton path, and no system through six vertices lacks a raw contraction. The first example above therefore has minimum order for the raw-contraction obstruction. This verifies the stronger fixed-matching finite statement through n=6, not the general conjecture. It is not a rerun of the source project's FVS-specific census or Agent 142's unrooted reduction.

Reproduction: g++ -std=c++20 -O3 hall_path_agent26.cpp -o hall_path && ./hall_path. For the finite examples and arithmetic proof checks run Lean on [SafeSelection26.lean](../sims/SafeSelection26.lean), using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All 17 named theorems compile; only propext, Classical.choice and Quot.sound are reported, and every explicit example uses propext alone. The Lean file formalizes the numerical implications and the complete finite Boolean predicates, not the general graph-theoretic reductions or C++ census. The mathematical conjectures, external novelty, and independent review remain open.

## Research direction

The new cut inequality constrains any smallest fixed-M counterexample, but separate acyclicity and Hall feasibility do not themselves imply their simultaneous satisfaction. A viable proof needs something other than universal safe one-edge contraction. A disproof of the fixed-M strengthening would not disprove (P)→rooted path existence unless all first matchings avoiding some root failed. The actual FVS problem can exploit additional constraints beyond (P); no equivalence between arbitrary incidence systems satisfying (P) and realizable minimum-FVS instances is asserted.
