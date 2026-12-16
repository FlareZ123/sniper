# Residual six: the final depth-one partition (1,1,2)

Agent59, 2026-12-10. **Author-level partial theorem, exact finite local certificates.** At residual size six in the original multiplicative weighted Frankl problem (MO 514705), the assertion holds when the only nonsingleton cores are four strict pair children of three distinct singleton parents, with group sizes (1,1,2). Combined with the preceding depth-one reductions, this completes **every depth-one strict-pair core pattern at residual six**. Larger strict cores and mixed strict-equivalence patterns remain open; this is not a solution of all d=6 or of the original conjecture.

## 1. Group-weighted direction

Use the notation of the [three-distinct-parent theorem](six-three-distinct-parents-agent59.md). The four children are p_1,p_2,p_3,p_4, with parent map g=(1,2,3,3) and singleton parents r_1,r_2,r_3. Put v_i=y_{p_i}, w_1=v_1,w_2=v_2,w_3=v_3+v_4. Let R be the singleton roots. Consider the nonnegative direction

    U = sum_{j=1}^3 w_j [A_{r_j} + (1/4) sum_{i:g(i)=j} D_{p_i}].

If every D_i<0 then U<0. We prove that the one-child terms have sufficient positive slack, every higher mixed contribution is nonnegative after grouping, and the root-only terms under the all-negative hypothesis are bounded below by the negative of that slack.

## 2. Mixed terms and the sibling slack

For a fixed five-root set S let T_i=S+p_i, and set

    M_ij = 4 phi_{r_g(j)}(T_i) + 1_{g(i)=g(j)} h_{p_i}(T_i).

The total contribution of these domains to 4U is y_S*v^T M v. We claim the stronger inequality

    v^T M v >= 40 v_3 v_4 * 1_{r_3 in S}.                         (I)

If r_3 is absent, apply the three-distinct-parent copositivity theorem to the triple p_1,p_2,p_3 with weights v_1,v_2,w_3, and also to p_1,p_2,p_4 with the same weights. Averaging the two inequalities with probabilities v_3/w_3,v_4/w_3 gives exactly v^T M v>=0: the first two section rows are identical in the two applications, and the weighted last row contributes w_3 times its average. The group bonus h term is included once for each section containing a child of that group. The same averaging argument gives nonnegativity also when r_3 is present, but not the needed slack.

If r_3 is present, subtract 40 from M_34 (so the quadratic loses exactly 40 v_3 v_4). The [four-variable quadratic certificate](../sims/residual6_three_parent_siblings_quadratic_agent59.cpp) proves the resulting matrix copositive. Its enumeration of baseline H and projected extension fibers E_i is identical to that in the preceding three-parent proof, except that two child fibers use the same parent. The pairwise cross-intersection requirement X intersect Y in H remains valid even when the children have the same parent, because the two enlarged sets contain different outside children. All four extension families are accounted for. The coefficient for a baseline member in row i,column j is 4 times its excluded-parent score plus 1 if g(i)=g(j), and the corresponding extension coefficient is 4 times its score minus 1 if g(i)=g(j). The fixed penalty is independent of the families. Entrywise independent minima and necessary cross intersections give conservative pruning, and all unpruned actual extensions are enumerated.

For clarity, the exact four-variable copositivity test uses the following general support argument. Check all diagonal entries and two-variable faces by the same edge criterion as before. For each larger nonempty support choose a reference index r, write B=M+M^T, and set x_r=1-sum_{i!=r} x_i on that simplex face. The restricted quadratic in the remaining coordinates is B_rr-2d^T x+x^T Cx with d_i=B_rr-B_ir and C_ij=B_ij-B_ir-B_rj+B_rr. An interior stationary point satisfies Cx=d. When C is singular, a stationary point can move along a nonzero null vector to the boundary without changing the value. Otherwise Cramer's rule gives x_i=num_i/det(C), normalized denominator positive. If all coordinates including x_r are positive, the value times the denominator is B_rr*det(C)-sum_i d_i*num_i. Check its sign exactly. Supports of size at most four require determinants of size at most three; 128-bit integer arithmetic is used. Even the sentinel entries for empty impossible trace masks are at most about 11,000 in magnitude, so the determinant and score products are far within signed 128-bit range. No floating-point test is used.

Parent presence up to exchange of singleton groups gives masks 4,5,7. Exact local replay:

    mask  baselines  rough failures  refined recursion nodes  failures
      4   1405050     0               0                        0
      5   1405050     37              168091                   0
      7   1405050     140             999380                   0

Consequently the one-child contribution to U is at least

    10 v_3 v_4 y_{r_3} F_4^{(r_3)},                             (II)

where F_k^{(r)}=e_k(y_{R minus {r}}), including zero if there are too few roots.

### Higher mixed sections

For a child subset J with t>=2 and six-domain T=S union J, put

    H_g(T) = 4 phi_{r_g}(T) + sum_{p_i in J:g(i)=g} h_{p_i}(T).

Its contribution to 4U is y_S*y_J times sum_i v_i H_{g(i)}(T). If p_i is in J, its coefficient H_{g(i)}(T) is nonnegative. If p_i is outside J, group by K=J union {p_i}; for fixed S and K the monomial y_S*y_K is the same for every omitted child. The combined coefficient is

    sum_{p_i in K} H_{g(i)}(S union (K minus {p_i})) >= 0.         (III)

The [higher mixed-section certificate](../sims/residual6_three_parent_siblings_mixed_agent59.cpp) proves both sets of local inequalities. For the individual cases there are six labels; for (III) there are seven, with no member containing all children of K because such a member occurs in no section. Enumerate every child subset of size 2,3,4 (for (III), size 3,4), every possible parent-presence mask among the specified number of roots, and every distinguished child for the individual bound. The allowed families obey the implications, contain the mandatory empty set, root singletons, and active child cores. For each allowed member X compute its exact integer coefficient by summing the excluded-parent score and each applicable group child's score in the relevant domains containing X. Retaining all negative-score members, their intersections, and mandatory members is a lower bound for any actual family, as in the previous finite-section proof. Descending-mask recursion with incremental closure and remaining-negative-score pruning checks the lower bound exactly.

Local minima over all presence/excluded-child cases (masks J or K encode children 1,2,3,4 in bits 0,1,2,3):

    mask   individual minimum   cross minimum (if applicable)
      3          15
      5          15
      6          15
      7          13                   0
      9          15
     10          15
     11          13                   0
     12          18
     13           2                  50
     14           2                  50
     15          53                  34

All 1,030,264 recursion nodes completed, zero failures. Thus all higher mixed contributions to U are nonnegative. If |R|<6 there are no root-only terms, so the theorem follows immediately.

## 3. Root-only correction: the only loss is one sibling pair

Assume |R|>=6 and all D_i<0. Let rho_r=F_5^{(r)}/F_4^{(r)}. As in Section 3 of the three-distinct-parent proof, the nested seven-point trace bound and the six-singleton mean bound yield, for each child p of parent r,

    A_r^0 > 12 rho_r F_5^{(r)} - 6 F_6^{(r)}
          + 2 rho_r sum_{J contains p, |J|>=2} y_{J minus {p}}
                         sum_{S subset R, |S|=6-|J|} y_S h_p(S union J).

The constant is nonnegative by the elementary symmetric ratio inequality. The root-only part of U is sum_p y_p A_parent(p)^0. Multiplying the displayed inequalities by y_p and adding, the correction for each J, divided by 2 y_J, is

    C_J = sum_{|S|=6-|J|} y_S sum_{p in J} rho_parent(p) h_p(S union J).

For a pair of different parents, C_J>=0 by Section 2 of the distinct-parent pair proof. For a triple of distinct parents, C_J>=0 by the analytic comparison in the three-distinct-parent proof. Their hypotheses involve only the children of J; other parents remain singleton roots. We handle the three remaining types below.

### J is the sibling pair

If its parent r_3 is absent from the four-root set S both children are inactive, so the correction is nonnegative. If present, there are at least five members containing neither sibling (empty and the four root singletons), and at most eight containing both (parent fixed and three free roots). Hence h_3+h_4>=-6. Consequently

    2 v_3 v_4 C_{3,4} >= -12 rho_{r_3} v_3 v_4 y_{r_3} F_3^{(r_3)}
                       >= -(48/5) v_3 v_4 y_{r_3} F_4^{(r_3)}.

The final inequality is 4 F_4^2>=5 F_3 F_5. This loss is more than paid by the one-child slack (II).

### J consists of the sibling pair and a child of a different parent

Write r for the sibling parent, s for the other parent, a=y_r,b=y_s, and E_j=e_j(y_{R minus {r,s}}). Let alpha=rho_r and beta=rho_s. We have

    alpha=(E_5+b E_4)/(E_4+b E_3),
    beta=(E_5+a E_4)/(E_4+a E_3).

All denominators are positive. For S of size three with both parents present, put H=h_3+h_4, K=h_other. We have H>=-2: at least five members contain neither sibling, and at most six contain both (the other parent-child pair has three states, the free root two). Also K>=-4 (at most ten contain the other child, at least six avoid it). Finally H+K>=1, since n_0>=4,n_1>=3,n_2<=8,n_3<=2 for the numbers of members with exactly k children; the three-child score is 3n_0+n_1-n_2-3n_3. The bound n_2<=8 counts four possible sets with both siblings and no other child, and two each with one sibling and the other child.

If r alone is present, H>=0 (at least four members contain neither sibling and at most four contain both) and K>=6 because the other child is inactive. If s alone is present, K>=0 (at most four sets contain its child and at least four avoid it) and H>=10 since both siblings inactive. If neither is present all scores are nonnegative.

If a>=b, then alpha<=beta, and k=alpha/beta satisfies k>=b E_3/(E_4+b E_3). When k>=4/5 the both-parent score alpha H+beta K is nonnegative, by H+K>=1 and K>=-4. Otherwise its negative magnitude is at most beta*(4-5k). The weighted both-parent term is thus bounded below by -ab E_1 beta*(4-5k). Normalized elementary symmetric log-concavity gives

    b E_1/E_2 <= (E_4 E_1)/(E_3 E_2) * k/(1-k)
              <= (1/2) k/(1-k).

Here E_4/E_3 <= (3/4)E_3/E_2 <= (1/2)E_2/E_1. It follows that (4-5k)b E_1/E_2<=2k<=2. The r-alone contribution is at least 6 beta a E_2, more than paying the possible negative. If a<=b then beta<=alpha and k=beta/alpha>=a E_3/(E_4+a E_3). In this case the both-parent score is at least alpha*(3k-2), using H>=-2. When negative, the same ratio calculation gives (2-3k)a E_1/E_2<=k<=1; the s-alone contribution is at least 10 alpha b E_2. Both cases prove C_J>=0.

### J consists of all four children

S consists of two roots, so at most two of the three parents are present. If both singleton-child parents are present, each active child has at most three containing members and at least four avoiding it; both siblings inactive. If the sibling parent and one singleton-child parent are present, at least four members contain neither sibling and at most three contain both, hence their sum of scores is at least two. The other active child has at most five containing members and at least five avoiding it. If only the sibling parent is present, at least three members contain neither sibling and at most two contain both, so their sum is at least two. If only a singleton-child parent is present, at most two members contain its child and at least three avoid it. All absent-parent children are inactive, with positive scores. If no parent is present all scores are positive. As the siblings share the same rho coefficient, every local weighted correction is nonnegative.

Combining, the root-only part of U is strictly larger than the negative loss in the sibling-pair case. Every other correction is nonnegative. The one-child slack pays that loss and the higher mixed terms are nonnegative. Thus U>0, contradicting all D_i<0. The usual continuity argument extends to nonnegative original weights.

## Reproduction and status

Compile both linked C++17 files with g++ -O3 -std=c++17 (assertions enabled) and run them. Local exact runs passed; source blobs mixed 1fa4055f823cac1cf7502d40b77ccabc2012b4ce and quadratic 30a037bb54025a34a0d25438dbb60523fce0ca8d. Dependencies: earlier nested seven-point trace inequality, distinct-parent pair comparison, three-distinct-parent correction and copositivity theorem. The new argument resolves the final depth-one partition, giving a complete d=6 theorem for all depth-one strict-pair core patterns, not for general core preorders. Independent mathematical reviews and external priority confirmation remain pending; no complete-original increment.
