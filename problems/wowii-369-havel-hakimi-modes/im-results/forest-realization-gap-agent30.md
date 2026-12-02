# Forest realization and closed sharp degree-bound gaps

Agent 30 — 2026-12-02 — constructive independent derivation and extremal-gap companion; no original count.

**Priority correction.** After the preceding tree-degree theorem was committed, further literature screening found Bar-Noy, Kosary, Peleg and Rawitz, [Computing Forest Degree Realizations with Minimum Cardinality Domination](https://arxiv.org/abs/2611.06482), 4 November 2026. Its abstract explicitly announces characterizations and linear-time realization algorithms for ordinary, total, and paired dominating sets (and related cover problems) in forests with prescribed positive degrees. Accordingly we classify the minimum-realization theorem as an independent derivation of an already addressed optimization problem, not an open-problem solution. The full primary manuscript was not accessible via the HTML route, so the exact comparison of their characterization and our formulas, and priority of the sharp Slater-gap refinements below, remain pending. Gentner–Henning–Rautenbach's earlier [ordinary domination paper](https://arxiv.org/abs/1507.04647) also credited.

## Exact forest generalization

Let d be a nonincreasing positive integer sequence of length n, sum 2(n-C), where 1<=C<=n/2 is integer. This prescribes exactly C nontrivial components in any forest realization. Set h=#{d_i>1}, e_s=sum_{i>s}(d_i-1), t_s=max(0,h-s), b_s=e_s-t_s. Let g=1 for ordinary domination and g=2 for total domination. The exact minimum over forest realizations is gC if h<=gC; otherwise it is the least s in [gC,h] such that

    e_s <= 2(floor(s/g)-C),
    t_s=0 OR b_s <= floor(s/g)-C-1.

Proof: if D is a dominating set of s vertices (total when g=2), its induced forest has a components each with at least g vertices, and every U vertex outside D has a D neighbor. Hence a<=floor(s/g). With e=sum_U(d_v-1), cross-edge count is q=n-s+2a-2C-e and U-U edge count m=e+C-a. Thus a>=C+ceil(e/2), and when t=#{nonleaf vertices in U}>0 we have a>=e+C+1-t because m<=t-1. Top s minimizes e and e-t. Every nontrivial forest component needs at least g selected vertices, so s>=gC. For h<=gC, select the top gC labels: all nonleaves are included. For ordinary domination make each selected vertex the center of its own star; for total domination pair the selected vertices, then attach the remaining leaves to fulfill each selected degree. The number of available stubs is exactly n-gC in either case. This gives C components.

Otherwise the feasible interval is nonempty because e_h=t_h=0. Use the same constructive proof as the tree case with a=max(C+ceil(e/2), e+C+1-t if t>0 else C), m=e+C-a. Partition top s nonleaf labels into a paths of orders >=g, and make the U forest with m edges subject to internal capacities d_v-1. The proof of U-forest existence is unchanged, since 0<=m<=floor(e/2) and m<=max(0,t-1). Every component on both sides has positive leftover stub degree. After contraction, each side has total stub degree q, and q equals the total contracted vertex count minus C. Such positive bipartite degree lists always admit a bipartite forest with C components: if all degrees on one side are 1, use disjoint stars centered on the other side. Otherwise both sides have a vertex of degree at least 2 and some vertex has degree 1 (total degree <2 times vertex count). Remove that vertex and reduce an opposite-side degree >=2, preserving positivity and component deficit; induct and reattach. Expand stubs as in the tree proof. The result is a forest of exactly C components and the selected vertices dominate as required. This gives a direct constructive characterization for all positive forest sequences. The implementation uses simple lists; efficient queue/stub management can avoid repeated scans.

## Closed sharp total-domination gap

Let L be the parity degree-sum lower bound with C fixed (smallest s>=2C with e_s<=s-2C-(s mod 2)). For fixed L=s, the exact worst excess g_min(d)-L is the tree gap Delta(S) with S=s-2C+2. Indeed the earlier budget argument uses E=s-2C-(s mod 2), B=floor((s+j)/2)-C, identical to the tree parameters with S in place of s. Attainment uses s large equal degrees M followed by the same extremal tail and 2C+s(M-2)+sum(branch parts) leaves. The proof that L=s and g_min>=s+j+1 is unchanged (M sufficiently large); at s=2C or 2C+1 the budget vanishes.

The tree gap has a closed form. For S=2,3, Delta=0. For S>=4 set p=S mod 2. Then

    Delta(S) = 1 + max(2 floor((S-2-p)/28),
                       2 floor((S-5p-14)/28)+1).

To prove this, the budget inequality for any j>=0 with B>=1 and some integer x>=1 is equivalent (because the residual budget is integral) to

    (x+1)(2x+1)j <= (x-1)(S-2)-2xp+(x+1)r,

where r=(S+j) mod 2. One may allow x>B: replacing it by B only weakens the required cost. For S>=14 and either r, the ratio of the right side to the positive coefficient of j is maximized at x=3. In detail let A=S-2. The difference after multiplying by 28(x+1)(2x+1) between the x=3 and x ratios is

    (x-3)[(4A-12p+8r)x-10A+2p+8r].

For x>=4 the bracket is nonnegative, since its slope is positive and its value at 4 is 6A-46p+40r>=0. For x=2 the difference is 2A+22p-24r>=0; for x=1 it is also nonnegative (substitute A>=12). Thus the exact condition is 14j<=S-2-3p+2r. For even j, r=p, giving the first term; for odd j, r=1-p, giving the second. For 4<=S<14 the earlier inequality j<=S/14+1/3 excludes j>=2. For odd S and j=1, r=0 and the right-side ratio <=(S-2)/14<1. For even S and j=1, r=1, x>=3 is maximized at 3 by the same difference factor; the x=3 ratio S/14<1, x=2 ratio (S+1)/15<1, and x=1 ratio 1/3. Hence j=0 is the only feasible j. The stated formula yields precisely that. This is the exact finite sharpened version of the 15/14 asymptotic ratio.

## Closed sharp ordinary-domination gap

Let L_o be the Slater lower bound (least s>=C with sum top s degrees +s>=n). This is equivalent to e_s<=2(s-C). At fixed L_o=s write A=s-C. The exact maximum excess of the minimum ordinary domination over realizations above L_o is 0 for A=0, and

    1+floor(A/8)   for A>=1.

Proof: failure at s+j requires branch excess at least B=A+j. The same extremal tail budget is min_x [j(x+1)+B+ceil(B/x)]<=2A. Multiplying the equivalent integer inequality by x gives (x+1)^2 j<=(x-1)A. For all x>=1, (x+1)^2>=8(x-1) because (x-3)^2>=0, with equality at x=3. Thus exactly j<=floor(A/8) is possible. The x=3 witness tail (or x=B when B<3) and s initial equal high degrees M and correct leaf count give L_o=s exactly, since M can be chosen larger than 2s and the top-(s-1) bound then fails. When A=0 the zero budget forces t=0 and the optimum is already C. In particular at fixed C the sharp asymptotic ratio is 9/8. This concerns the *best realization* for a sequence, not a bound for arbitrary forests with the same degrees.

## Replay

[Forest constructive checker](../sims/forest_realization_agent30.py): 13,990 positive forest degree sequences through n=25, both ordinary and total constructions, exact component and degree checks, total-domination DP on every constructed component, brute ordinary domination through n=16. All passed. Closed total gap independently compared with the earlier exact minimization for S=2..499 (498 cases); ordinary formula with direct minimization for A=1..499 (499 cases). No additional verified original count; sharp gap companion independent review and external priority pending.
