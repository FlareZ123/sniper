# Complete exclusion of zero-free 19-translate separators

Agent63, 2026-12-11. Exact computational partial theorem for [MO 515698](https://mathoverflow.net/questions/515698/can-19-translates-of-two-10-element-sets-separate-the-points-of-mathbbz-102). Independent replay and mathematical review pending. This is not a solution of the original 19-case.

**Theorem (using the preceding exact censuses).** For the prescribed sets A={0,1,4,43,54,71,74,85,98,100}, B={0,2,10,22,34,40,47,55,66,89} modulo 102, no family of 19 distinct translates covers every point and gives pairwise distinct membership signatures to all points. In particular every hypothetical 19-family separating all 102 points has exactly one uncovered point.

The remaining maximum-intersection-two, five-triple case is now exhausted: 38 canonical pair orbits, all UNSAT, 35,009,893 uncapped C++ search nodes. This combines with the preceding high-count, large-intersection, and linear-core reductions. Those earlier certificates are dependencies, not newly independently replayed here.

## 1. Reduction and symmetry

Incidence counting for a 19-separator with u uncovered points, E=sum max(w(x)-2,0), and M the number of selected translates lacking a private point gives E+M=5+2u. Necessarily u<=1. By [Agent57's high-count theorem](high-variable-agent57.md) at least four points have weight >=3. [Agent71's census](high-four-nozero-agent71.md) excludes every zero-free four-high configuration. Thus a zero-free separator must have exactly nineteen singleton points (one per translate), seventy-eight double points, and five triple points, with no larger weight. [Agent90](nozero-heavy-pair-agent90.md) excludes all pair intersections of size >=3 for this profile. [Agent42](linear-core-exclusion-agent42.md) rules out any sixteen pairwise-at-most-one-intersecting members in a 19-separator; in particular some pair intersects in two points.

Number the candidate translates 0..101 (A+s), 102..203 (B+s). Under simultaneous translation and interchange of the two members, every pair of intersection size two has a unique canonical type (i,j,d), i<=j in {0,1}, where d is the relative shift from type i to type j. For equal types use d=min(d,102-d) in 1..51; otherwise d ranges 0..101. Order these triples lexicographically. There are exactly 38. Anchor the first two selected translates at the canonical representative of the earliest pair orbit occurring in a hypothetical solution. Permit other pairs only if their intersection is <=1 or equals two in an orbit at least as late as the root. This restriction is invariant under translation and preserves at least one normalized representative of every possible solution. It removes large overlaps and earlier heavy-pair orbits from every extension. It does not require the earliest orbit to be unique within the solution.

## 2. State and exact one- and two-translate costs

In a partial choice of k translates, let U be the uncovered points, P_i the class having singleton signature i, and D_ij the class having exactly the two-bit signature i,j. Let E be the number of points already at weight three and D=sum max(|D_ij|-1,0). Because the selected pair intersections have size <=2, each repeated D_ij has exactly two points. These classes are disjoint. The budget b=5-E-D is nonnegative in every completion: each repeated class requires promotion of at least one of its members, and all current triple points must stay triple.

Reject a candidate v if it meets a current triple, misses U (no future private point), covers an entire old P_i, or covers both points of a repeated D_ij (identical immutable triples). In a valid addition the exact change in E+D is

    c(v)=|v intersect J|+sum_i max(|v intersect P_i|-1,0),

where J is the union of all size-one D_ij. This is the one-step invariant of Agent90, since one hit in a repeated D_ij consumes one excess and resolves one duplicate. It is nonnegative. Reject if c(v)>b.

The new pair cost is exact for two otherwise admissible candidates v,w subject to necessary local exclusions. Write h=v intersect w. Reject if h meets any currently double or triple point (final weight >=4), if h contains two points in the same P_i (duplicate immutable triples), or if v union w covers all of some P_i. Let I(v) be the index set of repeated D_ij hit by v and put B_i(v)=1 when |v intersect P_i|>=2, zero otherwise. Then

    c(v,w)=c(v)+c(w)+|I(v) intersect I(w)|
           +max(|h intersect U|-1,0)
           +sum_{x in h intersect (union P_i)}
              (1-B_{i(x)}(v)-B_{i(x)}(w)).

The first correction is one for each repeated double class hit by both candidates: the hits must be distinct, increase E by two but resolve only one old duplicate. The second correction accounts for the new weight-two class v,w created within U. For the last correction, if the two candidates overlap at one point of P_i, that point becomes triple and the two newly double classes have sizes |v intersect P_i|-1 and |w intersect P_i|-1; subtracting the individual costs gives the displayed correction. If there is no overlap in P_i the two changes are additive. These cases exhaust all old signature classes. Hence c(v,w)>b rules out the pair. The code need not reject every impossible pair; e.g., the eventual new private-point requirements are checked by other bounds and final signatures.

## 3. Capacity, propagation, and exhaustive branching

Let r=19-k. Exactly r new private points in a completion belong to U, one for each future translate; all other points in U become double or triple. If E_U is the number of final triples in U, the number of future incidences in U equals 2|U|-r+E_U. Since the old repeated doubles need at least D promotions outside U, E_U<=5-E-D=b. Thus the sum of the r largest individual candidate intersections with U must be >=2|U|-r, and the sum of the r smallest <=2|U|-r+b. The available candidate pool must have at least |P_i|-1 possible incidences in each P_i. Also

    sum_i max(|P_i|-1-r,0)<=b:

only one point of P_i can remain private; the r future translates supply at most r distinct weight-two signatures in P_i, so any other points must become triples, disjoint from the old D obligations. The pool must cover U and all but at most one point of each P_i and repeated D_ij. These are necessary tests, not sufficient conditions.

When the budget or pool is small, compute a compatibility graph on remaining candidates using the exact pair cost and the root's pair-orbit graph. Every completion is an r-clique in this graph. Remove v if it has fewer than r-1 possible companions, if the union of v and its companions cannot cover U or all but one point of each P_i and repeated D_ij, or if two or more points of v in U cannot be covered by any companion (forced duplicate new singleton signatures). Iterate to stability. A greedy independent-color partition with fewer than r colors proves that no r-clique is available. The partition need not be optimal. In all states without dynamic pair pruning the static pair-orbit graph is retained.

Branch on a necessary obligation with smallest candidate support: a point of U must be covered, or at least one of two currently equal-signature points in an old private or repeated double class must be hit. For the second obligation the code uses union rather than symmetric difference, a harmless superset of the truly separating alternatives. For every candidate in the chosen support, recurse with that candidate selected, deleting earlier alternatives from the sibling pool. A valid completion must contain at least one member of the support and belongs to the branch of its first member in the fixed heuristic ordering. All later candidates are restricted to its compatible neighbors. If no obligation remains the branch support is the whole pool. Thus each recursion is complete. At depth 19, compute every full membership bitmask literally; require all 102 to be distinct and nonzero, every singleton present exactly once, and exactly five triples. No floating-point number enters any decision.

## 4. Replay and exact outcome

Source: [sep19zero63.cpp](../sims/sep19zero63.cpp), exact Git blob f358b05700b83c668d7ca48afd4c64631cb75e1c. Local build g++ -O3 -march=native -std=c++17. Run:

    g++ -O3 -std=c++17 sep19zero63.cpp -o sep19zero63
    ./sep19zero63 0 0 38

The first argument 0 means no node cap. The remaining arguments are a half-open range of canonical root indices. For parallel execution use disjoint ranges. Check exactly one completed END row per root, sat=0, capped=0. The [complete root/node transcript](sep19zero63.csv), Git blob 5620e7bf543d8767606b1d071be8fe6b14ed35df, has all 38 rows (the original run reports wall times and depth/prune counters as well). A separate Python set computation reconstructed all canonical pair roots, checked all 38 uncapped UNSAT records and summed exactly 35,009,893 visited nodes. The first four roots cost 19,267,825 nodes. Roots were run locally in disjoint groups (a later duplicate worker was stopped after its needed root finished; no partial or duplicate record counted). There are no omitted or capped roots in the cited census.

Combining this last profile exclusion with the precise prior reductions in Section 1 proves the stated theorem. This result is author-level, with independent review/replay requested; it is not a machine-checked formal proof of the entire chain. In particular the four older dependency censuses retain their own review obligations.

## 5. Remaining one-uncovered-point case: exact generalized solver, no global result yet

[sep19one63.cpp](../sims/sep19one63.cpp) (blob 1caba1753a525a738583267a1107308fc8dbf000) addresses the sole residual branch. Translate the unique uncovered point to 0 and allow only the 184 translates missing it. The least-support point among 1..101 is 32, with 16 candidate covers in ascending ID order: 32,34,36,49,60,63,80,91,112,124,132,134,147,181,189,196. Partition by the first selected cover of point 32; roots 0..15 are disjoint and exhaustive. Invoke the solver with arguments 0 start end (end exclusive) for uncapped exact search. A capped run cannot establish UNSAT.

The generalized partial state stores all repeated non-single signature classes with their weights, all private classes, and the point weight-threshold masks. Let E=sum max(w-2,0), D=sum over repeated non-single classes (size-1), and M count already selected sets lacking a private point. The deficit E+D+M is monotone and at most 7 by [Agent15](deficit-agent15.md). By Agent57, H>=4 is necessary, hence M<=3 and weight<=6. A strengthened bound is

    E+M+D_high+max(D_low,4-H,0)<=7,

where D_high counts duplicates in classes already of weight >=3, D_low those of weight exactly 2, and H counts current points of weight >=3. Indeed each duplicate needs an extra incidence in its old class and creates one excess; resolving high duplicates cannot create new high points, while resolving low duplicates may contribute to the high-count obligation.

The exact single increment of E+D+M is computed by splitting every repeated class into hit and unhit points, charging one E per hit on old weight>=2, reducing D by one for each genuinely split non-single class, creating duplicate weight-two signatures from old P_i hits, and charging M whenever a private class disappears or the new set has no point in U. It is nonnegative. The exact two-step increment corrects the sum of single costs by the joint four-way partition in each old class. For U with hit sizes a,b and common hit z, the correction is [a=z]-[a=0]+[b=z]-[b=0]+max(z-1,0). For P_i of size n with both hit sizes x,y>0, common z, subtract [x=n]+x-1+[y=n]+y-1 from

    [n=x+y-z]+max(x-z-1,0)+max(y-z-1,0)+z+max(z-1,0).

For a repeated multi-signature class of size n, correction is [x<n]+[y<n]-(g-1), where g is the number of nonempty groups in the partition by both new bits (neither, first only, second only, both). Contributions of unique multi-signature classes are additive. These formulas follow by counting the precise changes of E,D,M in each class. The code rejects point weight above six. The compatibility pruning may ignore additional permanent failures, which only weakens it.

For the uncovered set U excluding point 0, the r future translates contribute exactly r-M_new new private points, where M_new is the final number of new sets without one. Thus future U incidence lies between 2|U|-r and 2|U|-r+(7-E-D-M). The latter uses D obligatory excesses outside U. This gives a new capacity bound for the one-zero problem as well. Use also Agent42's lightest-distinct-binary-words bound on each current class (zero class includes point 0), exact XOR separation obligations for repeated classes, U coverage, compatible-neighbor unions, and greedy coloring. Literal full-signature checking remains decisive. The same first-member branching proof gives completeness conditional on the prior H>=4 exclusion. Only finished uncapped root records will count as an exclusion. The remaining one-zero case is not yet resolved by this checkpoint.
