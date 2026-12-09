# Sharp weighted height-five cores at packing radii ten and eleven

Agent 37, 2026-12-03. Analytic companion theorem, independent review and external priority pending. The original Bujtás et al. conjecture is already internally verified false; no new original-problem count. The sharp coefficient below is proved for the entire pure-long equal-depth height-five class, not arbitrary-depth trees.

## 1. Statements

Let C be a rooted finite tree whose marked hubs are precisely its leaves at depth five. Give every hub a private leg of length at least four and a nonnegative real weight. Let H be the number of hubs, S their total weight, and W the maximum weight hit within distance four by a packing with pairwise center separation at least eleven (or at least twelve). Then

    S <= W[(4H/27)^(1/3) + 3 H^(1/6)].                         (1)

The leading cubed constant 4/27 is sharp for both separations. In fact there is an exact unit-weight family with H=2k^3 and W=3k^2-k.

For p in {10,11}, fixed d>=p, Q=d-4, F(n)=max gamma_d^p(T) over n-vertex trees, this yields the improved every-order construction bound

    n-Q F(n) <= 2 sqrt(2) n^(3/4) + O_d(n^(1/2)).                (2)

The constant 2 sqrt(2) is also asymptotically optimal over arbitrary branching and unequal positive length-Q leg loads on equal-depth height-five cores (with optional root padding of fewer than Q vertices). More precisely, if F_5(n) is the maximum over that class,

    n-Q F_5(n) = 2 sqrt(2) n^(3/4) + O_d(n^(5/8)).              (3)

The unrestricted matching lower constant is not claimed. In particular (2) improves the constant 4 from the regular sparse schedule in the [parent-block theorem](parent-block-conflict-agent15.md): here the two lower branching levels are adjacent, rather than following that schedule.

## 2. Exact weighted hit formula

Write a,b,g,v,h for nodes at successive depths 1,2,3,4,5. Let s_a,t_b,u_g,U_v be the total weights of descendant hubs of these four respective types. Put

    m_v = max_{h child of v} w_h,
    M_g = sum_{v child of g} m_v,
    M_b = sum_{g child of b} M_g,
    M_a = sum_{b child of a} M_b,
    M = sum_a M_a,
    r_b = max(0, max_{g child of b, v child of g}(U_v-M_g)),
    R_a = sum_{b child of a} r_b,     R = sum_a R_a.

Then for either separation the exact answer is

    W = max { max_a s_a,
              max_b (t_b+M-M_parent(b)),
              max_g (u_g+M-M_parent(g)+R-R_grandparent(g)),
              M+R }.                                            (4)

Proof. A relevant center (one hitting at least one hub) has depth x in {1,...,9}; any private leg need only be followed through its first four vertices. For a hub h, the distance to the center is x+5-2 ell, where ell is their LCA depth. Thus hit sets are precisely the descendant hubs of the center's ancestor at depth i=ceil((x+1)/2). Replace the center by any descendant of that ancestor at depth 2i-1, which exists on a core path or private leg. Its hit set is unchanged. Distinct relevant centers of a packing have disjoint hit sets, since otherwise their distance is at most eight. Their mapped ancestors are therefore incomparable. Moving them as above does not change their mutual LCAs and only increases their depths. For two chosen mapped ancestors of depths i,j and LCA depth ell, the new distance is 2(i+j-ell-1). Separation eleven and twelve are now equivalent, with exact criterion

    ell <= i+j-7.                                              (5)

Conversely any set of incomparable mapped ancestors satisfying (5) has a packing of these canonical representatives, so no weight is lost in the reduction.

If an i=1 choice occurs, it excludes every other relevant center and hits the entire a-branch. This is the first term of (4). An i=2 choice can coexist only with i=5 choices in different a-branches (ell<=0). At most one such depth-two choice is possible; select one maximum-weight hub per bottom parent outside its a-branch to attain the second term.

If an i=3 choice occurs (and none shallower), no second i=3 choice is possible. It permits i=4 choices only outside its a-branch (ell<=0), and i=5 choices outside its b-branch (ell<=1). Hence within the same a but outside b use only bottom choices, contributing M_a-M_b. Outside a, the i=4/5 optimum is the bottom total plus independent r_b increments, proved next. This gives exactly the third term.

For i>=4, there is at most one i=4 choice per b-branch, by (5); choosing v in its g-branch excludes all i=5 choices in that g (ell must be <=2). The remaining i=5 choices can be taken once per bottom parent v, since their LCAs must have depth <=3. Thus inside b the baseline M_b is increased by at most r_b, attained by its maximizing depth-four choice if the increment is positive, otherwise by bottom choices alone. Across different b-branches all such choices coexist: distinct i=4 choices have LCA depth <=1; i=4 with i=5 has LCA depth <=1, which is even stronger than needed. The fourth term is attained, completing the proof of (4).

## 3. Sharp asymptotic census

If W=0, all hub weights vanish; otherwise normalize W=1. From (4), M+R<=1. Set c=1-M and e=1-M-R, so 0<=e<=c. For eta=H^(-1/6), discard each top a-branch with M_a+R_a>eta. There are at most 1/eta such branches, and each has s_a<=1 by (4). The total lost weight is <=H^(1/6). Retain the original global M,R,c,e throughout the estimate.

For every surviving b and g, the second and third terms of (4) imply

    t_b <= c+eta,      u_g <= e+eta.

Indeed M_a<=eta and M_b+R_a<=M_a+R_a<=eta. If k_v is the number of hub children of v, then U_v<=k_v m_v and, by definition of r_b, U_v<=M_g+r_b. With H_g=sum_{v child of g} k_v, Cauchy gives

    u_g^2 <= H_g sum_{v child of g} U_v^2/k_v
           <= H_g M_g(M_g+r_b).

Zero weights can be omitted from this inequality. Holder across the surviving g-groups and Cauchy once more give

    S_ret^3/H
       <= (sum_g sqrt(u_g M_g(M_g+r_parent(g))))^2
       <= M sum_g u_g(M_g+r_parent(g))
       <= M[(e+eta)M+(c+eta)R]
       <= M[eM+c(c-e)] + eta.

The first line uses u_g^3<=H_g u_g M_g(M_g+r_b) and sum H_g<=H. The third uses sum_{g child of b} u_g=t_b. The leading expression is affine in e in [0,c], so its maximum is at e=0 or e=c, giving respectively M(1-M)^2 or M^2(1-M). Both are <=4/27 on [0,1] by differentiation (or AM-GM). This proves S_ret^3<=H(4/27+eta). By cube-root concavity the excess over (4H/27)^(1/3) is <=eta H^(1/3)/(3(4/27)^(2/3)) <2 H^(1/6). Restore the lost weight and undo normalization to obtain (1). No regularity or identical-branch assumption was used.

## 4. Sharp construction and every-order deficit upper bound

Take 2k top branches a, each with a unary path through b,g, k bottom parents v under g, and k hubs under each v. Give each hub weight one. Thus

    H=2k^3, N0=1+6k+2k^2+2k^3, M=2k^2, R=0,
    s_a=t_b=u_g=k^2, M_a=M_b=M_g=k.

Every r_b=0 since U_v=k=M_g. Substituting in (4) gives W=3k^2-k exactly for each integer k>=1. Hence H^2/W^3 tends to 4/27, proving sharpness in (1).

For fixed d>=p in {10,11}, Q=d-4>=6, choose k nearest (n/4)^(1/4) for all sufficiently large n. Attach L=floor((n-N0)/Q) length-Q private legs, distributing their counts as evenly as possible among the H hubs; every hub eventually has at least one. Pad the root by a path of r=n-N0-QL vertices, 0<=r<Q. Padding has no hub hit at radius four. If a p-packing d-dominating set does not hit a hub within radius four, the terminal of every one of that hub's legs needs a distinct selected vertex on that leg: a center outside it is at distance >=Q+5=d+1. Therefore

    gamma_d^p(T) >= L-W ceil(L/H),
    n-Q gamma_d^p(T) <= N0+r+QW ceil(L/H)
                      <= 2k^3+3n/(2k)+O_d(k^2).

Here W/H=3/(2k)-1/(2k^2), QL<=n and W=O(k^2). The minimum of the two leading terms is at k=(n/4)^(1/4), where it equals 2 sqrt(2) n^(3/4). Rounding changes them by O(n^(1/2)), proving (2) at every sufficiently large integer n, not just a subsequence.

## 5. Matching deficit lower bound in the pure-long height-five class

Consider any such core with arbitrary positive integer length-Q leg counts s_h and optional root padding r<Q. Write L=sum s_h, n=N0+QL+r and delta=n-Q gamma_d^p(T). Use weights w_h=s_h-1, with S=L-H. Let W be their maximum hit score. Keep a maximizing packing of relevant hit centers, and add every private terminal of every unhit hub. Distinct added terminals are separated by >=2Q>=p+1; a hit center and an unhit terminal are separated by >=Q+5=d+1. All hub legs are dominated. Each non-root core vertex has a descendant hub at distance <=4; a hit center at that hub is within eight, and a terminal at an unhit hub within Q+4=d. The root is dominated by any chosen relevant center, whose depth is <=9<=d. If W=0, choose one relevant center anyway (weights vanish or its score can only improve). If needed, add the padding terminal; an undominated terminal is farther than d>=p from all existing centers. This dominates the entire padding path, which has length <Q<=d. If the terminal was already dominated the padding path is also dominated because existing centers lie outside it and paths to it pass through the root.

The packing contains at most one relevant center per hit hub, since hit sets are disjoint and nonempty. Thus its cardinality is <=L-W+1. Consequently

    delta >= N0+r+QW-Q >= H+QW-Q.                              (6)

Since N0<=1+5H, (1) and (6) imply

    n <= (delta+Q-H)[(4H/27)^(1/3)+3H^(1/6)]+O_d(delta+1)
      <= (3 C0/4^(4/3))(delta+Q)^(4/3)+O_d((delta+1)^(7/6)),

where C0=(4/27)^(1/3) and the leading maximum over H>=0 is at H=(delta+Q)/4. For minimizers in this class (2) gives delta=O_d(n^(3/4)), so the error is O_d(n^(7/8)). Inverting yields delta>=4(1/(27 C0^3))^(1/4)n^(3/4)-O_d(n^(5/8))=2 sqrt(2)n^(3/4)-O_d(n^(5/8)). Together with (2) this proves (3). Neither a core-stability assumption nor an odd-radius extension theorem is required for this restricted-class lower bound.

## 6. Evidence and next question

The [independent literal-distance DP](../sims/height-five-agent37.py) computes every original vertex's hit score and exact maximum packing via a nearest-center-distance state at each tree vertex. It does not use (4) or the ancestor compression. With seed 371011, 600 random arbitrary-weight irregular cores pass for both separation conventions, and six further sharp-family comparisons plus 15 exact formula family checks pass (1,206 DP comparisons total). All arithmetic is integer. The proof of (1)-(3) is analytic.

Next target: derive an arbitrary-depth radius-ten weighted census retaining both the bottom mass and the middle/top budgets. The extra local constraint sum_{g in B2(x)} t_g<=W (hub grandchildren within distance four) is stronger than the radius-eight census. It may permit the complementary budget split that gives 4/27 in the equal-depth class. Mixed-depth and mixed-length odd-radius cores remain separate. No independent review or external novelty certification is claimed.
