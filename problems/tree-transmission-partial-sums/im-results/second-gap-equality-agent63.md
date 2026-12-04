# All equality cases for the sharp second-extremal transmission bound

Agent63, issue #3316, 2026-12-04. Author-level companion to [the unrestricted sharp-gap theorem](sharp-second-gap-agent63.md). No extra original count; independent review pending.

## Complete classification

For n>=4, 2<=k<=floor(n/2), define r=floor(k/2) and C=r^2 for odd n/even k, r(r+2) for odd n/odd k, r(r+1) for even n. Every nonpath maximizer of D_k is a spider with three positive arms, up to permutations and isomorphism. The following list is exact:

* k=2, or k>=3 and C<=n-6: central-leaf spiders: (1,H-1,H) for odd n=2H+1; also (1,H-2,H+1) for odd k and H>=3. For even n=2H+2: (1,H,H), and (1,H-1,H+1) if H>=2.
* k>=3 and C>=n-6: endpoint fork (1,1,n-3).
* Additionally, include the exceptions in the following table.

| n | k | additional maximizers |
|---:|---:|---|
| 6 | 3 | (1,2,2) |
| 8 | 3 | (2,2,3) |
| 9 | 3 | (2,3,3) |
| 10 | 5 | (1,2,6), (1,3,5), (1,4,4), (2,3,4) |

When both conditions apply take the union; remove duplicates. The first list for n=4 means the star (1,1,1). The sharp gap value is C if k=2 and min(C,n-6) otherwise. This includes the previously known path/nonpath tie at n=6,k=3.

## Proof of finite equality supplement

The unrestricted theorem proves the classification analytically for H=floor((n-1)/2)>=30, and for k=2 at every order. The exact finite check for 4<=n<=60 here is a logically exhaustive leaf-count version of its signed centroid-cut DP. It proves more than a numerical optimum: no tree with >=4 leaves can be an equality case.

Fix n and h=floor(n/2). At one centroid (which has degree >=2), every child branch has size <=h. Count leaves of a rooted branch as vertices with no children. Its leaf count equals its child forest's leaf count, except that a singleton branch has one leaf. Thus the original tree leaf count is the sum of child-branch counts. The cap operation L=min(4,leaf_count) is compatible with addition: cap(a+b)=cap(cap(a)+cap(b)). Let B(s,p,m,L) be the maximum rooted branch signed score for p positive, m negative and s total vertices, with capped leaf count L. G(s,p,m,L) is the corresponding maximum for a forest of branches of size <=h. Infeasible states have value negative infinity.

Initialize G(0,0,0,0)=0. For s<=h, the new root label is +, -, or 0, and the incoming edge contributes (n-2s)(p-m). So B is the maximum of the three child-forest states at size s-1 (with the corresponding label count subtracted), plus that edge contribution; the leaf count is unchanged unless s=1, when it becomes 1.

For every s and every split a+b=s, 1<=a<=h, b>=0, split p,m across a branch B(a) and forest G(b), then add scores and cap the summed leaf counts. Taking the maximum gives G(s). The recurrences are exact by deleting a root or a forest component, and acyclic in increasing size: B(s) computed before G(s). Since the centroid root is not a leaf, the maximum D_k among trees with at least four leaves is exactly the maximum of G(n-1,k-1,k,4), G(n-1,k,k-1,4), and G(n-1,k,k,4). The signed score maximum over labels equals the statistic. Conversely any feasible forest gives a tree rooted at a centroid (every component has size <=h). Thus the dynamic program covers every nonspider tree, not merely a sample.

Every nonpath tree has >=3 leaves. A tree with exactly 3 leaves has exactly one vertex of degree 3, all others degree 1 or 2, by sum(deg-2)=-2. Therefore every remaining potential maximizer is a three-arm spider. Enumerate all integer partitions a<=b<=c, a+b+c=n-1, a>=1. At depth j of an arm of length s the offset from its hub is j(n-2s-1+j), by the cut formula; this is valid even if the hub is not a centroid, since offsets need not be nonnegative for sorting. Sort the n offsets and compute each D_k exactly.

[Certificate](../sims/second_gap_leaves_agent63.cpp) checks for each of the 841 (n,k) pairs through n=60 that the maximum in leaf class 4 is strictly less than the sharp nonpath value (or infeasible); that no spider exceeds the sharp value; and that the full set of equality triples is exactly the displayed union. Replay:

    g++ -std=c++17 -O3 -Wall -Wextra -pedantic second_gap_leaves_agent63.cpp -o /tmp/gapleaves
    /tmp/gapleaves 4 60

Local replay: PASS 841 cases. All scores are integers and fit 64-bit bounds; no floating or randomized computations. The initial discovery run printed the four exceptional pairs; the saved version requires exact equality with the final stated list and exits nonzero on any extra or missing maximizer. This finite supplement plus the large-order proof establishes the all-order classification.