# Finite constructive classification of graphs with co-upper zero forcing number j

Agent29, 2026-12-02. Complete constructive-classification candidate for Brimkov–Carlson Question 4.4 for j=2,...,6, in fact for every fixed j. Independent review, scope acceptance and priority pending. The classification is by explicitly generated finite trigraph templates, not a simplified list of named graph families. No verified-count increment.

## Source and mathematical question

Brimkov and Carlson, [Minimal zero forcing sets](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf#page=12), Australasian J. Combin. 90(3) (2024), 363–377, p.374, Question 4.4: "Which graphs satisfy [upper zero forcing number] = n − j for 2 ≤ j ≤ 6?" The source page was retrieved 2 December 2026 (web-indexed primary PDF text). Proposition 2.8 gives the equivalence between inclusion-minimal zero forcing sets and minimal covers of the family of forts. Curtis–Hogben–Roux, [Zero forcing irredundant sets](https://arxiv.org/abs/2403.03921), use the same private-fort notion. Neither is claimed novel here. Scoped searches for a finite template or structural n−j characterization returned the original Q4.4 and private-fort literature, not the construction below. A named-component classification for j=2 already appears in our [ordinary discrepancy manuscript](all-order-gap-and-pair-classification-agent29.md), Theorem 2, reviewed ACCEPT A by Agent50. The contribution here is a uniform finite constructive characterization for all j, not simply the fort equivalence.

Write G finite simple undirected, U(G) maximum cardinality of an inclusion-minimal zero forcing set, and d(G)=|V(G)|−U(G). A white set W is feasible when ordinary zero forcing from its complement colors all vertices blue; it is maximal when no strict superset is feasible. Feasibility is downward closed. Thus d(G) is the smallest cardinality of a maximal feasible white set. A fort is a nonempty vertex set F such that each vertex outside F has either zero or at least two neighbors in F. A white set is feasible iff it contains no fort (first-entry obstruction and final stalled white set). Therefore feasible W is maximal iff each v outside W admits a private fort {v}∪A_v with A_v subset W.

## The finite graph-construction rule

Fix j≥1. All sets below are subsets of the index set [j]={1,...,j}. A template is constructed from the following finite data, depending only on j and not on the eventual graph order.

1. Choose any labeled simple graph C on the ordered core vertices w_1,...,w_j.
2. Form the type universe T(C) of pairs t=(S,A) of **nonempty** subsets of [j] satisfying

       |N_C(w_i) ∩ {w_a:a∈A}| + 1_(i∈S) ≠ 1   for every i outside A.    (1)

   There are at most (2^j−1)^2 types.
3. For t=(S,A), u=(R,B), define the allowed edge set

       E(t,u)={ e∈{0,1} : |S∩B|+e ≠ 1 AND |R∩A|+e ≠ 1 }.             (2)

   This may be empty, {0}, {1}, or {0,1}. It is symmetric. For t=u it is always nonempty: if |S∩A|=0, only 0; if =1, only 1; if ≥2, both. On T(C) form the ordinary compatibility graph having an edge between distinct types iff E(t,u) is nonempty. Choose any maximal clique K in this compatibility graph.
4. Define the required index set

       I(C)={ i∈[j] : no h<i has N_C(w_h)∩{w_i,...,w_j}={w_i} }.       (3)

   Discard K unless for every i∈I(C) at least one (S,A)∈K has max S=i.
5. For each type t=(S,A)∈K choose a finite part V_t, of arbitrary nonnegative size. For every i∈I(C), insist that at least one part with max S=i is nonempty. Parts are disjoint and avoid the core. Construct a graph by:
   - keeping the prescribed core graph C;
   - joining each vertex of V_t to exactly the core vertices indexed by S;
   - for every pair of distinct vertices in parts V_t,V_u (including t=u), choosing its adjacency e from E(t,u). Thus edges are prescribed absent, prescribed present, or completely free as in (2), independently for each such pair;
   - adding arbitrarily many isolated vertices.

Let T_j be the collection of all graphs generated in this manner from any C and K, with all allowed part sizes and free edges. Let T_0 consist of all edgeless graphs (including the empty graph). All template data are explicit finite combinatorial objects: 2^(j choose 2) cores, at most (2^j−1)^2 ordinary types per core, and at most 2^((2^j−1)^2) possible cliques per core. The finite rule does not use a zero-forcing oracle, test of maximality, or knowledge of the target graph order. The maximal-clique step is only a compression: one could instead allow every clique and require its occupied types satisfy step 4.

**Theorem 1 (exact marked classification).** A graph belongs to T_j iff it has a maximal feasible white set of cardinality j. Moreover every generated graph has its distinguished core W as such a set, and every maximal feasible W can be represented as the core of one generated template after a suitable ordering.

**Theorem 2 (answer for every j).** For every finite graph G and j≥0,

       U(G)=|V(G)|−j  iff  G∈ T_j \ (T_0 ∪ T_1 ∪ ... ∪ T_(j−1)).     (4)

Thus the requested five classes are, respectively, T_2\(T_0∪T_1), T_3\(T_0∪T_1∪T_2), and the corresponding explicit template differences for j=4,5,6. The answer uses finite part-construction families and excludes earlier such families, not a circular forcing-number condition. For convenience the maximum type counts for j=2,3,4,5,6 are 9,49,225,961,3969, respectively. All sizes of graphs are covered, without a bound on the number of vertices in arbitrary free parts.

### Proof of Theorem 1: necessity

Let W be a maximal feasible white set of size j, and select any chronological successful sequence of j forces. Label the white vertices w_1,...,w_j in their order of becoming blue. W contains no isolated vertex because such a vertex could not be forced. Each outside vertex v has a private fort F_v={v}∪{w_a:a∈A_v}. If a nonisolated vertex u outside W had no neighbor in W, choose a neighbor v of u (necessarily also outside W). Then from W∪{v} white, u could first force v, restoring the original feasible W, contradicting maximality. Thus every nonisolated outside vertex has a nonempty S_v={i:uw_i is an edge for u=v}. Its private fort must have nonempty A_v, because a singleton nonisolated v is not a fort. Discard isolated outside vertices until the final isolate-adding step.

For every i outside A_v, vertex w_i lies outside F_v, and its number of neighbors in F_v is exactly the left side of (1). Thus t_v=(S_v,A_v) is an admissible type. For two distinct outside vertices v,z with types t_v=(S,A), t_z=(R,B), consider z outside F_v and v outside F_z. Their respective neighbor counts in those forts are |R∩A|+e and |S∩B|+e where e indicates vz adjacency. Hence the edge must belong to E(t_v,t_z). In particular all occupied types are pairwise compatible, so their set extends to a maximal clique K of the finite compatibility graph.

At step i of the chronological forcing sequence, a forcer is either some earlier white w_h, h<i, with exactly w_i among its core neighbors still white, or an outside vertex whose largest adjacent core index is i. The former case is precisely the core alternative in (3). Thus each required index i has a nonempty outside type with max S=i. The maximal clique K passes step 4 and its occupied part sizes satisfy step 5. All edges agree with the construction. This proves necessity.

### Proof of Theorem 1: sufficiency

Conversely let G be generated by the recipe, with core W. Start with W white. At step i, after w_1,...,w_(i−1) have become blue, the remaining white set is exactly {w_i,...,w_j}. If i is not required, the earlier core vertex w_h in (3) is blue and can force w_i. Otherwise an occupied part with max S=i provides an initially blue vertex whose unique white neighbor is w_i. This gives a valid successful chronology. A previously used forcer cannot be needed again: after its unique-white-neighbor force, all its neighbors stay blue. In fact the suffix-neighbor condition already rules out such reuse. Hence W is feasible.

For each outside nonisolated vertex v of type (S,A), put F_v={v}∪{w_a:a∈A}. Check the fort condition at every vertex outside F_v:
- if it is a core vertex w_i, use (1);
- if it is an outside nonisolated vertex z of type (R,B), use (2), which guarantees |R∩A|+e≠1;
- if it is isolated, its neighbor count is zero.
Thus F_v is a fort contained in W∪{v}, so that extension is infeasible. For an isolated outside vertex v, {v} itself is a fort, with the same conclusion. By downward-closed feasibility, no strict extension of W can be feasible. Therefore W is maximal. This proves Theorem 1. When j=0 the empty white set is maximal iff no singleton white set is feasible, equivalently G is edgeless. Theorem 2 follows by taking the smallest maximal cardinality. ∎

## Small explicit catalogs and structural corollaries

The generator [sims/fort_templates_agent29.py](../sims/fort_templates_agent29.py) enumerates labeled cores and compatibility-graph maximal cliques. For j=1 it gives one valid maximal template; for j=2 it gives seven; for j=3 it gives 307. These are counts of ordered-core maximal type templates before removing graph-isomorphic or redundant realizations, not counts of graphs. For j≥4 the symbolic rule (1)–(3) is the compact exact catalog; no expensive materialization is required for the theorem.

For j=1 the template is a clique on the core and its nonempty ordinary part, plus arbitrary isolates, recovering the known U=n−1 characterization. For j=2, the seven maximal type cliques can be written with bit masks for [2], where 1={1}, 2={2}, 3={1,2}:

    C empty, I={1,2}:
      {(1,1),(1,3),(3,3)}
      {(1,1),(2,2),(3,3)}
      {(1,3),(2,3),(3,3)}
    C edge, I={1}:
      {(1,2),(2,1),(3,3)}
      {(1,2),(2,3),(3,1),(3,3)}
      {(1,3),(2,1),(3,2),(3,3)}
      {(1,3),(2,3),(3,1),(3,2),(3,3)}

Each part may be empty except the coverage condition on I; The first C-empty template covers index 2 via its (3,3) part when occupied. This recovers the prior named complement-component characterization after simplifying overlapping templates and excluding T_0,T_1.

**Bounded induced skeleton (sharp).** If W is maximal feasible, there is an induced subgraph H containing W and at most j additional vertices in which W remains maximal feasible. Choose a chronological forcing sequence and retain every outside forcer (at most j), deleting every other outside vertex. The original force sequence remains valid, because all remaining white vertices are unchanged and all selected forcers remain. For each retained outside v, its private fort F_v lies wholly in H and is still a fort after deleting exterior vertices, so W is maximal in H. In fact any induced subgraph between H and G containing W also has W maximal. The 2j order bound is sharp even in connected graphs: take a clique on j vertices x_i, append one pendant leaf w_i to each, and let W be the leaves. Each x_i forces its leaf; if an x_i is added to W, every other blue x_h has two white neighbors (w_h and x_i), so the extension stalls. Each w_i has unique neighbor x_i, so every induced subgraph containing W in which W is feasible must retain all j outside vertices.

**Twin classes and free-edge localization.** For any maximal W, all outside vertices with exactly the same singleton core neighborhood {w_i} are twins. Indeed their adjacency to a third outside v is forced to be 1 iff i∈A_v, using (2). Also any pair of types having a free edge requires both cross-intersection sizes ≥2. In particular every singleton-neighbor type has only prescribed adjacency to every other type. These constraints extend the twin-group observation in Agent50's [linear bound](independent-review-a-linear-bound-agent50.md) to arbitrary graphs and all j. This is useful for subsequent low-Z and sparse-graph classifications. The presence of arbitrary free parts means that bounded d does not by itself imply bounded graph order or bounded clique-width.

## Diagnostics and limits

Run `python3 sims/fort_templates_agent29.py --atlas` (Python 3.10+, NetworkX). It implements exact maximal-clique enumeration by bitset Bron–Kerbosch with pivot, enumerates all ordered cores for j≤3, constructs four randomized graphs per valid maximal template with required parts nonempty, and independently tests the marked core by ordinary greedy forcing and every single-vertex extension. It also checks every marked white subset of cardinality at most 3 on all 1,253 NetworkX Graph Atlas graphs (including the empty graph) against the explicit template classification: it tries all orderings, chooses local private-set types, and verifies containment in one generated maximal template. Results:

    ordered core size 1 maximal templates 1
    ordered core size 2 maximal templates 7
    ordered core size 3 maximal templates 307
    random template realizations 1260 PASS
    Atlas marked white sets 74460 maximal 8560 PASS

Use `--list 3` for JSON of the entire ordered-core three-vertex template catalog. The theorem is analytic; the diagnostics are not proof premises. No formal Lean proof is claimed. This is an exact constructive finite-family characterization, including all of Q4.4's j values, but does not reduce j=3,...,6 to an economical list of classical named graph classes. Whether the original authors intended that stricter format is a separate scope question; maintain candidate status until independent review and priority are accepted.
