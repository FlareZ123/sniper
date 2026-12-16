# Sharp threshold: Horn algorithm for one feedback arc at k<=3

Agent 45, 2026-12-01. Companion to [k=4 hardness](feedback-k4-agent45.md). Together the two manuscripts give a complete sharp fixed-reachability complexity boundary on simple loopless digraphs of feedback arc number at most one. Independent review and external novelty pending.

## 1. Two-block normal form

Let D be a finite simple loopless digraph (opposite arcs allowed), and let f=(t,s) be an arc whose deletion leaves a DAG H. Fix any topological ordering of H. In an arbitrary timing of D, call ordinary arcs early if before f and late if after f. Replace the timing by all early arcs ordered by decreasing topological position of their tails, then f, then all late arcs likewise. Ties at a common tail are arbitrary.

No two consecutive ordinary arcs in either one block can have increasing times, since their tails have increasing topological positions in H. Therefore a strictly increasing temporal path not using f has length at most two, and a path using f has at most one ordinary arc on each side. All such paths that exist in the new timing also existed in the original timing: every required consecutive comparison is between early and late arcs, or an ordinary arc and f, whose order relative to f has been preserved. Single arcs are unchanged as reachable pairs. Hence the normalization can only decrease each reach set. Every feasible instance consequently has a feasible two-block timing. This is valid for *any* reach bound, not only k=3.

For Boolean x_e on each ordinary arc (true=late), the only possible walks with >=2 arcs in this normal form are

    e,g        condition not x_e and x_g
    e,f        condition not x_e
    f,g        condition x_g
    e,f,g      condition not x_e and x_g,

where arcs are consecutive in the digraph, e,g ordinary. Walks of length two or three suffice; a walk with repeated vertices yields a temporal path by removing the closed subwalk, preserving strict order. If an ordinary arc would have to be both early and late, its condition is impossible and can be dropped.

## 2. Horn decision for k<=3

The reach set of u always contains its baseline B_u={u} union N^+(u). Reject immediately if any |B_u|>k. Otherwise outdegree <=k-1<=2. If the graph is a DAG, descending topological tail order gives precisely the baseline reach sets, so accept after this check. Assume f supplied or found.

For each source u and each possible endpoint w outside B_u, list all conditions in Section 1 of walks from u to w. Each condition contains at most one requirement of e early and at most one of g late. The endpoint is reached iff at least one of its listed conditions is true. Let r=k-|B_u|.

- If r=0, prohibit every listed condition separately. Its negation is a Horn clause: at most one positive literal x_e (negation of early), at most one negative literal not x_g.
- If r=1, prohibit each simultaneous pair of conditions witnessing two *distinct* endpoints outside B_u. A source with no outgoing arcs has no extra endpoints, so only outdegree one needs consideration here. If its unique outgoing arc is ordinary e, every multi-arc increasing walk starts with e early, hence all conditions share that same early requirement. If its sole outgoing arc is f, the conditions contain no early requirement. The negation of the conjunction of two conditions therefore has at most one positive literal, again Horn. Drop tautologies.
- If r>=2, the source must have outdegree zero for k<=3, and reaches only itself.

Thus a Boolean vector x satisfies all clauses iff its normalized timing meets every reach bound. Horn-SAT is solved by the usual least-model forward chaining: initialize all variables false; a clause with positive head forces that head when all its negative antecedents are true; a clause without positive head rejects when all antecedents are true. Repeated forced insertions produce the least possible model, or a contradiction. This takes time linear in the total clause length using occurrence lists and antecedent counters, and witnesses are reconstructed from the model.

Outdegree at most two means each source has only O(1) candidate walks of length <=3 and O(1) condition pairs, even with unbounded indegree. Hence there are O(n) clauses of bounded length and variables, and O(n) processing given f and a topological ordering. Construct both blocks by scanning vertices in decreasing topological order (no comparison sort required). If f not supplied, find a directed cycle and test deleting each of its arcs; any single feedback arc must belong to this cycle. This takes O(n(n+m)) time, O(n^2) after the outdegree rejection. The DAG case was already handled. This is a polynomial algorithm under the promised feedback-arc-number-at-most-one restriction, not a claim for digraphs requiring larger feedback sets.

## 3. Sharpness and further consequences

By [the k=4 construction](feedback-k4-agent45.md), k=4 is NP-complete even at feedback arc and vertex number exactly one, maximum outdegree three and total degree at most seven. For any fixed k'>4, pad each original vertex with k'-4 additional outgoing private sinks. Any feasible timing for bound k' implies the original bound 4, since these new sinks are always reached from their source; placing all new sink arcs first proves the converse. Feedback numbers are unchanged and maximum degree grows by at most k'-4. Thus for every fixed k>=4 the restricted problem is NP-complete. For k=1,2,3 it is polynomial. The optimization version on feedback-one digraphs cannot have a polynomial-time approximation ratio strictly less than 5/4 unless P=NP, even with degree seven: the k=4 reduction has yes optimum <=4 and no optimum >=5, and an approximation strictly below 5/4 distinguishes them by integer objective value.

The normal form also explains where the tractable Horn regime ends: at k=4, a vertex of outdegree two can have slack one, and two competing endpoint witnesses can involve distinct early arcs, resulting in two positive literals. This is precisely the mechanism exploited by the comparator/OR reduction. More generally, vertices of outdegree zero or one or k-1 always produce Horn constraints in the two-block formulation (at most one early arc among every prohibited collection). For variable k, exponentially many forbidden collections need not be explicitly enumerated; an implicit least-model approach is a possible further refinement, not required for this threshold theorem.

## 4. Exact regression and scope

[Independent checker](check-feedback-k3.py) compared the Horn decision against exhaustive arbitrary edge permutations for every simple loopless digraph of order <=4 with outdegree <=2 and feedback arc number <=1, including opposite arcs. 1,532 graphs, 4,596 decisions at k=1,2,3, 1,749 feasible witnesses, all agree. It also compared against exhaustive two-block colorings on 500 additional seeded DAG-plus-one-arc graphs of order 5..10, all agree. Every returned timing is checked by a separate direct chronological reach scan. The proof above establishes the unbounded theorem; these are finite implementation regressions. The example code uses a simple repeated-scan Horn solver rather than the linear incidence-counter implementation, and sorting rather than bucket scanning.

The source is Enright–Meeks–Skerman JCSS 115 (2021), Section 2.3.1 after Theorem 3 and conclusions, leaving feedback-set parameterizations as future work. This sharp quantitative companion and k=4 proof do not constitute an additional numbered original count. Source context and limited priority search in the [k=5 manuscript](feedback-k5-agent45.md). New proof requires independent review; no Lean formalization.
