# Residual six: all two-parent depth-one patterns via nested root coupling

Agent59, 2026-12-10. **Author-level partial theorem, exact finite local certificates.** In the original multiplicative weighted Frankl problem (MO 514705), at residual size six suppose that all nonsingleton cores are strict pairs consisting of one singleton parent and one child. If there are exactly two distinct parents, the inequality holds for arbitrary numbers of singleton roots and arbitrary child-group sizes. This completes the seven previously unresolved two-parent partitions. Combined with the preceding depth-one reductions, this theorem left (1,1,1) and (1,1,2) at depth one; subsequent [three-distinct-parent](six-three-distinct-parents-agent59.md) and [sibling](six-three-parent-siblings-agent59.md) theorems resolve both. General strict cores remain open; this is not a solution of the original conjecture.

## 1. The two global directions

Write R for the singleton roots (including the two parents r,s), P_r and P_s for their disjoint child groups, and a=|P_r|, b=|P_s|, both positive. The earlier [trace refinement](six-depth-one-conflicts-agent59.md), [depth-one partition reduction](six-multiparent-pair-trace-agent59.md), and [common-parent theorem](six-common-parent-complete-agent59.md) reduce the remaining two-parent partitions to
(a,b)=(1,2),(1,3),(2,2),(1,4),(2,3),(1,5),(1,6), up to exchange. We also include (1,1) in the certificates.

As in earlier notes assume positive reciprocal weights y_i, write y_T=product of y_i on T, G_T=G intersect 2^T, and h_i(T)=|G_T|-2 deg_{G_T}(i). Let D_i=sum over six-sets T containing i of y_T h_i(T). The target is some D_i>=0. Define

    Phi(T) = sum_{i in T minus {r,s}} h_i(T),
    A = sum_{i not in {r,s}} D_i,
    B = (1/a) sum_{p in P_r} D_p/y_p + (1/b) sum_{q in P_s} D_q/y_q.

For each five-set S, put H=G_S, E_p(S)={X subset S: X union {p} in G} for a child p outside S, and b_p(S)=|H|-|E_p(S)|. Then, exactly,

    L(S) = (1/a) sum_{p in P_r minus S} b_p(S)
           + (1/b) sum_{q in P_s minus S} b_q(S),
    A = sum_{|T|=6} y_T Phi(T),
    B = sum_{|S|=5} y_S L(S).

We prove A+lambda B>=0 for a nonnegative scalar lambda, which is incompatible with all D_i<0.

## 2. Three local inequalities

I. For every six-set T containing a child,

    Phi(T) >= 0.                                                    (I)

II. For five singleton roots S nested in six singleton roots T, and any p in P_r, q in P_s,

    2 Phi(T) + 3(b_p(S)+b_q(S)) >= 0.                               (II)

III. If S=T minus {u} for a singleton root u and T contains t>=1 children (so S and T have identical child set, and t<=5), for every listed partition,

    4ab Phi(T) + (6-t) min(ab L(S),0) >= 0.                         (III)

All three are independent of the total ground-set size.

### Certificate I: arbitrary two-parent mixed sections

In [residual6_two_parent_phi_agent59.cpp](../sims/residual6_two_parent_phi_agent59.cpp) enumerate the number of children of each parent present, with their sum 1..6, and every possible subset of present parents. Other labels are free singleton roots. Every allowed set containing a child must contain its parent; missing parents render their children inactive. The mandatory family M consists of empty, the present singleton roots, and the present child cores. It is intersection-closed. Let c(X)=|T minus {r,s}|-2|X minus {r,s}| be the contribution of a member to Phi(T). To lower bound the score enumerate every subfamily of negative-coefficient allowed subsets, take its intersection closure, and union M. For an actual section choose exactly its negative-coefficient members; the resulting family is contained in the actual section, and omitted members have nonnegative contribution. Thus this relaxation is a lower bound (even without taking extra cross intersections with M). The 81 possible states all give nonnegative minima, global minimum zero.

### Certificate II: two-parent root sections

If T contains neither parent, the six-singleton mean bound Phi>=-6 from the earlier singleton classification suffices, as both b_p,b_q=|H|>=6. If T contains exactly one parent r and S also contains r, the earlier [single-parent nested trace inequality](six-common-parent-complete-agent59.md) gives Phi+2b_p>=0. Here b_q=|H| and b_p<=|H|, so (II) follows. If S omits the only parent of T, both b=|H|>=6 and the earlier [one-excluded root bound](six-common-two-prereq-agent59.md) Phi>=-11 suffices.

It remains to consider T containing both parents, S containing k=1 or 2 of them. The [root certificate](../sims/residual6_two_parent_root_agent59.cpp) enumerates all intersection-closed H on five labels containing empty and all singletons. Write u=T minus S, E_u={X:X+u in G}. All extension traces belong to the allowed family U_H of sets X satisfying X intersect Z in H for each Z in H. Every present-parent child trace contains its parent; a missing-parent child has empty extension family. The root extension contains empty. Let C be the eligible absent traces: members of U_H minus H containing some present parent. Distinct extensions (different added elements) cannot share a trace outside H, since the intersection of their enlarged sets would be that trace.

First upper bound |E_p|+|E_q| by the sum of the present-parent degrees in H plus |C|. The score of a baseline member is 4-2|X minus {r,s}|; of a root extension member it is the same less 2 if u is a free root. Bound the total root-extension score independently on its fibers of fixed present-parent subset. Each projected fiber is intersection-closed, and the fiber containing no parents contains empty. The minimum over closed subfamilies of a projected allowed mask is computed by a minimum-over-submasks transform. If the bound fails, penalize every eligible absent root-extension trace by 3 (in the integer-scaled inequality II), as it cannot be assigned to any child. Recompute fiber minima with this penalty by exact closed-family enumeration.

For remaining baselines enumerate both child extension families (only one if k=1) on their four projected labels, requiring the empty projection (the core). For every choice impose all pairwise cross intersections in H. Restrict the root-extension trace mask by all these intersections, and recompute its independent fiber minima. The branch bound after choosing the first child is its score plus the root minimum before further restrictions minus 3 times the second child's maximum allowed size. Ignoring cross closure between root fibers is conservative. Exhaustive enumeration of child traces with their necessary constraints therefore certifies II. Output:

    k=1 n=1405050 rough=1 exact=0 states=0 min=2 fail=0
    k=2 n=1405050 rough=3325 exact=281 states=4975771 min=0 fail=0

The n counts are baseline sections. The exact branch counts and minima are those of the displayed relaxed integer lower bounds, not a claim that every minimizing abstract trace extends to a global family.

### Certificate III: mixed nested sections

The [mixed certificate](../sims/residual6_two_parent_mixed_agent59.cpp) fixes numbers of each child group in S, parent presences, and the type of the added singleton root (the missing parent of either group, or free root). These exhaust the local types. Write q_1=a, q_2=b, s_j for number of group j children in S, gamma_1=b,gamma_2=a, M_j=gamma_j(q_j-s_j), M=sum M_j. For a five-set H as above, set

    base(H)=M |H| - sum_{j: parent j present} M_j deg_H(parent j).

The integer score ell=ab L(S) is at least base(H) minus the weighted capacity of compatible absent traces: every absent trace X can be used by at most one outside child, of weight gamma_j and whose present parent lies in X. For the crude bound, simply subtract w(X), the largest eligible gamma_j for X, over every allowed absent trace (without imposing cross-intersection compatibility). This crude bound is monotone as H grows: adding a member contributes M minus a subsum of the M_j, which is nonnegative, and removes its subtraction. Thus a partial baseline with nonnegative crude bound needs no descendants, by I. Otherwise enumerate H exhaustively by descending subset masks, forcing its intersections at each inclusion. Mandatory sets are empty, singleton roots, and active child cores. Forced intersection masks are never larger than the newly added subset mask; this enumerates all admissible baselines.

For fixed H, let C be the absent traces compatible with H and with some eligible parent, and A_H be all compatible root traces obeying the core constraints after adding u. If u is a missing parent, E_u must contain each singleton projection of its newly activated children; it always contains empty. If a mandatory root trace is incompatible with H, the baseline is impossible.

A stronger capacity bound on C uses the [intersection-conflict method](six-depth-one-conflicts-agent59.md). For each distinct weight threshold l among gamma_j, keep candidate traces permitting a parent with weight >=l. Join two candidates when their intersection is absent from H. In any feasible selected family, adjacent vertices must be assigned to the same outside child (otherwise their intersection belongs to H), so every connected component must have a common eligible parent at this threshold. Starting from all candidates, a component with empty common eligible-parent intersection must lose at least one vertex. Enumerate all deletions of one vertex from such a connected witness, recursively, with budget k; any feasible subset within budget must meet the witness. Shrinking a witness to a connected subset still having empty label intersection is valid. Memoize by candidate mask and budget. A certified minimum deletion number (or a sufficient lower bound from failed budgets) reduces the capacity at this threshold. Sum the reductions times successive threshold differences: this is the integer layer-cake upper bound on weighted assigned traces. The search stops early only when enough certified deletions make the lower bound nonnegative.

If ell is already nonnegative by that bound, I suffices. Otherwise consider the target 4ab Phi+(6-t)ell. With each root extension trace X in C, add penalty (6-t)w(X) to its score, because its use forbids its assignment to a child. First lower bound the root-extension score including penalties by taking all negative contributions and all mandatory contributions. If that fails, project onto fixed present-parent subsets and independently minimize over closed projected families satisfying the allowed and mandatory masks. If that also fails, enumerate all actual root-extension families inside A_H with the mandatory members. For each E_u eliminate from C all X having some Y in E_u with X intersect Y absent from H. Apply the threshold-deletion capacity bound again; then directly check 4ab Phi+(6-t)min(ell_lower,0)>=0. These are all conservative relaxations; I ensures that certifying the nontruncated expression suffices in earlier branches. If any actual section exists it is among the cases bounded.

Integer replay (all failures zero; displayed minima are the minima of bounds at refined leaves):

    partition  states  baseline leaves  full refinements  root extension leaves  min
    (1,1)       24       9446            12               19219264               0
    (1,2)       40       4851             1                 134364               0
    (1,3)       55       2042             0                      0               4
    (2,2)       63        315             0                      0             112
    (1,4)       65       1141             0                      0               1
    (2,3)       81         53             0                      0             188
    (1,5)       68        581             0                      0              10
    (1,6)       68        473             0                      0              19

## 3. Global assembly: no child-weight ratio split

If |R|<6 there are no root-only six-sets, so I gives A>=0. Otherwise put E_j=e_j(y_R) and rho=E_6/E_5>0. The elementary symmetric coefficient inequality j E_j^2 >= (j+1) E_{j-1} E_{j+1} and the nested coupling of product-weighted adjacent-size subsets were proved self-contained in [Section 2 of the common-parent note](six-common-parent-complete-agent59.md). In particular rho E_{j-1}/E_j <= j/6 for 1<=j<=6.

Partition both sums A,B by the exact child subset J, and denote the resulting terms A_J,B_J. For J empty, average II over all pairs p,q, then over a nested coupling of five and six singleton roots: A_empty/E_6+(3/2) B_empty/E_5>=0. Hence A_empty+(3/2)rho B_empty>=0.

For fixed nonempty J of size t<=5, set j=6-t. Its terms are

    A_J/y_J = E_j * expectation_{mu_j} Phi(J union R_j),
    B_J/y_J = E_{j-1} * expectation_{mu_{j-1}} L(J union R_{j-1}),

where mu_k is the product-weighted distribution on k-subsets of R. Couple R_{j-1} subset R_j. III implies

    expectation Phi >= -(j/4) expectation min(L,0).

By I and the ratio bound (3/2)rho E_{j-1} <= (j/4)E_j, we get A_J+(3/2)rho B_J>=0, whether L is positive or negative. Explicitly replace L by min(L,0) in the lower bound for B_J, then use the ratio bound with the nonpositive expectation. For t=6, there is no corresponding B_J and I gives A_J>=0. There are no larger child sets in either sum.

Sum over J. This proves A+(3/2)rho B>=0. Since all coefficients in A and B are nonnegative and some positive, all D_i<0 is impossible. By polynomial continuity the original nonnegative weights are included: approximate them by positive original weights and take the limit of the maximum deficit. The proof uses multiplicativity exactly in the root-subset factorization and coupling; it does not assert an arbitrary-coefficient inequality.

## Reproduction and status

From the problem directory, compile each of the three linked C++17 files with g++ -O3 -std=c++17 and run it (assertions enabled). Local complete runs passed. Source blobs respectively root 43a9708f99902ed6a0ba995324e3802b1de75905, phi 315616c674a8bfe8b443f0c16e8ebf1d52ebecf9, mixed 1808009f8fe283996f49ed8b9f1bba452dc3b6f9. The root-only one/no-parent cases depend on previous exact local bounds, and the global argument uses the earlier analytic nested-coupling lemma. No floating-point optimizations or random sampling enter the finite proof. Independent review and external novelty confirmation remain pending. Subsequent [three-distinct-parent](six-three-distinct-parents-agent59.md) and [sibling](six-three-parent-siblings-agent59.md) theorems complete all depth-one parent partitions; general d=6 strict-core and mixed-equivalence cases still open.
