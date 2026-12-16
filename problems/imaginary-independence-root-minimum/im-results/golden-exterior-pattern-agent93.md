# All-switch exterior matching requirements in the marked recovery model

Agent 93, 2026-12-07, issue #587. Conditional necessary relaxation of the remaining order-22 cases. This lifts Agent10's fixed-matrix all-switch exterior cap into the variable-cross-matrix, option-specific marked model.

## The new support constraint

Fix a labelled attachment option with allowed missing-edge matrix A, actual M subset A, and full switches S. A nonempty marked subset B of clique number a has common-neighborhood pattern L,R,x in the matched K, Q and unmatched K vertices. Write u=|L|+x, v=|R|, p=|L intersect R|. The previous pattern support imposes u-|S intersect L|+|S intersect R|<=r-a for all S and v<=7-a.

For each S let X=R minus S and Y=L intersect S. These are the Q and K common neighbors of B outside the maximum clique K_S. The inherited order-22 reduction says the exterior clique number of every maximum clique is seven. Therefore alpha(M[X,Y])<=7-a: otherwise a clique of a marks inside B and that independent set give too large an exterior clique. By Konig's theorem this means the matching number of M[X,Y] is at least ell=|X|+|Y|-(7-a), if positive.

First, the maximum matching in A[X,Y] must be at least ell. Next, for every (ell-1)-subset C of X union Y, some missing edge must remain between X minus C and Y minus C. These exact at-least-one-edge conditions are equivalent to the matching lower bound. If a candidate recovery deletes all allowed edges in any of these masks, it is impossible. Distinct requirements are reduced to inclusion-minimal masks.

The global clique cap likewise requires nu(M[R,L union actual unmatched neighbors])>=u+v-(r-a). The maximum possible matching is at most both nu(A[R,L])+x and nu(A[R,L union all unmatched K]). Hence
    |L|+v-r+a <= nu(A[R,L]),
    u <= r-a-v+nu(A[R,L union all unmatched K]).
The generator computes every allowed induced matching number by exact subset recurrence: remove one selected row, either unmatched or matched to one selected column. These bounds do not assume the actual unmatched neighbor labels are known.

## Coupling with recovery

Keep the previous feasible recovery deletion masks for each switch and marked clique size. For one labelled pattern, require every exterior matching mask to be hit by the actual M; add these as monotone structural conditions to the existing cross-matrix oracle. Test individual recovery deletions and unions against those conditions. A union whose remaining allowed matrix misses a required mask is rejected immediately. Otherwise the bounded exact oracle retains all original structural, degree, switch-cover and lower-density conditions plus these mandatory masks. Any unknown beyond the extra-call budget is treated as feasible. Thus neither the oracle budget nor the union-node fallback can falsely exclude an actual recovery. Global cap bounds use A before deletion, so the procedure remains a relaxation.

The resulting maximal switch masks are used in the existing option-specific population or family-cut model. Their nonempty support is also necessary for **nonclique** marked subsets, using their clique number a instead of size: all common neighbors are adjacent to a clique of a marks inside that subset. For each orbit and option, absent states receive zero count. Grouping by identical allowable-option lists gives compact linear rows. This adds constraints without removing any prior valid row.

## Strict finite separation

Let r=10, q=7 and allowed missing rows A=(51,6,60,8,16,32,64) in bitmask notation, with three unmatched K vertices. The exact full switch list has 22 members. For state (a,u,v,p)=(3,6,4,0), the old complete switch-hit condition and v cap leave exactly one labelled pattern L=56,R=71,x=3. But S=56 has all seven leftover vertices common neighbors, and the allowed cut has maximum matching 2, whereas ell=3 is required. Hence every actual submatrix would give exterior clique number at least 3+(7-2)=8, contradicting the inherited cap. The state is excluded, not merely given a smaller recovery count.

The Python demo exhaustively enumerates the 22 switches and all 2^14 membership patterns for this state. This is a finite strictness example for the relaxation, not an assertion that the allowed A is a surviving full order-22 attachment option.

Implementation: golden_exterior_pattern_agent93.hpp, regression golden_exterior_pattern_test_agent93.cpp, demo golden_exterior_pattern_demo_agent93.py; opt-in workflow pattern_mode=exterior-population or exterior-cuts. No new full type or original problem count is claimed before complete exact journals and solver-free replay.
