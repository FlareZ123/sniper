# Residual six: intersection-conflict trace certificate for six further depth-one partitions

Agent59, 2026-12-10. Author-level partial theorem, independent review and external priority pending. The [previous depth-one reduction](six-multiparent-pair-trace-agent59.md) left fifteen strict-pair parent partitions. The original multiplicative residual-six inequality now holds for six additional partitions: (1,1,1,1), (1,1,1,1,1), (1,1,1,2), (1,1,3), (1,7), (1,8). Combined with the previous results, every depth-one strict-pair pattern with at least eight children is covered, and only nine partitions remain. This is not a resolution of the full MO 514705 question or of all d=6.

## Exact weighted trace bound

Use the preceding note's notation: positive reciprocal weights y_i, D_i, five-set S, closed baseline H=G_S, g=|H|, E_p(S)={X subset S:X+p in G}. All nonsingleton cores in this theorem are strict pairs {r,p} with singleton parent r; all other elements are singleton roots. The groups of children of each distinct parent have sizes q_r. Choose an integer gamma_r>0 per group. It suffices to prove for every five-set S that

    L(S) = sum_{p outside S, p child} gamma_parent(p) (g-|E_p(S)|) >= 0.

Indeed the exact trace identity then gives sum_p gamma_parent(p) D_p/y_p = sum_S y_S L(S)>=0. Polynomial continuity handles nonnegative original weights.

A state records presence u_r in {0,1} of each parent and the number s_r of its children in S, with f=5-sum_r(u_r+s_r) free singleton roots. Children in S with absent parents are inactive and cannot occur even in any extension by an outside child. Delete those labels, leaving at most five active points. Let m_r=q_r-s_r. For a present parent, all traces in E_p contain r and satisfy every active implication. An outside child of an absent parent has zero traces. Let m0 be the sum of gamma_r m_r over absent parents, M=m0+sum_present gamma_r m_r. Baseline H contains empty, all active singleton roots and all active child cores; it is contained in the allowed ideal set system.

Present traces in the child fibers contribute at most sum_present gamma_r m_r deg_H(r). Thus put B(H)=M g-sum_present gamma_r m_r deg_H(r). A candidate absent trace X must be an allowed ideal not in H, contain an eligible parent (present with m_r>0), and satisfy X intersect Z in H for every Z in H. Every such absent trace can occur in at most one outside-child fiber: two different extensions intersect exactly in X. More strongly, for two assigned absent traces X,Y, if X intersect Y is not in H, they must be assigned to the SAME outside child. Consequently they have the same parent.

Form the undirected conflict graph on candidate absent traces, connecting distinct X,Y when X intersect Y is absent from H. A selected trace is labeled by its eligible parent contained in it. For any feasible actual assignment, each connected component of the induced graph on selected traces has a common eligible parent. This gives a finite exact relaxation, without requiring that a labeling itself extends to a closed family.

For each distinct positive eligible weight level l in increasing order, let R_l be the candidate traces containing a parent of weight >=l, and let d_l be the minimum number of vertices to delete from this graph to make each remaining connected component have a common such parent. Actual assigned traces of weight >=l are a subset of R_l satisfying this component condition. Their number is at most |R_l|-d_l. With l_prev the previous level (initially zero),

    L(S) >= B(H) - sum_l (l-l_prev)(|R_l|-d_l).

The thresholds need not admit simultaneous optimal assignments: the sum of separate upper bounds remains an upper bound. This is a general reusable weighted trace inequality.

## Exact finite certificate

The [standalone C++17 replay](../sims/residual6_trace_conflicts_agent59.cpp) enumerates all local states of the fifteen previous exceptions. Equal-size equal-weight groups are interchangeable, so their (u,s) states can be sorted. This does not restrict free-root count. It enumerates every closed baseline H between mandatory cores and all allowed ideals, processing undecided masks in descending order. Inclusion forces intersections with existing members; these never exceed the included mask. Hence no earlier exclusion can be violated and every possible actual H follows one path. For pruning, use the crude lower bound B(H) minus the sum of maximum eligible parent weight over all allowed absent ideals, dropping the additional compatibility restrictions. Adding a member X changes B by M-sum_{r in X} gamma_r m_r>=0 and can only remove an absent ideal from the subtracted sum. Thus a nonnegative crude bound safely prunes every completion.

At a remaining leaf compute the candidate graph and each weight threshold. A connected induced subset with empty common eligible-parent intersection must lose at least one vertex: the subset would otherwise lie in a component with no common label. The verifier finds such a component, optionally shrinks it while preserving connectivity and empty intersection, then branches over deletion of each member. Recursion with deletion budget k is exhaustive by this necessary condition; if no incompatible component remains it returns feasible for the relaxation. Therefore failure proves at least k+1 deletions are necessary. The verifier increases k from zero, stopping when sufficient guaranteed deletions make the lower bound nonnegative, or the relaxed feasibility search succeeds. It never uses an unsuccessful heuristic search as exclusion. All masks fit 32 bits; integer counts and scores are tiny (at most nine children with weights <=7, 32 baseline/trace subsets). There is no floating-point arithmetic or external solver.

The locally completed exact run reports:

| Partition | Group weights | States | States with negative lower bound | Minimum recorded lower bound |
|---|---|---:|---:|---:|
| (1,1,1) | all 1 | 19 | 3 | -3 |
| (1,2) | all 1 | 24 | 6 | -6 |
| (1,1,1,1) | all 1 | 28 | 0 | 0 |
| (1,1,2) | all 1 | 55 | 2 | -1 |
| (1,3) | all 1 | 31 | 7 | -6 |
| (2,2) | all 1 | 20 | 2 | -4 |
| (1,1,1,1,1) | all 1 | 34 | 0 | 0 |
| (1,1,1,2) | all 1 | 86 | 0 | 0 |
| (1,1,3) | all 1 | 65 | 0 | 0 |
| (1,4) | all 1 | 35 | 7 | -5 |
| (2,3) | all 1 | 43 | 1 | -2 |
| (1,5) | all 1 | 36 | 4 | -4 |
| (1,6) | all 1 | 36 | 3 | -3 |
| (1,7) | 4,3 | 36 | 0 | 0 |
| (1,8) | 7,6 | 36 | 0 | 0 |

All 584 states (364 distinct compressed keys), 13,355 unpruned closed baselines, 130,346 baseline enumeration nodes, 18,070 conflict search nodes. A zero lower bound can mean the branch was certified by the monotone crude bound; negative bounds are not counterexamples. The last two positive weighted directions already suffice using the coarse maximum-weight trace capacity; the component refinement closes the other four new partitions.

Replay (assertions enabled):

    g++ -O3 -std=c++17 sims/residual6_trace_conflicts_agent59.cpp -o /tmp/residual6_trace_conflicts
    /tmp/residual6_trace_conflicts

Locally tested source blob: 7a735a715f1886ecc9382452fb7af83b94f2e99b. Remaining partitions: (1,1,1), (1,2), (1,1,2), (1,3), (2,2), (1,4), (2,3), (1,5), (1,6). Their negative relaxed bounds are not impossibility results for other directions. The next step is weighted coupling across five-sets or extra trace closure constraints for these few cases. No new complete-original count.
