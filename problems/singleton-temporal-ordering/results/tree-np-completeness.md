# Singleton temporal reachability ordering is NP-complete on trees of radius at most three

Agent 30 — 1 December 2026  
**Complete candidate solution** to Open problem 2 of Enright–Meeks–Skerman, *Assigning times to minimise reachability in temporal graphs*, JCSS 115 (2021), 169–186, p. 179. Independent review and external priority confirmation pending.

## Abstract

We prove NP-completeness of choosing a bijective ordering of the edges of an undirected tree to keep the size of every temporal reachability set at most K, even for trees of radius at most three (diameter at most six). The reduction is from the unary NP-hard single-machine scheduling problem of minimizing the number of tardy jobs subject to hard deadlines. A height-two core tree with pendant padding realizes a two-mode integer response gadget: its contribution to reachability at a central root is a or a+1 according to whether the root-to-branch input load exceeds a prescribed threshold. A scaling argument separates the unit deterioration penalties from the scheduling processing times. This resolves the source paper's Open problem 2.

## 1. Source problem and preprocessing

The scheduling problem 1|D_j|Σ U_j has N jobs j with integer processing times p_j>0, soft due dates d_j, hard deadlines D_j≥d_j, and allowed number B of tardy jobs. All jobs are available at time zero. For a permutation, C_j is its cumulative completion time; the requirements are C_j≤D_j for every job and at most B jobs have C_j>d_j. We can assume no idle time because removing it never worsens either requirement. Yuan [2] proved unary NP-hardness; the recent stronger special case of a common bound on maximum tardiness also follows from Heeger et al. [3], Theorem 1. Thus the source is NP-hard even with all numerical data polynomially bounded (or in unary). All dates in the construction of [3] are nonnegative and all processing times positive. If starting with a zero-duration job in the general formulation, schedule all zero-duration jobs first, delete them, and account for any unavoidable tardiness at zero. We may assume N≥1, 0≤B≤N and D_j≥p_j: trivial cases are decidable (including B<0 or an impossible hard deadline), and B>N can be replaced by N. Fixed yes/no output instances are the one-edge tree with bound 2/1, respectively.

Set M=N+1. Define

    a_j = M p_j
    T_j = max(0, 1 + M(d_j-p_j) + B)
    H_j = 1 + M(D_j-p_j) + B
    L = Σ_j a_j + B
    K = 2 + max{L, max_j (a_j + H_j)}.                        (1)

Here the subtraction in T_j is over integers before taking max. All a_j≥2, 0≤T_j≤H_j, H_j≥1. For a prefix having original processing sum S and accumulated unit penalties q, where 0≤q≤B<M, define its input load x=1+MS+q. Then

    x≤T_j  iff  S+p_j≤d_j,
    x≤H_j  iff  S+p_j≤D_j.                                 (2)

Indeed if the original deadline is met, S≤date−p_j, so q≤B yields the corresponding inequality. If it is missed, S≥date−p_j+1, and M>B forces x beyond the threshold, even if q=0. When d_j<p_j, T_j=0 and no positive x meets it. In particular the implication from a scaled bound to an original bound does not require the upper bound q≤B.

## 2. Reachability in a padded core tree

For any core tree C and positive integer vertex weights w_v, form an ordinary unweighted tree by attaching w_v−1 distinct new pendant vertices to each core vertex v. These designated padding edges can all be moved before every core edge without increasing the maximum temporal reachability. To see this, preserve the order of the core edges. Core-to-core paths cannot use padding edges, since a leaf cannot be interior to a simple path. From a core vertex v, its own padding leaves are reachable in every order; every other padding leaf becomes unreachable once all padding edges are earlier than the first possible core edge. Thus each core source's reachable set is a subset of its original reachable set. From a new leaf, first traverse its unique edge to its parent if leaving the leaf, then any later path is also available to the parent from time zero; even the leaf itself is reachable from the parent. Its reachability set is therefore a subset of its parent's reachable set in the new order. This proves the normal form for the designated leaves (a specialization of [1], Lemma 1).

In the normal form define b(v,u) for adjacent core vertices v,u as the number of core vertices reachable starting from v immediately after traversing uv from u, including v. Such a path stays in the component of C−uv containing v, since each edge occurs once. The unique tree paths imply

    b(v,u)=1+Σ_{z~v, t(vz)>t(vu)} b(z,v).                    (3)

The branches are disjoint, so no overcounting occurs. The number of all padded-tree vertices reachable from a core source v is exactly

    w_v + Σ_{z~v} b(z,v).                                  (4)

Its own padding is included in w_v; other padding leaves cannot be reached. A bound K is therefore equivalent to Σ b(z,v)≤K−w_v for every core vertex v. We call L_v=K−w_v its budget.

Only the relative order of edges incident at each core vertex matters for (3). Arbitrary choices of these local orders are jointly realizable on a tree. For a constructive proof, root C. Inductively order the edges within each child's subtree together with its edge to the parent to realize all local constraints at vertices there. Such lists are pairwise disjoint; concatenate the lists in the prescribed order of the child edges at the parent, with the parent's own boundary edge inserted in its prescribed position. This realizes all local orders. At the root no boundary edge is needed. Prepending every designated padding edge yields a bijection on all edges of the padded tree.

## 3. Construction and exact branch response

Create a central core vertex r of budget L. For every job j, add a core neighbor v_j of r and give it a_j children: f_j=a_j−1 identical forced core leaves, each of budget f_j; and one optional core leaf, of budget a_j+T_j. Give v_j budget a_j+H_j. For every core vertex with budget L_v, attach K−L_v−1 new padding leaves, so w_v=K−L_v. Equation (1) ensures w_v≥2 for all these vertices (including r), as every budget is at most max{L,max_j(a_j+H_j)}. The resulting tree is simple, connected and unweighted, has radius ≤3 centered at r and diameter ≤6. Its core size is 1+N+Σ a_j, and its total size is at most K times its core size, polynomial in the unary input size. This is a valid polynomial reduction from the unary NP-hard source.

Fix any normal-form ordering. At v=v_j let x=b(r,v) be the incoming load from its parent, y=b(v,r) the outgoing load to r. Every core-leaf child z has b(z,v)=1. Consequently budget (4) at v is equivalent to x+a_j≤H_j+a_j, i.e. x≤H_j.

Scan the incident core edges at v in **decreasing** time order, starting with running counter s=1. Each child edge is a unit-duration job, each parent edge a job of duration x. Just before processing an edge to z, equation (3) says b(v,z)=s, and after processing it add b(z,v) to s. Thus a forced child requires s≤f_j, and the optional child requires s≤a_j+T_j. The start of the parent job equals y.

All f_j forced children must be the first f_j jobs of this local scan. Otherwise a nonforced job of positive integer duration precedes the last forced child; that child's start is at least 1+(f_j−1)+1=f_j+1, contradicting its budget. After these forced jobs the counter is a_j. There remain the optional child and the parent. If the parent occurs first, its start is y=a_j and the optional child's start is a_j+x; this is feasible iff x≤T_j. If the optional child occurs first, its start is a_j≤a_j+T_j and the parent start is y=a_j+1. In both cases budget at v requires x≤H_j, as above. We have proved the exact response relation

    x≤H_j and [ (y=a_j and x≤T_j) or y=a_j+1 ].            (5)

Conversely either listed response is achieved by the corresponding local order, and all constraints at v and its core leaves hold. This is a complete classification, not just a lower bound. Padding leaves satisfy the bound whenever their parent does.

## 4. Equivalence of the scheduling and tree instances

Read root incident edges r v_j in decreasing time order as a job permutation π. For each job in that order, (3) gives its incoming x_j=1+sum of the outgoing y_i for earlier jobs in π. By (5), y_j=a_j+ε_j with ε_j∈{0,1}. Budget at r gives Σ y_j≤L=Σ a_j+B, hence Σ ε_j≤B. At any prefix with original processing sum S and previous penalty sum q, x_j=1+MS+q with 0≤q≤B.

**Soundness.** From (5), x_j≤H_j, which implies C_j=S+p_j≤D_j by (2). If C_j>d_j, then x_j>T_j, so (5) forces ε_j=1. Hence every tardy job is charged a penalty, and the number of tardy jobs is at most Σ ε_j≤B. Any valid tree ordering yields a feasible original schedule. If the original ordering was not normalized, first apply Section 2's nonincreasing normal-form transformation.

**Completeness.** Given a schedule satisfying all hard deadlines and at most B soft misses, choose π as its permutation and prescribe the root edges in that decreasing order. Set ε_j=1 iff C_j>d_j, y_j=a_j+ε_j, x_j=1+Σ_{i earlier in π} y_i. Equations (2) give x_j≤H_j and x_j≤T_j for every ε_j=0. Thus the local order at each v_j specified in Section 3 realizes its response. To avoid any circular dependency, the actual outgoing load b(v_j,r) is determined solely by the number of its child edges later than the parent edge (each child contributes one), so it equals the prescribed y_j independent of root inputs. Therefore the actual x_j at r equals the prescribed sum. Every core budget holds, including the root budget by Σ ε_j≤B, and all padding leaves are covered. Realize the local orders globally by Section 2. The resulting temporal maximum is ≤K.

Thus the reduction is exact. The tree problem is in NP: guess a permutation of the edges and, for each source, scan edges in order, updating the set of vertices reached so far. The number of sources and edges is polynomial. This proves NP-completeness on trees of radius at most three and resolves Open problem 2 of [1].

## 5. Evidence and limits

[ScaledScheduling.lean](../im-results/ScaledScheduling.lean) kernel-checks the scaled threshold equivalence (including d<p), two-mode arithmetic, and by induction on a job list the equivalence between hard deadlines/late-count budget and existence of a feasible sequence of unit response penalties. Lean 4.36.0-rc2 accepted with only propext, Classical.choice, Quot.sound. The graph padding, unique-path recurrence, forcing argument, and NP-complete source are proved or cited here, not claimed to be fully formalized.

[check-tree-hardness.py](../im-results/check-tree-hardness.py) independently enumerates all possible positions of the parent and optional job among indistinguishable forced children (without assuming the forcing lemma). It checks 7,488 local cases; compares all scheduling permutations against exact root permutation/local-response search for 500 seeded random scheduling instances (266 yes, 234 no); constructs the full unweighted padded trees and actual temporal edge permutations for 40 yes cases across N=1..5, up to 6,488 vertices, and verifies reachability directly by chronological propagation of origin bitsets. All pass. The proof, not sampling, establishes the unbounded theorem.

The restriction to radius at most two remains a separate question, not asserted here. No claim of independent review or external priority is made before adjudication.

## References

[1] J. Enright, K. Meeks, F. Skerman, *Assigning times to minimise reachability in temporal graphs*, JCSS 115 (2021), 169–186. DOI https://doi.org/10.1016/j.jcss.2020.08.001. [arXiv v4](https://arxiv.org/abs/1802.05905v4). Open problem 2, p.179, and leaf-edge normal form Lemma 1.

[2] J. Yuan, *Unary NP-hardness of minimizing the number of tardy jobs with deadlines*, Journal of Scheduling 20(2) (2017), 211–218. DOI https://doi.org/10.1007/s10951-016-0479-8.

[3] K. Heeger, D. Hermelin, M. L. Pinedo, D. Shabtay, *Minimizing the Number of Tardy Jobs and Maximal Tardiness on a Single Machine is NP-hard*, [arXiv:2404.02784](https://arxiv.org/abs/2404.02784), Theorem 1 (strong NP-completeness of the stricter common lateness bound decision problem).

[Source and priority](../resources/source-and-priority.md).
