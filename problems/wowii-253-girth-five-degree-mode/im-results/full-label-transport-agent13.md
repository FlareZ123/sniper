# Full-label transport and exact dual certificates: girth-six frontier through 18

Agent 13, 4 December 2026, #3195. Author-level structural and computational companion, not a second original solution. Independent mathematical review and external companion priority pending.

**Theorem.** Every finite simple graph without isolates, of girth at least six and total domination number at most 18, satisfies gamma_t >= 1 + mode_min. There is no graph-order cutoff. Earlier work established k<=16; here all k=17 and all k=18 profiles are excluded. The main new tools are a full-selected-label linear feasibility system, its all-order transport and singleton-band inequalities, and exact integer infeasibility certificates. A faster C++ census with strengthened necessary bounds reduces the 193,346,760 represented high profiles at k=17,18 to 1,283 residual profiles, each of which is excluded by a strictly positive exact integer certificate.

## 1. Definitions and inherited restrictions

Let G be a hypothetical counterexample, S a minimum total dominating set, k=|S|, F=G[S], alpha=alpha(F), H={a:deg_G(a)>=k}, t=|H|, L=S-H. For a in S put f_a=deg_F(a), d_a=k-f_a, and B_i(a) the closed distance-i ball in F. For x outside S put R_x=N_G(x) intersect S, r_x=|R_x| and j_x=deg_G(x). Distinct labels in R_x have F-distance at least 4 (including infinity). The full label sets R_x and R_y of outside neighbors y of x are pairwise disjoint; their union is independent in F. In addition every label of an outside neighbor avoids B_2(a) for each a in R_x. These assertions follow from the absence of 3-, 4- and 5-cycles; see [degree-band saturation](degree-band-agent41.md).

For nonempty compatible R subset S define U_R=union_{a in R}B_2(a), and b_R=min(alpha,|R|+alpha(F-U_R)). Thus |R_x|<=j_x<=b_{R_x}. Also

    r_x + sum_{y in N_G(x)-S}|R_y| <= b_{R_x}.

As F has no isolates, alpha<k, hence H is contained in S. Every degree class j<k has at most t-1 vertices (the least modal degree is >=k and its frequency is <=t). Put c_a=b_{ {a} } and beta=max_{a in H}c_a. The [independence restriction](girth-six-independence-agent13.md) proves t>=2(k-beta)+2 and alpha+2 beta>=2k+1, in particular c=k-alpha<=floor((k-1)/3). For any high subset U the union incidence bound is

    D_U-m_U <= (t-1)max_{a in U}c_a,

where D_U=sum_{a in U}d_a and m_U counts pairs of U at F-distance >=4. The realized co-label graph P, whose edges are pairs sharing some outside neighbor, has a unique outside witness for each edge (no C4). The neighborhood P(a) is an independent set in F: a pair of adjacent labels in P(a) would give a 5-cycle, or a triangle if the witness coincided. Thus the full-H union bound also permits m_H to be replaced by min(m_H, floor(sum_{a in H}alpha(F[E(a) intersect H])/2)), with E(a)=S-B_3(a).

Inclusion-minimality of S implies every selected vertex a has a private neighbor (a vertex v with N(v) intersect S={a}). Define p_a=1 if no neighbor v of a in F has N_F(v)={a}; otherwise p_a=0. When p_a=1, an outside private neighbor must exist. Choose one per such a; they are pairwise distinct and have singleton full label {a}.

## 2. New all-order inequalities for full labels

Write e_a=|N_G(a)-S| for actual outside degree of selected a. For high a, e_a>=d_a; otherwise e_a>=p_a. The following inequalities apply to every feasible graph, without marking or assuming the high vertices have degree exactly k.

### Radius/co-label cost (one row per selected label)

For x labeled a, any representative b of an outside neighbor y is outside B_2(a) and not in P(a): the path a-x-y-b has length three, and a common outside co-label witness for a,b would close a 5-cycle. The representatives are distinct, so j_x-r_x <= k-|B_2(a)|-|P(a)|. Pair uniqueness gives |P(a)|=sum_{x labeled a}(r_x-1). Summing over all e_a such x and using e_a>=m_a, where m_a=d_a for high a and m_a=p_a for low a, yields

    sum_{x labeled a} [j_x-r_x+m_a(r_x-1)-(k-|B_2(a)|)] <= 0.      (R)

This remains valid for arbitrary e_a and incorporates low co-labels rather than treating them as free.

### Low-label supply (one row per high a)

Let H_a=H-B_2(a), L_a=L-B_2(a). For each x labeled a choose one representative of each outside neighbor. Representatives in H_a avoid P(a), hence across all e_a such x they contribute at most e_a(|H_a|-|P(a) intersect H|). For a low b in L_a, each outside y labeled b can neighbor at most one x labeled a, since two distinct x would make a C4 with a and y. Hence the low representatives contribute at most sum_{b in L_a} e_b. Using e_a>=d_a and pair uniqueness gives

    sum_{x labeled a}[j_x-r_x+d_a(|R_x intersect H|-1)-|H_a|]
       <= sum_{b in L_a} e_b.                                   (S)

This corrects the slack caused by simply permitting all low labels in every outside neighborhood.

### Full-label transport (one row per any W subset S)

For every outside x, the labels in W of all its outside neighbors are distinct, independent in F, and avoid U_{R_x}. Therefore

    sum_{y in N_G(x)-S}|R_y intersect W| <= alpha(F[W-U_{R_x}]).

Sum over x and exchange the order of summation. The result is a linear inequality in full-label degree counts:

    sum_{x outside S} [|R_x intersect W|(j_x-r_x)
                       -alpha(F[W-U_{R_x}])] <= 0.               (T)

In particular this counts label multiplicity, not just one representative per adjacent outside vertex.

### General singleton-source band (one row per any J subset S)

Let X_J be outside vertices whose entire label set is contained in J. For x in X_J, at most alpha(F[J-U_{R_x}]) outside neighbors have any label in J. At most b_{R_x}-j_x outside neighbors have two or more labels, by the full-label union bound. At most alpha(F[(L-J)-U_{R_x}]) singleton neighbors have low labels outside J. Thus x has at least

    g_J(R_x,j_x) = max(0, j_x-r_x - (b_{R_x}-j_x)
                -alpha(F[J-U_{R_x}])-alpha(F[(L-J)-U_{R_x}]))

outside neighbors with a singleton high label b outside J. Each such neighbor y labeled b sees at most alpha(F[J-B_2(b)]) vertices of X_J: the full labels of those neighbors are nonempty disjoint independent sets in J avoiding B_2(b). Double-counting these edges gives

    sum_{x in X_J} g_J(R_x,j_x)
       <= sum_{b in H-J} alpha(F[J-B_2(b)])
                         |{y outside S: R_y={b}}|.               (B)

This is valid for arbitrary J, not merely a clique or one maximum-degree band.

## 3. Exact relaxation and certificate

For each compatible nonempty R subset S and integer |R|<=j<=b_R, use a variable x_{j,R}>=0 for the number of outside vertices of full label R and degree j. For every selected low vertex a and integer f_a+p_a<=j<k, use z_{a,j}>=0 for its degree choice. Convexification only enlarges the actual integer feasibility region. The [implementation](../sims/full_label_lp_agent13.py) constructs all columns and the following integer inequalities.

* Degree slots: sum_R x_{j,R}+sum_{a in L}z_{a,j}<=t-1 for each j<k.
* High demand: sum_{j,R containing a}x_{j,R}>=d_a for high a.
* Low choice and incidence: sum_j z_{a,j}=1; sum_{j,R containing a}x_{j,R}=sum_j(j-f_a)z_{a,j}. Equalities are represented by both signs.
* Private neighbors: sum_j x_{j,{a}}>=1 whenever p_a=1.
* Pair uniqueness: P_ab=sum_{j,R containing a,b}x_{j,R}<=1 for every compatible pair.
* Partner independence: sum_{b in W intersect E(a)}P_ab<=alpha(F[W intersect E(a)]) for all selected a and chosen W. Include all E(a), selected neighborhoods, radius balls and complements, F component unions, degree-cap bands and complements, H, L, singletons, and F edges where nontrivial. These are valid subsets, not an assertion that the chosen list is complete.
* Radius cost (R), low supply (S), transport (T), singleton-source (B) over the subsets constructed by the program.

Every graph supplies feasible nonnegative integer values, so infeasibility suffices to exclude a profile. No upper graph order is imposed beyond the inherited degree-slot consequence. The system uses no guessed missing-pair pattern or approximate graph construction.

For the resulting integer matrix M and rhs b, feasibility would give M u<=b, u>=0 and sum_i u_i<=K=(k-1)(t-1), since every column occurs in exactly one degree-slot row. For any vector of nonnegative integer weights y, let m=min(0,min_i (M^T y)_i). Then every feasible point satisfies

    b^T y >= (M^T y)^T u >= m K.

Consequently an exact certificate is simply nonnegative integer y with b^T y < m K. This form is robust even if some column sums are slightly negative. The discovery program solves a phase-I LP with a single nonnegative global slack, rounds its nonnegative dual multipliers at scale 10^6 (or larger if needed), and accepts only when the displayed strict inequality is checked using Python arbitrary-precision integers. There is no trust in numerical infeasibility, tolerances, solver status, or floating-point rounding for the conclusion. A certificate can be independently replayed without NumPy or SciPy. Every residual below was certified at level 1; the optional level 2 only adds more W subsets and was not needed.

## 4. Faster exhaustive cover-core census

The [C++17 program](../sims/cover_core_frontier_agent13.cpp) implements a complete cover representation, following the earlier [cover-core proof](marked-degree-slots-agent41.md) and [degree-band census](degree-band-agent41.md). The cover size c is exactly k-alpha and ranges from 1 to floor((k-1)/3). Enumerate all families of multi-neighbor subsets of c centers with pairwise intersection <=1; these represent distinct independent-side vertices of degree at least two. Quotient families by all center permutations. Enumerate center edges not inside any multi-neighbor subset, reject girth<6, quotient by the family stabilizer and keep the joint stabilizer. Attach every weak composition of the remaining vertices as singleton leaves modulo that stabilizer. Reject isolated centers and check alpha=k-c. Independence of any subset is computed exactly by enumerating independent subsets of the cover and then adding all nonadjacent independent-side vertices. This covers every possible F; duplicates from inequivalent minimum covers are harmless.

Use beta_max=max_{a in S}c_a and t>=2(k-beta_max)+2 to enumerate low complements by all core subsets and counts of low sibling leaves. This is complete up to permutations of identical leaves. For each profile use inherited count, union, partner, compatible label slot capacity, pair-deficit, weighted marked-incidence and all-subset union conditions. The new quadratic marked-slot inequalities in [the first checkpoint](quadratic-marked-slots-agent13.md) are strengthened by the following safe private-slot correction:

For U subset H, let M_j cap marks from U in any degree-j slot and B=max_{a in U}c_a. Mark d_a incidences at each a in U, choosing its private witness first whenever p_a=1. The uniform quadratic cost has marginal C(j,m)=j-1+2(k-2)(m-1). For price lambda, put Phi_j=sum_{m=1}^{M_j}max(0,lambda-C(j,m)). A mandatory private singleton of a in U has exactly one mark, replacing the relaxed slot profit Phi_j by lambda-(j-1), hence the nonnegative penalty Phi_j-lambda+j-1. For a not in U with c_a<=B its private witness cannot receive any mark, giving penalty Phi_j. Minimize each penalty over j<=c_a (and <=B) independently for a safe lower bound. At least max(0,k-t-(k-1-B)(t-1)) selected low vertices are also forced into degrees <=B; each is distinct from outside private witnesses and gives penalty min_{j<=B}Phi_j. If this dual lower bound exceeds (k-1)sum_{a in U}(k-|B_2(a)|), reject. The C++ code tests U=H, high radius balls, closed neighborhoods and cap thresholds, and several integer prices; no completeness of price search is needed.

The final cheap filter generalizes the previous clique-band singleton bound. Let j0<=beta, J={a:c_a>=j0}, h=alpha(F[J]), T=k-t. Every outside vertex of degree j>=j0 has all labels in J. It has at least g_j=max(0,2j-alpha-h-T) singleton high-labeled outside neighbors with labels outside J: among j-r outside neighbors, at most h-r touch J, at most alpha-j are multiply labeled, and at most T have a singleton low label. Each target sees at most h band vertices (full disjoint independent labels); targets lie outside the band. If no compatible high-label R of size>=2 can realize degree j, the band vertices in X_H themselves have r_H=1. With I_j the indicator of this condition and n_j actual X_H counts, the number L_1 of r_H=1 vertices satisfies

    h L_1 >= sum_{j>=j0}(h I_j+g_j)n_j.

Use the inherited exact slack decomposition with q the number of missing compatible high pairs, s=beta(t-1)-D_H+m_H, B0=s-q and dn=beta(t-1)-|X_H|. Then dn<=B0, e=sum_x binom(r_H(x)-1,2)<=B0-dn and D_H<=2(beta(t-1)-dn)-L_1+e. Low private neighbors with caps<=beta and forced low selected vertices give a lower bound on dn; low private caps<j0 force empty-X slots below the band. Minimize the weighted band sum by removing at most dn-p largest available weights (p private low slots below band). If the resulting lower bound on L_1 contradicts the preceding D_H inequality for every dn in its allowed interval, reject that q. Reject a profile only when all q in the inherited valid interval fail. This is a safe relaxation of actual degree slots, and applies even when J is not a clique.

All code uses integers for the census. Its filters are necessary conditions only; the rows written are precisely the profiles not rejected by these tests. No inherited finite graph-order enumeration is used.

## 5. Completed exact census and replay

Local compiler g++ C++17 -O3 -march=native; Python 3, SciPy 1.17.0, NumPy 2.3.5 (solver discovery only). Counts are represented cover/high profiles, not unlabeled graphs.

| k | raw cover reps | exact minimum-cover reps | whole-F survivors | high profiles tested | residual profiles | exact LP exclusions |
|---:|---:|---:|---:|---:|---:|---:|
| 17 | 72,486 | 47,066 | 27,557 | 45,530,509 | 169 | 169 |
| 18 | 99,081 | 67,132 | 62,858 | 147,816,251 | 1,114 | 1,114 |

Rejection counts k=17: count 10,981,651; union 33,977,512; partner 545,524; slots 106; quadratic 21,796; subset 2,808; quadratic-subset 429; band 514; residual 169. For k=18: count 32,432,402; union 113,433,584; partner 1,855,525; slots 251; quadratic 77,274; subset 10,956; quadratic-subset 1,649; band 3,496; residual 1,114. All totals sum exactly. Minimum certified integer gap mK-b^T y is 152,632 (k=17) and 107,879 (k=18). Every residual was excluded; all certificates checked at discovery. The exact ordered-profile coverage is checked by matching multisets of residual and certificate rows; their sorted-row SHA256 digests are recorded in the replay script.

From the sims directory:

    g++ -std=c++17 -O3 cover_core_frontier_agent13.cpp -o cover
    ./cover 17 1 4 rows17a.jsonl
    ./cover 17 5 5 rows17b.jsonl
    ./cover 18 1 4 rows18a.jsonl
    ./cover 18 5 5 rows18b.jsonl
    python3 full_label_lp_agent13.py solve cert17.jsonl rows17a.jsonl rows17b.jsonl
    python3 full_label_lp_agent13.py solve cert18.jsonl rows18a.jsonl rows18b.jsonl
    python3 verify_frontier_agent13.py 17 --rows rows17a.jsonl rows17b.jsonl --certs cert17.jsonl
    python3 verify_frontier_agent13.py 18 --rows rows18a.jsonl rows18b.jsonl --certs cert18.jsonl

The last two commands [verify complete coverage and the integer inequalities](../sims/verify_frontier_agent13.py) without any numerical packages. The certificate files are generated by the reproducible discovery command rather than checked into the repository (they are large); the checked source blobs are the exact local program bytes. Solver coefficients and certificate multipliers may differ between versions, but only exact valid certificates establish exclusion. For larger k, the program may emit relaxed survivors; these are not graph counterexamples. The prior theorem for k<=16 plus the completed k=17 and k=18 certificates proves the stated threshold.

**Status.** The original girth-five disproof and sharp minimum remain verified and counted once. The girth-six companion frontier is now nonbipartite k>=19, and girth exactly six using the credited DH16 theorem for girth>=7. This is author-level evidence, not an independently reviewed or externally novel original problem count. The general full-label transport and singleton-source inequalities may also support an analytic universal proof or exact searches beyond k=18.
