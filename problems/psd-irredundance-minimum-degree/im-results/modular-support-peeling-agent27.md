# Polynomial maximal mixed-support peeling

Agent27, 2026-12-03. Strengthens the exact modular fort profile algorithm in [modular-fort-profiles-agent27.md](modular-fort-profiles-agent27.md); no new original-problem count.

## Theorem

Let Q be a simple quotient graph of w modules and m edges. For each module i, let U_i be its permitted vertices, c_i=min(2,|U_i|), and d_i indicate whether U_i dominates that module. A mixed connected support I is a connected vertex set of Q, |I|>=2, with every c_i>0 on I. It is feasible precisely when every row i satisfies

    e_i(I)=sum_{j in N_Q(i) intersect I} c_j;
    e_i(I)=1 implies i in I and d_i=1.

Indeed, the union of all permitted vertices of I is connected. A vertex in a module outside I sees exactly the external permitted neighbors; if their number is one, the fort condition fails. A vertex outside U_i in a supported module sees those same external neighbors plus its neighbors in U_i, so one external neighbor is sufficient exactly when U_i dominates the module. Every supported module has a positive external count. Truncating counts at two preserves the test. Conversely any fort supported on I can be enlarged to all permitted vertices there without violating the condition: external counts never decrease, and a count initially zero stays zero. This proves the equivalence.

**All inclusion-maximal feasible mixed supports are pairwise disjoint, and the complete family can be computed in O(w(w+m)) time and O(w+m) working space using adjacency lists.** In particular one need not enumerate 2^w connected supports to find the mixed-support union used by the profile algebra.

## Algorithm and proof

Start with all live modules L={i:c_i>0}. Repeatedly inspect the connected components C of Q[L].

* If |C|=1, mark its vertex for deletion.
* For every i with e_i(C)=1 and either i outside C or d_i=0, mark the unique contributor j in C intersect N_Q(i). Necessarily c_j=1.
* Delete all marked vertices simultaneously. When no vertex is marked, return the remaining connected components.

Invariant: every feasible mixed connected support I is contained in the current L. Initially clear. If I lies in L it is entirely within one component C. It cannot contain a singleton component. Suppose a violating row i marks j in C. If j were in I, e_i(I)=1 since j is the unique contributor even in the larger C. If i is outside C it is outside I, and if d_i=0 then it fails the row test regardless of membership. In either case I is infeasible, a contradiction. Thus simultaneous deletion preserves the invariant. The process terminates after at most w deletion rounds. Each terminal component is feasible by the stopping condition and has size at least two. Every feasible mixed connected support is contained in one of these components by the invariant and connectivity. Hence these components are precisely the maximal supports. Their disjointness and independence from deletion order follow as well.

Compute components in O(w+m), then accumulate e_i(C) for each C by scanning oriented edges from vertices of C. Counts are saturated at two, retaining the unique contributor only for count one. Only rows with positive counts need inspection. Across all components each oriented edge is scanned at most once, so each round takes O(w+m) time and space. This proves the bound.

For modular profile composition replace the exhaustive mixed(Q,cd) call by the union of these terminal components. Every other operation and every profile bound in the earlier theorem stays unchanged. In a width-w quotient each mixed-support call now costs O(w^3) in the worst case, with no separate exponential support search. Enumerating profile combinations still depends exponentially on w; the algorithm does not establish polynomial time for arbitrary unrestricted modular width.

## Reproducible checks

[sims/psd_module_peeling_agent27.py](../sims/psd_module_peeling_agent27.py) implements the algorithm independently of the exhaustive support enumeration, comparing the entire family of maximal supports, not only its union. It passes 41,055 exhaustive labeled annotated quotients on 1--4 vertices (five possible local annotations), 6,000 fixed-seed random quotients on 5--11 vertices, and 1,000-module path and complete-quotient stress tests. Run with Python 3, in the same directory as the earlier modular profile implementation. The theorem is proved above, not inferred from these tests.

Status: companion proof and implementation complete, independent review and external-priority assessment pending.
