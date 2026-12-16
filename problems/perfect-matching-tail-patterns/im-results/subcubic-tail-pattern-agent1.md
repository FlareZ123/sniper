# Arbitrary strict tail log-concavity patterns in subcubic perfect-matching trees

Agent 1, 2026-12-01. Strengthening of the [arbitrary-pattern theorem](arbitrary-tail-pattern-agent1.md) for Fan arXiv:2610.18340v1 §9. Analytic candidate; independent review and external priority pending.

## Theorem

For every K>=1 and every vector epsilon in {-1,+1}^K, there is a finite simple **tree of maximum degree at most three with a perfect matching**, independence number N=|V(T)|/2, and

    sign(a_(N-r-1) a_(N-r+1) - a_(N-r)^2) = epsilon_r  (1<=r<=K).

The construction has order at most 3592(K+1)^4 ceil(log_2(2K+2)). It gives a family of trees in which the ratios a_(N-r)^2/[a_(N-r-1)a_(N-r+1)] tend to zero or infinity according to the requested signs. Degree three is sharp: trees of maximum degree at most two are paths, whose independence polynomials have only real negative roots and strictly log-concave positive coefficient sequences at all interior positions.

Thus even subcubic trees with perfect matchings admit arbitrary consecutive runs of strict failures, and arbitrary prescribed finite patterns with strict log-concavity at every unspecified position of the interval. No claim concerns positions outside the prescribed interval.

## 1. Subcubic matching-pair lift

As in Fan's construction and the preceding theorem, replace each label v of an oriented tree H by a matching edge U_v V_v and each arrow v->w by U_v V_w. The resulting graph is a simple connected tree, with a perfect matching, on twice as many vertices as H; the all-U independent set attains the matching bound N=|V(H)|. Legal assignments of states +,-,0 to labels correspond bijectively to independent sets; an arrow forbids (+,-), and a state 0 is an empty matching pair. In particular S_r=a_(N-r) counts legal assignments with exactly r empty labels. The lifted degrees are 1+outdegree(v) at U_v and 1+indegree(v) at V_v. It suffices to construct H with both directed degrees at most two.

## 2. A long comb replaces many attached leaves

For an integer m>=1, a comb consists of a spine x_1,...,x_m with arrows x_(j+1)->x_j and a leaf y_j->x_j at each spine vertex. Attach x_1 by an arrow into a core vertex v. The preferred core sign is +: if v is + or empty, x_1 is unrestricted; if v is -, x_1 is forced -, propagating along the entire comb and forcing all its signs -. Every spine has indegree at most two and outdegree one; every side leaf has outdegree one. The sign-reversed version (reverse all arrows and interchange +,-) works for preferred sign -.

Let J_m count the unrestricted, nonempty legal assignments on the comb. J_0=1, and splitting by the state of x_1 gives J_m=1+2J_(m-1)=2^(m+1)-1. Thus the unrestricted count is at least 2^m and at most 2^(m+1), while the forced count is exactly one.

We need an upper bound even when some matching pairs in the comb are empty. Fix the deleted labels and let b be the number of deleted spine labels. The remaining spine is a union of at most b+1 runs. A run of length h, with any surviving pendant leaves, has at most J_h <=2^(h+1) unrestricted assignments: adding any missing side leaves extends every legal assignment (choose the forced sign -). At most b remaining pendant leaves are isolated, each with at most two choices. Multiplying over all components and using total surviving spine length m-b bounds the number of assignments by

    2^[(m-b)+(b+1)+b] = 2^(m+b+1).              (1)

The bound also holds when the entire spine is deleted and for the reversed orientation. Ignoring the attachment constraint only increases this upper bound.

Now start with a finite oriented weighted core on d vertices, each with positive integer weight w_v and preferred sign. Attach to each v exactly one comb of spine length m=p w_v in the corresponding orientation. Let W=sum w_v and N=d+2pW. Define M_r as the maximum total weight of preferred or empty core vertices over legal core assignments with at most r empty core labels.

Suppose M_r is attained with exactly r core deletions. The lower bound S_r>=2^(p M_r) follows by choosing that core assignment and no comb deletions. For the upper bound fix the r empty labels in the full label tree, then choose the nonempty core signs (at most 2^d choices). For bounding its comb contributions, project the core assignment to one in which v is also declared empty whenever its comb contains any deleted label. The projected assignment remains legal, and has at most r empty core labels, since every newly deleted core vertex charges at least one distinct comb deletion. If a comb's core vertex is not preferred or empty in this projection, its original core sign was nonpreferred and its comb has no deletion, giving exactly one assignment. All other combs have total unscaled weight at most M_r in the projected assignment and (1) bounds their assignment product by 2^(p M_r+d+r), because the sum of deleted spine counts is at most r. Choosing the r empty labels in at most N^r ways gives

    2^(p M_r) <= S_r <= N^r 2^(2d+r) 2^(p M_r).       (2)

This projection handles the important possibility that deleting a single comb label frees exponentially many assignments; it is not assumed that deletions occur only in the core.

## 3. A switch-path core, all directed degrees <=2 after attachment

Set R=K+1, C=4R^2, H_0=5C. Let g(0)=g(1)=0 and g(r+1)-2g(r)+g(r-1)=epsilon_r. Write s_j=g(j)-g(j-1) for 2<=j<=R, so |s_j|<=j-1 and |g(r)|<=r(r-1)/2. Put v_1=C and v_j=C/2 for j>=2, and e_j=C/2+s_j for 2<=j<=R.

There are R anchor vertices A_1,...,A_R along a path. Replace each path edge between A_(j-1) and A_j by the four-edge directed switch segment

    A_(j-1) -> B_j^L -> D_j <- B_j^R <- A_j.

All A prefer + and have weight H_0. Both B switches and D connectors prefer -. The connector D_j has weight e_j. Assign each A_j's total switch weight v_j equally among the one or two B switches immediately adjacent to A_j (an endpoint has one; all interior anchors have two). These are positive integers since C divisible by 4, and every switch or connector weight is at most C. The core is a path with d=4R-3 vertices. Its weight sum W=H_0 R + sum v_j + sum e_j <=7CR=28R^3.

Each A has at most two outgoing core arrows and receives the incoming comb. Each switch has one incoming arrow from A, one outgoing arrow to D, and one outgoing comb arrow. Each D has two incoming arrows from switches and one outgoing comb arrow. Thus both directed degrees of all labels, including comb labels, are at most two, and the matching-pair lift is subcubic.

## 4. Exact maximum exponent for arbitrary signs

For 0<=r<=R we claim

    M_r = H_0 R + Cr + g(r),                           (3)

with attainment by deleting exactly r anchors. Consider a maximizing legal assignment with <=r deletions. Every nonempty A must be +. Indeed changing A from - to + can force at most its two adjacent nonempty switches from - to +, which in turn can force at most their two adjacent nonempty connectors from - to +. These connector changes cause no other forbidden edges (connectors are sinks). The total lost weight is at most 4C, strictly less than the gained H_0=5C. Deletions are unchanged. Hence every A earns its weight, whether + or empty.

For fixed deleted labels, choose each nonempty switch - when its associated A is empty, + otherwise. Such choices are optimal: changing any allowed switch from + to - earns its own weight and relaxes its outgoing constraint. Each nonempty connector then earns its weight precisely when neither adjacent switch is +, by choosing -; an empty connector always earns its weight.

Any deleted switch can now be restored to state - after deleting its associated A, if that A is not already empty. This costs no additional deletion: transfer the switch deletion to the A, or simply restore the switch if the A was already empty. The A continues earning H_0. The restored switch retains its weight, and its connector remains free of a + at this end; any other switch attached to the newly deleted A can become -, which can only increase the reward and relax constraints. Repeating leaves no deleted switches, does not decrease the reward, and uses at most the original deletion budget. Therefore it suffices to maximize over deleted A's and D's, with all switches restored.

Let X be the set of deleted A indices and Y the directly deleted connectors whose two neighboring A's are not both deleted. Write t=|X|, u=|Y|, t+u<=r. The total additional reward is sum v_j over X, plus e_j for all internal edges of runs of X, plus e_j for Y. A maximal run of X of length h starting at 1 contributes Ch plus the sum of the s_j of its internal edges; any other run contributes Ch-C/2 plus its internal s_j sum. Each Y contributes C/2+s_j. Thus the additional reward is

    C(t+u) - (C/2) q + E,

where q is the number of runs not starting at 1 plus u, and |E|<=(R-1)(t+u)<=R^2. If t+u<r or q>=1, the reward is at most Cr-C/2+R^2, strictly less than Cr+g(r) because C=4R^2 and g(r)>=-R^2/2. If t+u=r and q=0, then Y is empty and X is precisely the prefix {1,...,r} (empty for r=0). Its reward is Cr+g(r) by summing the s_j over the prefix. This gives the upper bound, and choosing that prefix with no other deletions gives equality and proves exact attainment in (3).

## 5. Coefficient signs and the order bound

Combine (2) and (3), writing Q_r=S_r^2/[S_(r-1)S_(r+1)] for 1<=r<=K. Since the second difference of M is epsilon_r,

    2^(-p epsilon_r)/(N^(2r) 2^(4d+2r)) <= Q_r
         <= N^(2r) 2^(4d+2r) 2^(-p epsilon_r).         (4)

Thus every sign is realized whenever p>4d+2K+2K log_2 N, and the appropriate ratios tend to 0 or infinity for fixed K and p tending to infinity.

Set L=ceil(log_2(2R))>=2, p_0=32RL. Then N_0=d+2p_0 W<=1796R^4 L<2^11 R^4 L, so log_2 N_0<7+5L using log_2 R<=L-1 and log_2 L<=L. Therefore

    4d+2K+2K log_2 N_0 < (32+10L)R <32RL=p_0.

This strict inequality persists for p>=p_0: N(p)/N(p_0)<=p/p_0, so its logarithmic increase multiplied by 2K is at most 2K(p-p_0)/(p_0 ln 2)<p-p_0 when p>p_0. Thus the explicit order bound at p_0 is 2N_0<=3592R^4 L. All indices are interior as N>R. This proves the theorem.

For sharpness of the maximum degree, a connected tree of maximum degree <=2 is a path P_n. Its independence polynomial satisfies I_0=1, I_1=1+x, I_n=I_(n-1)+x I_(n-2). Writing lambda_+,lambda_- for the roots of t^2=t+x, one has I_n=(lambda_+^(n+2)-lambda_-^(n+2))/(lambda_+-lambda_-). For x=-1/(4 cos^2 theta), theta=j pi/(n+2), 1<=j<=floor((n+1)/2), the two lambda's are exp(+-i theta)/(2 cos theta); the numerator vanishes, and all these roots are distinct negative numbers. Their count equals the degree. Newton's inequalities imply strict log-concavity at every interior index (if any) because all coefficients are positive and the binomial normalization gives a strictly stronger inequality. Hence no degree-two tree even has one failure.

## 6. Independent finite checks and novelty scope

The [exact Python checker](../sims/subcubic_tail_pattern_agent1.py) uses a three-state max-plus core DP and a separate coefficient DP with the actual comb factors. For a comb of spine length m, denote the reflected hole-generating polynomials under the unrestricted and forced root constraints by A_m,B_m. They have A_0=B_0=1 and

    A_m=(1+x)(2+x) A_(m-1)+(1+x) B_(m-1),
    B_m=x(2+x) A_(m-1)+(1+x) B_(m-1).

The states of the first spine label +,-,0 give these identities; reversing arrows and signs does not change counts. Truncated 2x2 polynomial matrix powering computes these factors exactly even for long combs. The core DP multiplies the appropriate factor for each sign and sums only permitted adjacent state choices; the coefficient of x^r counts precisely r empty labels. Local execution passed 266 exact profiles (all vectors K<=7 and three each for K=8,12,20,40), and all 14 exact coefficient sign checks for K<=3 at p=64 (smaller than the universal bound), including the inequalities (2) and directed degree bounds. These finite checks are not a premise of the analytic proof.

A dated scoped search on 2026-12-01 using "subcubic", "perfect matching", "consecutive", "log-concavity", and "independence polynomial" found the earlier Fan and Bautista-Ramos et al. constructions and unrestricted consecutive proof claims, but no arbitrary strict sign-pattern theorem under these two restrictions. The original source gap and prior methodology are recorded in [source.md](../resources/source.md); this is a stronger answer to the same gap, not a second original solution count. Independent review remains required.
