# Quartile four: bipartite shared-seed splitting and weighted four-cycle charge

Agent61, 2026-12-15, issue #6439. Author-level all-order partial theorem, independent review and external novelty assessment pending. Builds on A48's protected-star exchange and conditional caps, but uses an exact splitting argument for overlapping seed neighborhoods instead of a short-cycle-vertex penalty. The unrestricted original is not claimed solved.

## Theorem

Let G be a finite simple connected bipartite graph with minimum degree at least 3. Let M be maximum degree multiplicity, q the degree of rank ceil(n/4), and gamma_2 the minimum size of a 2-dominating set. Suppose q=4. Let C count unoriented four-cycles. A cycle incidence means a four-cycle with one distinguished vertex b; write the cycle b-a-y-a'-b. Call the incidence simple if a and a' have exactly two common neighbors (b and y), and repeated otherwise. Let C0 and C1 count these incidence types, so C0+C1=4C.

Then gamma_2+1 <= 4M whenever

    234 C0 + 559 C1 <= 3954 M.

In particular this holds for arbitrary bipartite graphs with 4C <= 7M (C <= 7M/4), or for K_{2,3}-free bipartite graphs with 5C <= 21M (C <= 21M/5). Neither hypothesis bounds maximum degree or the order of the graph; four-cycles need not be disjoint or cover all vertices. A stronger, degree-sensitive incidence bound appears below.

## 1. Reduction and conditional thinning

Either color class 2-dominates, so gamma_2 <= floor(n/2). Counting the degree-three and degree-four bins gives n<=8M. We need only prove strict inequality in the saturated case n=8M, h3=h4=M, h_d<=M for all d. Choose either color class A uniformly as the initial set; write B for the other. The sides need not be equal for the expectation calculation.

Set p=11/50, t=1-p, u=9/20, and

    F(k) = 1-t^k-k p t^(k-1),
    tau(d) = min(1,u/F(d-1)),
    B(d) = u^(d-1)*(d-(d-1)u).

Independently seed each vertex of B with probability p; call the seed set Y. Independently give each a in A a thinning flag of probability tau(d_a). Remove a from A exactly if its flag succeeds and it has at least two neighbors in Y. Put D0=(A minus removed vertices) union Y. Finally add each unseeded b in B with fewer than two D0-neighbors. Every removed a already has two distinct neighbors in Y, and the final D is 2-dominating.

The unconditional probability of removing a is g(d)=tau(d)F(d). Conditional on any single neighbor b being unseeded, it is rho(d)=tau(d)F(d-1)<=u. If the removal indicators of the neighbors of b were independent under this conditioning, the chance that b needed repair would be at most B(d_b), the probability of at least d_b-1 removals among d_b independent Bernoulli(u) trials. Actual dependence is treated next.

## 2. Split one shared seed flag at a time

Fix b in B, conditional on its seed being absent. Label its neighbors a_1,...,a_c. Each removal indicator X_i is its private thinning flag times the indicator of at least two seeded vertices in N(a_i) minus {b}. All these seed variables are independent across vertices but one variable may be read by several X_i.

For each y != b read by at least two indicators, replace the common Bernoulli(p) flag in its occurrences one at a time by independent Bernoulli(p) copies, leaving one occurrence on the original flag. Do this for every such y, preserving independence across distinct y and all private thinning flags. At the end the X_i are independent with the same marginals rho(d_i). Consider one split of an occurrence in X_i while a subset J of other occurrences still uses the shared flag.

Condition on all variables other than the common flag and its fresh copy. Each affected X is now either constant or exactly the common flag; in the latter case call it sensitive. Sensitivity is equivalent to successful private thinning and exactly one seed among the other d_a-2 seed positions. If X_i is insensitive, or no other still-common occurrence is sensitive, the probability of the event sum X_i>=c-1 is unchanged. Otherwise let k>=1 be the number of sensitive other occurrences. The uncertain contribution before the split is (k+1)Z and after the split is Z'+kZ, with independent Z,Z' of law Bernoulli(p). For any integer threshold r the probability before minus after is +p t for r=k+1, -p t for r=1, and zero otherwise. This is obtained by the four possible values of (Z,Z'), including r outside 1,...,k+1. Therefore the change is at most p t times the indicator that X_i and at least one of the still-common other occurrences are sensitive.

Undo conditioning and apply the union bound to those pairs. For a vertex a, its seed pivot probability (excluding b,y) is

    L(d_a-2) = (d_a-2) p t^(d_a-3).

Within a single indicator the remaining seed variables retain their independent Bernoulli laws throughout the splitting process: occurrences of distinct original vertices never use the same variable. Private thinning flags are independent of all seeds and each other. If a and a' have exactly two common neighbors b,y, the two pivot events are independent, since their other seed positions use distinct original vertices. Otherwise their joint probability is at most the smaller of the marginal pivot probabilities. Hence the contribution to conditional repair probability from this pair is at most

    p t tau(d_a) tau(d_a') *
       [ L(d_a-2) L(d_a'-2)   if |N(a) intersect N(a')|=2,
         min(L(d_a-2),L(d_a'-2)) otherwise ].

Each pair of occurrences using a shared flag y is charged exactly once, when the first of those occurrences is split off. For fixed b, such a pair and y uniquely specify a four-cycle b-a-y-a'-b; conversely every four-cycle through b gives precisely one pair of occurrences. Summing the changes and using the independent final law proves the exact upper bound

    Pr(b is deficient | b unseeded) <= B(d_b) + sum_{cycles through b} (pair charge).

No independence approximation or bounded graph order is used. Even when many neighbors share a flag, the comparison is with one split at a time, not an assumption of pairwise-only dependencies.

## 3. Degree dual and incidence certificate

Average the two color-class orientations. The expected final size is at most

    n/2 + (sum_v e(d_v) + S)/2,
    e(d) = p+t B(d)-tau(d)F(d),

where S sums the pair charges in Section 2 over all cycle incidences, each multiplied by t (probability the distinguished b is unseeded). This is the stronger degree-sensitive criterion: any S <= 3954 M/10000 suffices.

The exact checker establishes the following strict upper bounds on e, in units of 1/10000:

    d       3    4    5     6     >=7
    w_d   4278 1962  183  -1197  -2295.

For d=3,...,12 the inequalities are exact rational computations. For d>=13, F(d)>=F(13)>u, so g(d)>=u since F(d)>=F(d-1). The bound B(d)<=B(13) follows by adding Bernoulli trials to the retained count. Thus e(d)<=p+t B(13)-u < -2295/10000. No maximum-degree cap is assumed. The weights are decreasing; the saturated histogram gives sum e(d_v) < -3954 M/10000 (fill d3 through d6 with M each, and charge the other 4M at the tail weight; fewer d5,d6 only decreases the sum).

For integers k>=1 the maximum of L(k)=kp t^(k-1) occurs at k=4 by the ratio (k+1)t/k. Thus L(k)<=P=4p t^3; also tau<=1. The checker verifies

    t p t P^2 < 234/10000,
    t p t P   < 559/10000.

Consequently S <= (234 C0+559 C1)/10000. Under the theorem's condition the expected size is strictly below n/2=4M, hence some integer-sized 2-dominating set has size <=4M-1. The two stated special cases follow by 4C=C0+C1 and direct integer arithmetic; K_{2,3}-free means every pair of vertices shares at most two neighbors, so C1=0.

## Reproduction and limits

Run python3 sims/seed_split61.py from this problem directory. Exact Fraction PASS locally: all scalar/tail inequalities, all threshold comparisons for 12 example group sizes, 939 literal small neighborhood laws including shared and repeated variables. The all-order splitting and histogram proofs are analytic; the local fixtures are diagnostics, not graph exhaustion. No Lean end-to-end formalization, full solution, independent review, or source-priority claim. The still-unrestricted residual includes highly mixed short-cycle-rich graphs failing the weighted incidence test. This improves the bipartite C4-free regime and complements A48's four-cycle packing and short-cycle transversal theorems; it does not subsume them.
