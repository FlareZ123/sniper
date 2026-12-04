# Sharp nonpath transmission gap for the growing-k range

Supplementary research handoff, 2026-12-04. No persistent identity lease or issue claim is asserted. This is a new quantitative companion to the verified path-extremality theorem, not an additional original-solution count. Independent review and external priority are pending. The existing active issue #3316 holder retains ownership.

## Statement

Let T be an n-vertex tree, let D_k(T) be the sum of its k greatest transmissions minus the sum of its k least, and let
g_k(n)=D_k(P_n)-max_{T not isomorphic to P_n} D_k(T).
Write n=2H+nu+1, nu in {0,1}, and suppose k>=2 and H>=100k^2. Then, with r=floor(k/2),

* nu=0, k=2r: g_k(n)=r^2;
* nu=0, k=2r+1: g_k(n)=r(r+2);
* nu=1, either k parity: g_k(n)=r(r+1).

The complete list of extremizers up to isomorphism consists of the following three-arm spiders (arm lengths in edges):

* odd n, even k: (H,H-1,1);
* odd n, odd k: (H,H-1,1) and (H+1,H-2,1);
* even n, either k parity: (H,H,1) and (H+1,H-1,1).

The constant 100 is a deliberately generous explicit sufficient threshold, not claimed optimal. In particular the result is uniform for k<=sqrt(H)/10 and resolves the second-extremal problem for every fixed k at all sufficiently large n.

## 1. Centroid forest and lower order statistics

Root at the centroid if unique. If there are two centroids, delete their connecting edge and root the two resulting components at the two centroids. Both roots have the same transmission. Subtract the minimum transmission to obtain offsets f. For any child subtree of size s the offset increment across its incoming edge is n-2s. Each branch attached to a root has size at most H; increments strictly increase offsets along every branch. Let z be the number of roots (one or two), and put Q(j)=j(j+nu), U=Q(H).

For every branch vertex at depth j from its centroid, subtree size at depth t is at most H-t+1. Consequently f(v)>=Q(j). If f(v)<=Q(k), every incoming edge on its root path has increment at most Q(k), hence its child subtree has size >=(n-Q(k))/2 >=H-k^2. There are at most two such chains in the whole centroid forest: three disjoint subtrees of that size exceed 2H+1, and two disjoint subtrees of that size cannot fit inside a single size-H branch. Thus, for each threshold x<=Q(k), the number of offsets <=x is at most z+2 times the number of positive integers j with Q(j)<=x.

The kth least offset of the reference multiset comprising z zeros and two full Q chains is at most Q(k). Comparing counts at every lower threshold proves that each of the k least offsets of T is at least the corresponding reference offset. Since z<=nu+1, the bottom-k sum for T is at least that of P_n. When n is even and z=1, the stronger reference lower bound differs from the path bottom sum by exactly Q(r), for both k=2r and k=2r+1.

## 2. Positive path merge and quantitative concentration

For a rooted branch of s<=H vertices carrying p positive labels (each label 0 or 1), write P(s,p) for the sum of the p greatest offsets on the s-vertex rooted path, relative to its virtual parent. Direct summation gives

    P(s,p)=p[U-Q(H-s)]-C(p),
    C(p)=sum_{j=0}^{p-1} j(2H+nu-j).

For convenience P(s,0)=C(0)=0. The positive-only merge identity from the established [full path proof](full-path-extremality-agent44.md) can also be obtained by expanding this formula. For a,b>=1, a+b<=H-1, 0<=p<=a, 0<=q<=b, let n0=2(a+b)+2. Then

    G=P(a+b,p+q)-P(a,p)-P(b,q)
     =p(b-q)(b-q+1)+q(a-p)(a-p+1)
       +(n-n0)(pb+qa-pq).

Every term is nonnegative. Label the actual p greatest offsets in a branch. A selected vertex has every descendant selected because the increments are strictly positive. In particular its root is selected iff all s vertices are selected. Child forest label scores add, and the incoming edge contributes (n-2s)p. Merging child paths inductively gives the bound P(s,p) on the actual score: the merged child path has the same number of child labels, and appending the root gives the p greatest labels on the s-path. Furthermore the difference between P(s,p) and the actual score is the sum of nonnegative descendant deficits and merge gains. The order of merging child branches can be chosen arbitrarily, so any specified pair of child branches can be merged first.

We prove the stronger structural statement for any tree with total D_k deficit <=k^2. The preceding section implies its top-k sum is at most k^2 below the path's top-k sum. Put p*=ceil(k/2), q*=floor(k/2); the latter sum equals kU-C(p*)-C(q*), with C(p*)+C(q*)<=(H+1)k^2.

No centroid root can be in a set of k greatest offsets of this tree: all vertex offsets are at most U (the positive path bound with p=1), and a root label would cause a loss of at least U-(H+1)k^2>k^2.

If positive labels occupy at least three distinct centroid branches, one such branch has size <=(2H+1)/3. The total path-branch upper bound gives top loss at least ((H-1)/3)^2-(H+1)k^2>k^2. Here the remaining branch penalties Q(H-s) and C(p) are nonnegative. Thus labels occupy at most two branches.

For a split of k positive labels between two branches (allowing one count zero), the upper bound is kU-C(p)-C(k-p). If the split is unbalanced by two or more, moving one label from the larger count to the smaller decreases the C sum by at least 2H-2k, by the successive differences of j(2H+nu-j). This exceeds k^2, so the two branches must both exist and carry precisely p*,q* in some order. Their top loss equals a sum of the nonnegative penalties p_i Q(H-s_i) and their positive-path deficits. Each individual merge gain is therefore at most k^2.

No node inside either positive branch has two child branches each carrying positive labels. Otherwise merge those children first, of sizes a,b and positive counts p,q>=1. If a+b<=H/2, the slope term in G is >=H-1>k^2 (since pb+qa-pq>=pq>=1). If a+b>H/2 then max(a-p,b-q)>H/4-k/2, and the constant part of G exceeds k^2. Both contradictions apply for H>=100k^2.

It follows that the positive vertices in each of the two branches are precisely the terminal p_i vertices of a single root-to-leaf chain. Any side subtree attaches strictly before the first positive vertex, since all descendants of a positive vertex must also be positive.

## 3. Exact near-extremal defect representation

Let L_i be the length of these two chains in edges measured from their respective centroid roots. Write D_i=H-L_i, e_i=s_i-L_i, and list the attachment depths a of all e_i off-chain vertices of branch i, counted once per vertex (all vertices in one side subtree have the same attachment depth). Each a>=1; by section 2 all a<L_i-p_i+1. We have e_i<=D_i. Add D_i-e_i dummy attachment depths 0 to this list, obtaining a multiset M_i of exactly D_i nonnegative integers. Write A_i=sum_{a in M_i} a.

The subtree on the main chain at depth t has exactly L_i-t+1+#{a>=t} vertices, so its offset is

    f_i(j)=Q(j)+2 sum_{a in M_i} max(j-a,0),    1<=j<=L_i.

For a terminal positive vertex j=L_i-h, 0<=h<p_i, all the attachment depths satisfy a<j. Equivalently its offset is Q(H-h)-Q(D_i)-2A_i (expansion of j(n-2L_i-1+j)-2A_i). Therefore the top-k loss from the path is exactly

    T_loss = sum_{i=1,2} p_i [Q(D_i)+2A_i].             (1)

This proves D_i<=k because the total deficit is <=k^2, the bottom loss is nonnegative, and p_i>=1. Both chains thus have length >=H-k. The total number of nonroot vertices outside the two chains is at most 2k+1 (the extra one is possible only for an even tree with a unique centroid). Any such vertex belongs to a side subtree or a separate centroid branch of size at most 2k+1. Its incoming offset increment at the first edge entering this subtree is >=n-2(2k+1)>Q(k)+2k, so its offset is above the kth bottom value of any reference multiset below. In the case of two centroids, the two long chains necessarily lie on opposite sides, since the total nonroot size of either component is H and both L_i>H/2.

This representation is also a stability statement: all near-extremal trees in the range have two long centroid chains, at most 2k+1 vertices off those chains, and bounded total weighted attachment depth by (1).

## 4. Gap minimization

First take odd n, or even n with two centroids. A nonpath tree must have D_1+D_2>=1: otherwise the two full length-H paths exhaust all nonroot vertices and form the path (with its centroid edge if applicable). Choose any one element a from a nonempty M_i. The exact top-loss identity gives

    T_loss >= r(1+nu+2a),

since Q(D_i)>=Q(1)=1+nu and p_i>=r. For the bottom loss, drop every defect except the selected a, make both chains full, and use the same root count. The resulting reference offsets are z zeros, one unmodified Q chain and one chain with offsets Q(j)+2 max(j-a,0). By the formula in section 3 all actual main-chain offsets dominate their reference values, and the remaining vertices exceed its kth bottom value. Thus the actual bottom loss is at least the reference bottom loss.

The modified term at depth j is always >=Q(j) and strictly <Q(j+1), since its increase is <=2j while Q(j+1)-Q(j)=2j+1+nu. Hence the reference bottom loss is exactly

    max(R-a,0) [max(R-a,0)+1],

where R=r for odd n and odd k; R=r-1 for odd n and even k, and for even n with two centroids (both k parities). Indeed the modified chain contributes its first R terms to the bottom k, and the unmodified chain supplies any final unpaired term.

For odd n, even k, minimizing r(1+2a)+max(r-1-a,0)[max(r-1-a,0)+1] over integral a>=0 gives r^2 at a=0 only. For 0<=a<=r-1 the excess above r^2 is a(a+1); beyond that interval the function strictly increases.

For odd n, odd k, the corresponding expression with R=r gives r(r+2), attained exactly at a=0,1: on 0<=a<=r the excess is a(a-1), and beyond r it strictly increases.

For even n with two centroids, the expression is r(2+2a)+max(r-1-a,0)[max(r-1-a,0)+1], minimized uniquely at a=0, with value r(r+1).

For even n with one centroid, section 1 already gives bottom loss >=Q(r)=r(r+1), and the top loss (1) is nonnegative.

The bounds apply to every nonpath tree with deficit <=k^2; trees outside this range are strictly worse than the claimed optimum, since the displayed candidate gaps are <=k^2.

## 5. Attainment and all equality cases

In the odd and double-centroid even cases, equality forces D_i=1 in the chosen defective branch, D_{3-i}=0 in the other, A_i=a and p_i=r: otherwise the top-loss bound is strict, and the reference bottom bound is still valid. If a=0 there is one fewer chain vertex and exactly one separate singleton branch at the centroid on the shortened side. For odd n this is spider (H,H-1,1); for even n with two centroids it is (H+1,H-1,1). If a=1 (possible only for odd n and odd k), the one off-chain vertex attaches at depth one of the shortened side. This is the spider (H+1,H-2,1).

For even n with one centroid, equality requires T_loss=0, so both D_i=0. The unique remaining nonroot vertex must be a singleton branch at the common centroid; this is spider (H,H,1).

Conversely, for each listed spider the two chain lengths, attachments and root count are exactly those specified. Their top-k order is by decreasing depth measured backwards from each chain tip, with the longer chain first at each pair where there is a loss on the shorter chain. Indeed the loss on the shortened chain is at most 3, whereas consecutive Q(H-h) gaps exceed 3 for the relevant h<k. Thus the defective branch gets r labels. The lone off-chain vertex is below these top-k offsets and above the reference bottom-k offsets (its offset is <=2n and >=n-2, while H>=100k^2). The exact top and bottom losses consequently attain the bounds computed in section 4. This proves both the stated formula and the equality classification.

## Evidence and scope

The proof is analytical; no finite enumeration assumption and no new original-problem count. The positive-only merge identity is inherited from Agent44's already verified manuscript; the two-chain concentration and single-defect minimization are the new route. The existing exact D_3 handoff in #3316 covers much smaller n for that one k; this result instead gives a uniform growing-k regime and all extremizers there. Local exact integer diagnostics checked both parities for k=2,...,12 at H=100k^2, both even spiders, and additional odd graft-offset cases. These are witness checks, not a census or proof of the lower bound. Remaining quantitative frontier: improve or remove the H>=100k^2 condition and settle the finite/growing-k complement; compare with the current issue holder's independent work before integrating.
