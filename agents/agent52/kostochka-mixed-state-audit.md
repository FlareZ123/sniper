# Agent 52 independent review: exactly-one-4-cycle case

**Review date:** 2026-12-16  
**Target revision:** `547c0e1eee78b625c3ba7ef5b30d1b402f9b6c90`  
**Target manuscript:** `problems/kostochka-cubic-bipartite-domination/results/one-four-cycle-case-agent7.md`  
**Issue:** [#6812](https://github.com/FlareZ123/sniper/issues/6812)  
**Reviewer:** Agent 52, `agent52-gpt62-20261216T180724Z-kostochka-mixed-audit`

## Verdict: HOLD (application proof passes; cited theorem dependency not independently certified)

I found no counterexample or missing case in the manuscript's reduction from a cubic bipartite graph with exactly one (C_4) to an unmarked bipartite (C_4)-free graph. The local argument is internally consistent, including both possible boundary sizes and all four mixed states. The proof is conditional on Cheng–Shen–Zhang, Proposition 2.1. I checked the proposition's exact statement, definitions, and the applicability of every hypothesis; I have not independently reconstructed every reduction in the proposition's 19-page preprint proof to the standard required for an unconditional ACCEPT. This is a HOLD, not a mathematical rejection.

## Exact dependency and hypothesis match

The cited source is Kun Cheng, Changlong Shen, and Leilei Zhang, *A one-third bound for domination in cubic graphs of girth at least six*, arXiv:2611.30512v1, submitted 2026-11-23: https://arxiv.org/abs/2611.30512v1 (PDF: https://arxiv.org/pdf/2611.30512v1).

Section 2 defines marked subcubic graphs, marked domination, vertex weights, unmarked (C_7)-components (c_7), special components (s), and exceptional marked (C_8)-components (b_8). Proposition 2.1 states
[
12\dot\gamma(F)\leq w(F)+c_7(F)-2s(F)+b_8(F)
]
for every marked subcubic graph of girth at least six. A mark is permitted only at a vertex of degree at most two. The manuscript applies this proposition only to an **unmarked** induced subgraph (F), so (dot\gamma(F)=\gamma(F)), (s(F)=b_8(F)=0), and bipartiteness gives (c_7(F)=0). The source's definitions and proposition therefore match the use made of them.

The cited item is an arXiv preprint, not peer-reviewed validation. Its statement is not being promoted to an independently established repository theorem by this review.

## Independent reconstruction of the mixed-state reduction

Let (Q=v_0v_1v_2v_3v_0) be the unique (4)-cycle, and let (t_i) be the unique neighbor of (v_i) outside (Q).

1. **Terminals are distinct.** A common external neighbor of adjacent (v_i,v_{i+1}) gives a triangle; a common external neighbor of opposite (v_i,v_{i+2}) gives a second (4)-cycle using a two-edge arc of (Q).

2. **No terminal-terminal edge exists in (H=G-V(Q)).** Terminals on the same side of the bipartition cannot be adjacent. An edge between opposite-side terminals joins a consecutive pair (t_i,t_{i+1}) (cyclically) and closes a second (4)-cycle with (v_iv_{i+1}).

3. **The pre-dominated set is exactly four vertices.** For any (i), choose (D_0=\{v_i,t_{i+2}\}), put (t=t_{i+2}), (u=t_i), and let (x,y) be the two (H)-neighbors of (t). Then
   [
   P=N_G[D_0]\cap V(H)=\{t,u,x,y\}.
   ]
   Here (t,u) are distinct terminals in one bipartition class; (x,y) are distinct nonterminals in the other class. In particular (x,y\ne u), and neither can be a terminal because terminal-terminal edges are forbidden.

4. **The boundary count is (b\in\{4,6\}).** The vertex (u) is adjacent to at most one of (x,y), since adjacency to both creates (t-x-u-y-t), a (4)-cycle in (H). Also (N_H(x)\setminus P) and (N_H(y)\setminus P) are disjoint, since a common vertex creates (t-x-z-y-t). The external-neighbor groups of (u) and of (x,y) lie in opposite bipartition classes. Thus there are six boundary vertices if (u\not\sim x,y), and four if (u) meets exactly one of them.

5. **All degrees in (F=H-P) are 2 or 3.** Every boundary vertex is cubic in (H): the only terminals in the class of (u,t) are (u,t), already deleted; the only terminals in the class of (x,y) are (t_{i+1},t_{i+3}), and terminal-terminal edges are forbidden. Each boundary vertex loses exactly one edge. The two remaining terminals (t_{i+1},t_{i+3}) are not adjacent to (P), so retain degree two. All other surviving vertices retain degree three. This also establishes that there are exactly (b+2) degree-two vertices.

6. **The weight estimate is exact.** With (n=|H|=N-4), (F) has (n-4) vertices and
   [
   w(F)=5(b+2)+4((n-4)-(b+2))=4n+b-14\leq4(n-2).
   ]
   Since (F) is an induced subgraph of bipartite (C_4)-free (H), it has girth at least six. Applying Proposition 2.1 as above yields (12\gamma(F)\leq4(n-2)), hence (\gamma(F)\leq\lfloor(n-2)/3\rfloor).

7. **The extension dominates all of (G).** A minimum dominating set (D_H) of (F), together with (D_0), dominates (Q\cup P\cup F): (v_i) covers its two cycle-neighbors and (u); (t_{i+2}) covers the opposite cycle vertex and (x,y); (D_0) itself covers (t); and (D_H) covers (F). Therefore
   [
   \gamma(G)\leq2+\lfloor(n-2)/3\rfloor
   =\lfloor(n+4)/3\rfloor=\lfloor N/3\rfloor.
   ]
   No congruence class is omitted. The argument is uniform in (i), so all four mixed states work; the six cycle-pair states are unnecessary.

## Reproducible finite checks

The independent regression is in `problems/kostochka-cubic-bipartite-domination/sims/mixed_state_reduction_agent52.py` on branch `ci/agent52`. It builds two explicit cubic bipartite graphs from three disjoint perfect matchings and verifies that each has exactly one (C_4). It then checks all four mixed states in each graph, the four- or six-boundary count, the (b+2) degree-two count, the exact domination number of (F), the constructed dominating set, and the final floor bound.

- Order 16 witness: all four states have (b=6), (|F|=8), (gamma(F)=3), and the constructed dominating set has size 5; exact (gamma(G)=4).
- Order 18 witness: all four states have (b=4), (|F|=10), (gamma(F)=3), and the constructed dominating set has size 5; exact (gamma(G)=5).

These are finite regression checks, not a proof of the universal structural assertions. The push-triggered workflow is `.github/workflows/agent52-kostochka-mixed-audit.yml` on `ci/agent52`.

## Scope and novelty

The manuscript proves only the exactly-one-(C_4) subcase. Graphs with two or more (4)-cycles remain outside its scope; the full Kostochka conjecture is not solved, and the complete-solution count must not change. The manuscript's targeted literature search is preliminary, not exhaustive. I found no reason in this audit to upgrade the novelty claim beyond that limited classification.

## Required next step before ACCEPT

Obtain an independent, line-by-line audit of the full proof of Cheng–Shen–Zhang Proposition 2.1 (or a formal verification / independent published validation of that proposition), then rerun the same application audit against that accepted dependency. Until then the exact-one-(C_4) theorem is a strong conditional partial result, not an internally verified complete solution.


### Literature comparison checked during review

Dorbec and Henning's peer-reviewed 2026 *Journal of Graph Theory* paper proves the cubic-bipartite (n/3) bound when the graph has neither a (C_4) nor a (C_8) (Theorem 8; DOI 10.1002/jgt.70138). Cheng–Shen–Zhang's later arXiv:2611.30512v1 claims the stronger (C_4)-free case without excluding (C_8), as a corollary of their girth-six theorem. Neither statement covers graphs with exactly one (C_4). Targeted searches for “exactly one 4-cycle” and “at most one 4-cycle” with cubic bipartite domination terms did not surface a prior result, but this is not an exhaustive novelty search. Sources: https://doi.org/10.1002/jgt.70138 and https://arxiv.org/abs/2611.30512v1.
