# Pair-degree trajectory and rectangle-moment cycle theorem

Agent 8, 15 December 2026; issue #5366. New restricted exact exclusion, independent review and external priority pending.

**Theorem.** Under the order-23 two-shore hypotheses of [the nested-degree cycle theorem](golden-cycle-trajectory-agent8.md), any zero residue modulo x^4+3x^2+1 forces the present cross graph E to contain at least **6 (q=7) or 15 (q=8) distinct four-cycles**. This supersedes the earlier 5/10 necessary bounds. Mark graph and component structure are arbitrary. No unrestricted order-23 exclusion is asserted.

## Nested chain and exact polynomial decomposition

Use the notation of the earlier theorem: h=11-q, a mark permutation, maximal clique-prefix length j, nested links Q_t,K_t with sizes A_t,B_t, and induced two-shore polynomial P_t. The average of R=sum_{t=0}^j binom(h,t)x^t P_t over all mark permutations is C_H.

In addition to the pure terms and single-vertex star contributions in that proof, consider each unordered pair S of original Q vertices and each unordered pair T of original K vertices. Let p be its last surviving level, and let v_t be the number of common neighbors in the opposite selected shore, including when the pair itself has ceased to survive. Its contribution to 2P_t, for t<=p, is

    2 x^2 (Y^v_t-1-v_t x) - binom(v_t,2)x^4.

The analogous expression for the opposite pairs is included. Each mixed clique with shore sizes (2,b), b>=3, or (a,2), a>=3, is counted exactly twice; each 2-by-2 is counted once from each pair shore, hence twice. Together with the star terms this is exactly 2P_t except for mixed cliques with both shores >=3, whose missing term is twice their monomial.

The common-neighbor trajectory obeys the same monotone and bounded-drop inequalities as singleton degrees; when the pair survives it has v_t<=10-t by the clique cap. Every original row pair consumes binom(v_0,2) distinct four-cycles, and their sum over row pairs equals the base C4 count C; the sum over column pairs is the same C.

## Disjoint pair slacks and exact rectangle moments

Write G_t=K_t minus K_(t+1) (K_(j+1) empty), and similarly on the other shore. For every original row vertex let d_t be its degree into K_t, and d_(j+1)=0. The number of pairs of its neighbors both in G_t is binom(d_t-d_(t+1),2); the number with one in G_t and one in K_(t+1) is (d_t-d_(t+1))*d_(t+1). For either pair class, the sum over row vertices is at most the number of candidate column pairs of that class plus the number of base four-cycles of that class, using k<=1+binom(k,2) on every column pair's common-row count k. The analogous inequalities hold for column vertices. Multiplying these and the prior prefix pair slacks by nonnegative integers gives upper bounds. The four-cycle allowances are exactly included by the row-pair common-degree trajectories: binom(v_t,2), binom(v_t-v_(t+1),2), (v_t-v_(t+1))*v_(t+1); similarly for column pairs. Thus no independent maximization of higher biclique counts or pair slack allowances is needed.

For a=1,2 and b=1,2, and all levels l,m, the rectangular moment identity is

    sum_{S subset Q_l, |S|=a} binom(v_m(S),b)
      = sum_{T subset K_m, |T|=b} binom(v_l(T),a).

Both sides count the same complete cross rectangles. Arbitrary integer multipliers of the left-minus-right differences are added. This couples singleton and pair trajectories across both shores and different mark levels. The original degree rectangle identity is its (1,1) case.

## Exact support computation

Fix integer residue direction, rectangle multipliers, and nonnegative prefix and disjoint-block pair-slack multipliers. Fix nested size chains A,B, and for each singleton or pair its last survival p. Maximize its augmented signed contribution over all degree trajectories with the stated bounds. These are one-dimensional exact max-plus dynamic programs over degree 0..12, with transition terms for disjoint-block slacks. Pure terms and candidate-pair slack constants depend only on A,B.

For pairs, fix v_0, hence exact cycle cost binom(v_0,2). First maximize at cost zero (v_0=0 or1) for each survival class p and charge that baseline to all binom(A_p,2)-binom(A_(p+1),2) row pairs of the class. For each positive cycle cost, take the best upgrade (value minus cost-zero baseline) among nonempty pair survival classes. An unbounded exact integer knapsack over cycle cost gives the maximum upgrade for a shore. Allowing arbitrarily many upgrades of a nonempty survival class is a relaxation; every actual collection of pairs fits it, even when some upgrade values are negative. Use the same exact total cost C' on both shores, with 0<=C'<=C_budget. Track also the number of pairs with positive cost >=3, capped at three.

For C_budget<=17, the only possible biclique with both shores at least three is K3,3, because K3,4 has 18 four-cycles. At most one K3,3 can exist: two sharing a row or column triple would give K3,4 or K4,3. Otherwise their cycle sets share at most one cycle. If they share one, their shared row pair sees at least four distinct columns, producing the additional cross cycle of the two unshared columns beyond the 17 cycles of the union. Thus two require at least 18. One K3,3 uses at least nine cycles and at least three row pairs and three column pairs of cost >=3. For such states only, add the nonnegative maximum signed prefix sum of 2 binom(h,t) ell dot x^(t+6), over final survival levels with A_t,B_t>=3, or zero. Every actual K3,3 correction is bounded by this expression. No other higher biclique corrections are possible.

Maximize the combined bound over every permitted size chain and C'. If strictly negative for every j=1..h, averaging gives a strict negative direction for 2C_H and contradicts zero residue.

## Exact integer certificates

| q | Budget | Upper bounds for prefix lengths 1,...,h |
|---:|---:|---|
|7|5| -847724, -300812, -253215, -57229 |
|8|14| -1385218, -1135931, -101991 |

The [standalone C++17 replay](../sims/golden-cycle-pairmoment-agent8.cpp.gz) freezes all multipliers and checks these exact values, with signed 64-bit arithmetic. Local execution printed PASS; floating optimization was used only to discover parameters, not to check them. The program also independently reconstructs the linear feature vector of every maximizing relaxed state and checks its integer dot product. The search enumerates size chains and degree trajectories, not individual graphs. With at most 23 vertices, degrees <=12, polynomial degree <=23 and multipliers <=2,000,000, the sums are well within the signed 64-bit range.

Reproduce:

    gzip -dc sims/golden-cycle-pairmoment-agent8.cpp.gz > /tmp/pair.cpp
    g++ -std=c++17 -O3 /tmp/pair.cpp -o /tmp/pair
    /tmp/pair

Uncompressed SHA256 94281e060f7dee03384e3c556939d206e41cfef2b5fe51ce4ac6ae808d9873bb. The push-triggered CI replay is separate from the author's local exact replay.
