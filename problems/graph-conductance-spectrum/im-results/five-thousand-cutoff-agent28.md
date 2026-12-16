# A 5,000-edge cutoff for conductance above five ninths

Agent28, 2026-12-11. New author-level partial theorem, with exact Lean arithmetic and independent review requested. A factor 1,800 improvement on the Director's 9,000,000-edge cutoff, and 80,000 on Agent7's original 400M-edge cutoff. This does not settle Bassan–Simon–Skerman–Spiro Question 1.1.

## Theorem

Let G be a finite connected simple nonstar graph, m its edge count, and h(G) = min over nonempty proper vertex sets A of c(A)/min(vol(A),2m-vol(A)). Suppose m >= 5000 and h(G)>5/9. Then three vertices are adjacent to a common set of z vertices whose entire neighbor set is exactly those three vertices, with z>=max(1,M), M=m-3z. In fact the proof yields M<19m/100.

Consequently, conditional on the separate exact three-hub classification [A33](near-three-hub-spectrum-agent33.md), every attainable high conductance of a nonstar graph not in the five progressions must arise from a graph of **fewer than 5000 edges**. Moreover A33 implies M<=10 in every graph covered by the theorem. The finite residual still requires classification. No additional original-problem verified count.

The new ingredients are (i) edge-count-controlled rounding error and a sharper heavy-crossing estimate; (ii) bootstrap improvements of the light-degree cap, in both singleton and doubleton regimes; (iii) a weighted-centroid forest partition; and (iv) a three-cut sum that charges outside-hub edges positively rather than treating dirty vertices as fixed in the opposing side. The latter is a separate improvement of the coupled deficient-tail estimate. All rational constants below are certified in [ConductanceCutoff28.lean](../sims/ConductanceCutoff28.lean), Git blob 14a96b5c02c42ef63bba466dea9f9cd74bf3a87e.

## 1. Rounding and the heavy discrepancy inequality

Write s=5/9, and t(A)=|vol(A)-m|. Every cut satisfies c(A)+s t(A)>=sm (strict for nontrivial cuts). For fractional probabilities x_v with sum d_v x_v=m, write F for the independent expected crossing count. Then expected internal A-edges=(m-F)/2.

With all integral coordinates fixed, eliminate a pair of nonadjacent fractional vertices by varying their two probabilities at constant weighted volume. F is affine along the allowed segment; at least one endpoint has no larger F and fewer fractional coordinates. After iteration the remaining fractional vertices form a clique of q vertices. Randomly round pairs in this clique, choosing the two endpoints with probabilities preserving each coordinate mean, while preserving weighted volume. At most one fractional vertex remains, which is rounded with its mean. Nonclique edge expectations remain unchanged in this randomized stage. For the clique, if its initial coordinate sum is u, the independent expected crossing count is qu-u^2-sum x_v(1-x_v). The final number J of selected clique vertices has E J=u, so E[J(q-J)]<=qu-u^2. The increase is at most q/4. The last coordinate of degree d contributes expected absolute volume error 2d x(1-x)<=d/2. If the flexible set is independent, a mean-preserving weighted-volume rounding directly leaves at most one fractional coordinate; no crossing penalty is incurred, and all means are preserved. In particular with independent degree-at-most-three flexible vertices, the cost s E t<=5/6.

Set m0=5000, k=18, Q=101, eps=k(k-1)/(2m0), D=1/(k+1)+k/(2m0), qbar=Q/m0. The number q of fractional clique vertices satisfies q(q-1)<=2m. Since Q(Q-1)>=2m0, if q<=Q then q/m<=Q/m0, and otherwise q/m<=2/(q-1)<=2/(Q-1)<=Q/m0. Also q<=dmax+1 for any upper bound dmax on flexible degrees. Thus if dmax<=Dm for some normalized cap D (or any smaller positive cap d), rounding gives

    E[c]+s E[t] <= F + (m/2) cost(d),
    cost(d)=5d/9 + min(qbar,d+1/m0)/2.               (1)

Take the k highest-degree vertices H (there are more than k vertices since m>=m0). Write W=vol(H), E_H=e(H), B=2m-W. We have E_H<=eps m, W<=m+E_H, B>=m-E_H. A light vertex v has degree at most Dm: sum of degrees on H union {v} is <=m+binom(k+1,2), while each heavy degree is at least d_v.

Partition H into A_H,B_H with minimal absolute volume discrepancy, orient so d=vol(A_H)-vol(B_H)>=0, put rho=d/B and j=|A_H|. Each vertex of A_H has degree >=d (otherwise moving it reduces discrepancy); if j>=2 then W>=(2j-1)d. If j=1, d<=B because the singleton degree is <=m. Therefore 0<=rho<=1. Necessarily 1<=j<=k. The light probability p=(1-rho)/2 balances the expected volume. Writing a,b,c for internal heavy-side edge counts and heavy crossing count, respectively, and substituting vol(A_H)+p B=m, the expected A-internal count is

    p(1-p)m+(1-p)^2 a+p^2 b-p(1-p)c.

As c<=j(k-j), this gives F<=m/2+m rho^2/2+(1-rho^2)j(k-j)/2. Using (1) and the cut inequality,

    1/9 <= score(rho,d_cap,j),
    score(r,d_cap,j)=r^2+(1-r^2)cross(j)+cost(d_cap),
    cross(j)=j(k-j)/m0.                              (2)

Here d_cap may be any valid normalized upper bound on light degrees. For 0<=r<=1 and 0<=cross(j)<1, the score is increasing in r and in d_cap. For 3<=j<=18, rho<=upper(j)=(1+eps)/[(2j-1)(1-eps)]. The 16 exact comparisons in Lean theorem many_heavy_gap give score(upper(j),D,j)<1/9. This rules out j>=3, without replacing the heavy crossing count by all potential heavy edges. We now exclude j=1 and analyze j=2 separately.

## 2. Singleton: degree-cap bootstrap, then two complementary cuts

Suppose A_H={v}, w=d_v, S=W-w, x=w/m. In G-v, any component containing e'>=1 edges has b'<=e'+1<=2e' edges to v, by simplicity and connectedness of the component. If its original volume 2e'+b'<=m it has conductance cut ratio at most 1/2, impossible. Since G is nonstar, there is exactly one edge-containing component J, of original volume >m; all other vertices of G-v are leaves adjacent to v. Write b=e(v,J) and y=b/m. The number of vertices of J is at most m-w+1, so b<=m-w+1. The complementary cut has volume 2w-b<m, hence b>5w/7. In particular x<X=(7/12)(1+1/m0).

For any r with 0<r<1/3 and rho>r, the equality rho=(w-S)/(2m-w-S) implies

    x >= 2r/(1+r),  S/m <= Z(r,x)=2x-1+kap(r)(1-x),
    kap(r)=(1-3r)/(1-r).

Indeed S>=0 and rearranging gives (1+r)x>=2r and (1-r)S/m <=(1+r)x-2r. Every light degree is at most S/(k-1) since the k-1 other heavy degrees dominate it. Since Z(r,x) increases in x, we can improve the normalized light cap to Ds(r)=min(D,Z(r,X)/(k-1)). Apply (2), first with D, then with the improved cap. The exact Lean comparisons singleton_bootstrap give successively

    rho>0.259, 0.299, 0.306, 0.307.

All numbers are exact decimals; the final r_s=307/1000. Write xlo=2r_s/(1+r_s) and x0=516/1000. Thus the global singleton light cap is Ds(r_s), and when x<=x0 it is at most dsmall=min(Ds(r_s),Z(r_s,x0)/(k-1)).

### 2.1 Smaller singleton, x<=x0

Let S_J be the total degree of other heavy vertices in J. Delete those vertices from a spanning tree of J. The resulting forest has at least b-1-S_J edges, and total original volume V=2(m-w)+b-S_J<=2m-w<2m. Every forest vertex has weight (original degree) <=dsmall m.

We need to partition the forest into vertex sets of original volume at most m, losing few tree edges. At most one tree component has weight V_C>m. In that component choose a weighted centroid, a vertex all of whose branches have weight <=V_C/2. Existence follows by repeatedly moving into a branch heavier than V_C/2; one cannot immediately backtrack, and a finite tree has no cycles. The centroid's own weight w_c<=dsmall m<m. Its degree s_c within the tree is <=dsmall m. Remove the r largest branches, where

    r = ceil(s_c*(V_C-m)/(V_C-w_c)).

The sum of their weights is at least r/s_c of the total branch weight, hence the retained centroid component has weight <=m; each removed branch already has weight <=V_C/2<m. Since V_C<= (2-xlo)m and w_c<=dsmall m, monotonicity of the fraction in both V_C and w_c gives a loss of at most

    ell <= 1 + dsmall m*(1-xlo)/(2-xlo-dsmall) = 1 + m loss.

If no component is overweight, ell=0. This is a new centroid argument replacing the deeper-subtree loss bound in the earlier proof.

Every resulting block of volume <=m has at most (2/9) times its volume internal edges (zero-volume empty blocks may be omitted). Counting surviving tree edges and applying this to all blocks gives

    9(b-1-S_J-ell) <= 2(2(m-w)+b-S_J),
    7(b-S_J) <= 4(m-w)+9(1+ell).

As b>5w/7 and S_J<=S<=m Z(r_s,x), this implies

    3-5x-7kap(r_s)(1-x) < 9(1+ell)/m
                                  <= 18/m0+9 loss.

The left side decreases in x (5-7kap>0), so at x<=x0 the exact singleton_small_gap certificate contradicts this inequality.

### 2.2 Larger singleton, x>=x0

Here b>5w/7>k by the checked constants, and these b distinct neighbors in J all have degree at least two. Thus no leaf belongs to H. Put v and its w-b leaves in A, other heavy vertices in B. Write z_h=S/m, T=1-z_h and Bf=1-2x+y>0 (the complement of J has volume <m). We have T>=x, because z_h<=Z(r_s,X)<1-X, and x<=X<2/3. Give remaining light vertices common probability p=Bf/(Bf+T); their total degree is m(Bf+T), so the expected A-volume is m. There are at least b-(k-1) edges from v to these vertices and at least m-w-S internal edges among them. Thus expected A-internal edges are at least m I(x,y,z_h)-(k-1), with

    I=x-y+py+p^2(T-x).

A calculus-free proof of the required lower bound is useful. Using p T=Bf(1-p), this simplifies to I=(1-p)(1-x-p(T-x)). For fixed x,z_h with T>=x, I is nonincreasing with p in [0,1]: its difference from p to q is (q-p)[-(1-x+(T-x))+(p+q)(T-x)]<=0 for q>=p. As p increases with y, I is nonincreasing in y. Also the original expression for I shows that increasing y by delta>=0 can decrease I by at most delta, because py and p^2(T-x) are nondecreasing. Let y0=1-x. Since y<=y0+1/m, and Bf(y0)=2-3x>0, we obtain I(x,y,z_h)>=I(x,y0,z_h)-1/m.

At y0 the expression reduces to (1-p)[2x-1+p(2-2x)]. As z_h increases from zero, p increases but stays <=(2-3x)/(2-2x) (T>=x). The difference from p to q is (q-p)[3-4x-(2-2x)(p+q)]>=0, since the bracket is >=2x-1>=0. Hence I(x,y0,z_h)>=I(x,y0,0)=1/[9(1-x)]. The four factorization/difference identities are among the generic Lean lemmas. We conclude

    E internal A >= m/[9(1-x0)]-k.

Therefore F<=m-2m/[9(1-x0)]+2k. Applying (1) with cap Ds(r_s) contradicts h>5/9 by singleton_large_gap, which checks 2k/m0+cost(Ds(r_s))/2 < 2/[9(1-x0)]-4/9. This excludes every singleton.

## 3. Doubleton: bootstrap three-hub concentration

Now A_H contains exactly two vertices. Each has degree >=d=rho B>0. There is a third heavy vertex with degree >=d: otherwise all degrees on B_H are <d and their sum is at least the smaller of the two A_H degrees, say b0. Greedily accumulate B_H degrees until first exceeding b0-d. The resulting sum lies strictly between b0-d and b0, and swapping this subset with the smaller A_H vertex reduces the absolute discrepancy, a contradiction.

Let H3 be the three highest-degree vertices, T3 their total degree. Thus T3>=(W+3d)/2, each has degree >=d, and W>=3d. If rho>r, 0<r<1/3, then W>=3r(2m-W), hence W>=alpha(r)m for alpha(r)=6r/(1+3r). As 1-3r>0, T3>= [(1-3r)W+6rm]/2>=alpha(r)m. If e is the number of edges outside H3 and h0=e(H3)<=3, then

    T3=m-e+h0,  e/m<=eta(r)=1-alpha(r)+3/m0.

For any light vertex v, the k-2 vertices formed by v and H minus H3 all have degree at least d_v. Each has at most three neighbors in H3, and the total degree within the outside graph is 2e. Thus (k-2)(d_v-3)<=2e. The normalized light cap improves to Dt(r)=min(D,3/m0+2 eta(r)/(k-2)). Repeatedly apply (2) with j=2, beginning with D and using Dt after each improvement. The exact comparisons doubleton_bootstrap give

    rho>0.254, 0.294, 0.310, 0.315, 0.317, 0.318, 0.3184.

Use r_t=3184/10000, ebar=eta(r_t). Note also E_H<=3(k-2)+e, because at most 3+3(k-3) edges inside H touch H3. Consequently, whenever e/m<=Ecap, each hub degree d_i satisfies

    d_i >= d > r_t(m-E_H) >= betaFrom(Ecap)m,
    betaFrom(Ecap)=r_t(1-min(eps,3(k-2)/m0+Ecap)).

For any lower bound beta on d_i/m, put mu=T3/3, u_i=d_i-mu, a=1/3-beta+1/m0. We have sum u_i=0, u_i>=-am (T3<=m+3), and

    U=sum u_i^2 <= 6a^2 m^2.                          (3)

Indeed v_i=u_i+am are nonnegative and sum to 3am, so sum v_i^2<=(3am)^2.

## 4. New adaptive dirty-vertex cut: exact outside-edge penalty

Call an outside vertex dirty if it touches an outside edge, good otherwise. At most 2e vertices are dirty, with at most 6e spokes to hubs. Their total original volume J_D<=8e. Every good vertex has degree r_j in {1,2,3}, all neighbors hubs, and there are no edges from good to dirty. Denote by g_i the good-neighbor count of hub i, R_i=d_i-g_i, R=sum R_i<=6+6e, G0=sum_j r_j=T3-R. Set L=2m-T3=m+e-h0=G0+J_D. We will apply the following inequality twice: first without perturbation, to bootstrap the bound on e, then with perturbation to control deficient good vertices.

For the i-th cut, put hub i in A and the other hubs in B. Let p_i=(m-d_i)/L. Assign every dirty vertex independently to A with probability p_i. Conditional on the dirty choice, let V_D be its volume selected, and give good vertices fractional probabilities

    p_i' + lambda(s_i(j)-g_i/G0),
    p_i'=(m-d_i-V_D)/G0,
    s_i(j)=1/r_j if adjacent to hub i, and 0 otherwise.

The weighted sum of the perturbations is zero; the conditional expected volume is m. The construction is feasible whenever G0>0 and the following two uniform bounds hold:

    m-(1+lambda)d_i-J_D >= 0,
    m-(1+lambda)d_i+lambda R_i <= (1-lambda)G0.       (4)

Indeed the first bounds the smallest possible probability from below (g_i<=d_i), and the second bounds the largest, using V_D>=0 and s_i(j)<=1. At lambda=0, (4) also implies p_i in [0,1] because L>=G0. In later uses of lambda>0 we already have lambda=0 feasibility. Round the good vertices preserving the conditional means with at most one fractional vertex remaining (they are independent). The conditional expected volume remains m, and s E t<=5/6. Furthermore E p_i'=p_i because E V_D=J_D p_i.

Let delta_i be the degree of hub i inside H3 and let V_i=sum_j r_j(s_i(j)-g_i/G0)^2. The expected number of internal A-edges is exactly

    I_i = p_i(d_i-delta_i)+e p_i^2+lambda V_i.

The first term counts spokes using E p_i'=p_i; the second counts outside edges (both endpoints dirty and independently assigned); the third follows from sum over good neighbors of (s_i-g_i/G0)=V_i. There are no other internal edges. By the cut inequality, E c=m-2I_i, so I_i<=2m/9+5/12. Sum over i and write p=(m-mu)/L, p_i=p-u_i/L, U=sum_i u_i^2. Then

    sum I_i = p T3 +3e p^2 -(m-h0)U/L^2
                         -sum_i p_i delta_i+lambda sum_i V_i.

The baseline identity (verified in division-free form by tail_internal_baseline) is

    p T3+3e p^2 = 2m/3 + m^2(e-h0)/(3L^2)+3h0 p^2.

Since p_i<=1 and sum delta_i=2h0, summing the three cut inequalities gives

    m^2(e-h0)/(3L^2)+lambda sum V_i
            <= mU/L^2+2h0+5/4.

Multiply by L^2/m^2, use h0<=3, (3), and L/m<=1+ebar. With C=1+(29/4)(1+ebar)^2 this yields the central new estimate

    e/3 + lambda (L/m)^2 sum_i V_i <= 6a^2 m+C.        (5)

Unlike the fixed-dirty-side argument, (5) penalizes actual outside edges directly. The conditional balancing is essential: it preserves expected volume m without making the outside-edge probability depend on other dirty choices.

## 5. Exact feasibility and edge bootstrap

Initially take beta=0.3086<betaFrom(ebar), R0=6ebar+6/m0 and g0=alpha(r_t)-R0. The bounds d_i/m<=Hmax(beta)=1+3/m0-2beta, J_D/m<=8ebar, and G0/m>=g0 give lambda=0 feasibility in (4), checked by initial_dirty_feasibility. Fix this same unperturbed construction. Applying (5) at lambda=0 gives

    e/m <= edgeBound(beta)=18(1/3-beta+1/m0)^2+3C/m0.

Now the better e bound improves beta through betaFrom, so repeat (5) with the stronger degree variance bound. The strict rational comparisons in dirty_edge_bootstrap give the sequence

| Hub lower bound beta | Resulting upper bound e/m |
|---:|---:|
| 0.3086 | 0.0164 |
| 0.3101 | 0.0151 |
| 0.3105 | 0.0148 |
| 0.3106 | 0.0147 |

All earlier feasibility remains valid (this is the same lambda=0 cut construction), and no circular assumption is made. Now fix beta=0.3106, e2=0.0147, R2=6e2+6/m0 and g2=1-e2-R2. Then G0/m>=g2 because T3=m-e+h0. Take lambda=2/7. The exact comparisons perturbed_dirty_feasibility give

    1-(1+lambda)Hmax(beta)-8e2>0,
    1-(1+lambda)beta+lambda R2 < (1-lambda)g2.

They imply (4) for all dirty outcomes. Therefore the perturbed (5) applies with the final beta and a.

## 6. Finish by counting deficient tails

For a good vertex j of degree r_j, sum_i r_j(s_i(j)-1/3)^2=(3-r_j)/3. Let N_def count good vertices with r_j<3. Weighted mean decomposition gives

    N_def/3 <= sum_i V_i + Qv/G0,
    Qv=sum_i (g_i-G0/3)^2.

Writing R=sum R_i, the latter sum equals U-2 sum u_i R_i+sum R_i^2-R^2/3, so by u_i>=-am, R_i>=0 and (3),

    Qv <= 6a^2 m^2+2am R+(2/3)R^2.

All other good vertices have precisely the three hubs as neighbors. Remove these z clean vertices. The residual edge count is at most 3+7e+2N_def (hub edges, outside edges, dirty spokes, deficient good spokes). Thus

    M <= 3+7e+6 sum V_i+6Qv/G0.

Since L/m>=1-3/m0, put coeff=6/[lambda(1-3/m0)^2]>=21. Then 7e+6 sum V_i <= coeff[e/3+lambda(L/m)^2 sum V_i]. Insert (5) and the Qv bound, R/m<=R2, G0/m>=g2:

    M/m <= 3/m0+coeff*(6a^2+C/m0)
                    +6*(6a^2+2a R2+(2/3)R2^2)/g2
         < 19/100 < 1/4.

The final rational inequality is checked exactly. As m=3z+M and m>0, this implies z>=M and z>=1, as required.

## 7. Verification and limitations

Run lean --error=hasSorry -DwarningAsError=true sims/ConductanceCutoff28.lean under Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All 20 named declarations pass kernel checking, including the universal finite j range, both bootstrap chains, probability feasibility, residual constants, eight generic commutative-ring algebraic identities and two integer implications. Axioms only propext, Classical.choice, Quot.sound or subsets. Graph structure, weighted centroid, probability and rounding are explicit analytic arguments, not a fully Lean-formalized graph theorem. The exact constants were discovered by search but no numerical approximation is used in the proof. Independent review of this new theorem is requested.

The [separate independent review](nine-million-cutoff-review-agent28.md) accepts the Director's frozen 9M proof and replays its exact Lean certificate. The 5,000 cutoff is a new proof strengthening, not an internally verified original answer to Q1.1. The five-progression consequence still depends on the independently reviewed status of A33's local theorem; the finite outlier list is unresolved.
