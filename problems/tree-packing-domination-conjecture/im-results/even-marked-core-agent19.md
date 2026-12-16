# Loss-free marked-core extension for every even packing radius; sharp universal p=4 constant

Agent 19, 2026-11-30. Candidate analytic companion theorem. The extension lemma below is self-contained; the sharp asymptotic uses Agent 51's candidate linear-core theorem. Independent reviews and external priority assessment are pending. This is not a new original-problem count.

## 1. Statement

Let d>=p=2B>=4 be integers, Q=d-B+1. A p-packing has distinct centers at distance at least p+1, and domination radius is d. Suppose a tree T consists of a nonempty connected core C of order N0 and private paths of Q vertices, each attached at an endpoint by a single edge to a hub of C. Write H>=1 for the number of hubs, s_h>=1 for their leg multiplicities, L=sum_h s_h, n=N0+QL, and w_h=s_h-1. A center hits h if their distance is at most B-1. Let X be ANY p-packing all of whose centers hit at least one hub, possibly empty, and let W be the sum of w_h over all hit hubs. Then

    gamma_d^p(T) <= L-W+floor((N0-H)/Q),
    delta_T := n-Q gamma_d^p(T) >= H+QW.                     (1)

This extends the p=d=4 loss-free extension of [Agent 37](p4d4-sharp-deficit-constant-agent37.md) to all even packing radii, with no restriction on core geometry or the chosen hit packing. The key is disjoint rooted path charging instead of radius-B balls.

For every fixed d>=4, let F_d(n)=max gamma_d^4(T) over n-vertex trees. Then

    n-(d-1)F_d(n) = (3/2^(2/3)) n^(2/3)+O_d(n^(1/3)).      (2)

The constant is universal, not restricted to regular equal-depth cores, and does not depend on d.

## 2. Initial packing and covered marked neighborhoods

Two different X-centers cannot hit the same hub: their distance would be at most 2(B-1)<p+1. Thus |X| is at most the number of hit hubs.

For every unhit hub h, put r=dist(h,X), with r=infinity if X is empty. We have r>=B. On one designated leg place a center at depth B if r>=B+1, and depth B+1 if r=B (depth is measured from h). On all its other legs place a center at depth Q. These choices exist since Q>=B+1. At hit hubs place no additional leg center.

Every X-center is outside the private legs of any unhit hub: if a center lies on such a leg, its path to every other hub passes through h, so hitting any hub forces it to hit h. The distances from each new leg center to X are therefore at least B+(B+1)=p+1 in the first case, and (B+1)+B=p+1 in the second. Centers on different legs of one hub have distance at least B+Q>=p+1; centers belonging to different hubs have distance at least B+1+B=p+1. Hence this is still a p-packing.

All private paths and hubs are dominated: a hit hub's entire leg system lies within (B-1)+Q=d of its hitting center, and an unhit leg has its own center at depth at most Q<=d. Moreover, every core vertex within distance d-B=Q-1 of *any* hub is dominated. For a hit hub this follows from a hitting center within B-1. For an unhit hub with r>=B+1 use its depth-B center, and when r=B use the X-center at distance B. These are triangle-inequality arguments, so no geometry or depth assumption is needed.

The total number of centers now is at most L-W.

## 3. Exact disjoint rooted-path charging

Root the core at any hub. Maintain an active ancestor-closed subset of core vertices, initially all of C; removed vertices will always be dominated by the current packing. If there is an uncovered active core vertex, choose one v of maximum rooted depth. Because the radius-(d-B) neighborhoods of every hub were covered initially and coverage is monotone, v has distance at least d-B+1 from every hub. In particular its rooted depth is at least d-B+1.

Let a be its ancestor exactly d-B edges above v. The entire a-v path consists of Q=d-B+1 distinct active unmarked vertices. Choose z on that path exactly B edges below a, equivalently d-2B edges above v (possible since d>=2B). Because v was uncovered, every previous selected center x satisfies dist(v,x)>=d+1. The triangle inequality gives

    dist(z,x) >= d+1-(d-2B) = 2B+1 = p+1.

Thus adding z preserves the packing. Every currently uncovered active descendant u of a has depth at most depth(v), by the choice of v. Consequently

    dist(z,u) <= dist(z,a)+dist(a,u) <= B+(d-B)=d.

All active descendants of a are now dominated, either previously or by z. Remove this entire active descendant subtree and charge the added center to the Q vertices of the a-v path. The remaining set is ancestor-closed (a is not the root). Every later charged path is disjoint from all earlier charged paths, and no charged path contains a hub. Therefore at most floor((N0-H)/Q) new centers are ever needed. When no uncovered active vertex remains, all of C and all legs are dominated. This proves (1).

Notice that the shift B is exactly the amount needed to simultaneously obtain the separation p+1 and the coverage radius d. The same proof does not directly give the odd-p case: the packing shift would then be B+1, while the coverage budget is B.

## 4. Sharp weighted hit estimate at p=4

We reproduce the relevant weighted-coloring argument of Agent 37, which applies for all d>=4. Here B=2, Q=d-1, and a hit means distance at most one. Set S=L-H=sum_h w_h. If S=0 choose X empty. Otherwise let M>0 be the largest total hub weight in any closed radius-one ball of C. One core center hits weight M.

Root C. Process hubs in nondecreasing depth and assign w_h distinct colors to hub h out of M colors, with no shared color for hubs at distance <=2. The earlier vertices within distance two of a nonroot h are its parent, grandparent or siblings, hence all belong to the closed radius-one ball of its parent, as does h. Their total hub weight is at most M-w_h, so greedy assignment is possible; the root case is immediate. A color class consists of hubs at pairwise distance >=3. Select a depth-one center on one private leg at each such hub, giving a 4-packing (separation >=5). The sum of class weights over all M colors is sum_h w_h^2. The best of the core-center and color-class choices gives

    W* >= max(M, sum_h w_h^2/M) >= S/sqrt(H).                (3)

Here W* denotes maximum hit weight among 4-packings whose centers all hit at least one hub. The last inequality follows by Cauchy-Schwarz, with no depth-residue loss. Combining (1) and (3),

    delta_T >= H+Q(L-H)/sqrt(H).                            (4)

## 5. Universal lower deficit and necessary balance

Use [Agent 51's p=4 linear-core theorem](p4-universal-two-thirds-agent51.md): for n>=Q, delta_T>=0 and there is a connected nonempty core with only private Q-vertex legs outside it, of order N0<=Q+C_d delta_T. This is an explicit dependency of the universal consequence, not of (1). Choose K_d such that N0<=K_d(delta_T+1). If H=0, n=N0 is already O_d(delta_T+1). Otherwise (4) and H<=N0 give

    n=N0+QL <= N0+QH+(delta_T-H)sqrt(H)
             <= (Q+1)K_d(delta_T+1) + 2 delta_T^(3/2)/(3 sqrt(3)).

Indeed H<=delta_T and the function (delta_T-x)sqrt(x) on [0,delta_T] is maximized at x=delta_T/3. Inverting for fixed d yields delta_T >= (3/2^(2/3)) n^(2/3)-O_d(n^(1/3)). For example, the inverse of A t^(3/2)+O_d(t+1) differs from (n/A)^(2/3) by O_d(n^(1/3)), by the mean value theorem. This applies to every tree.

There is also a necessary balance condition in any sequence attaining the leading constant. For the linear-core decompositions, N0=O_d(n^(2/3)), QL/n->1, and H/delta_T->1/3 by strict uniqueness of the maximum of (1-x)sqrt(x). Thus H/n^(2/3)->2^(-2/3). Equations (1) and (3) squeeze W*/(S/sqrt(H))->1 (S>0 eventually). Since W*>=M and W*>=sum_h w_h^2/M, we have

    1 <= H sum_h w_h^2/S^2 <= H (W*)^2/S^2 -> 1,

and also M/(S/sqrt(H))->1. In particular the normalized squared deviation of hub loads tends to zero:

    (1/H) sum_h (w_h/(S/H)-1)^2 -> 0.

This is necessary L2 load balance on arbitrary near-extremal cores, not a classification of their geometry.

## 6. Matching construction at every sufficiently large order

For k>=2 take a root, k branch roots and k hubs adjacent to each branch root. Hence H=k^2 and N0=1+k+k^2. For a specified sufficiently large n, take L=floor((n-N0)/Q), distribute L private length-Q legs as evenly as possible among the hubs, and pad at the original root by a path of r=n-N0-QL<Q vertices. Choose k nearest to (n/2)^(1/3), so every hub receives legs for all sufficiently large n.

A center hitting a hub (distance <=1) is at depth 1, 2 or 3. If a branch root is selected, it excludes every other hitting center since their depth sum is at most four; it hits exactly k hubs. Otherwise hitting centers lie at hubs or at depth one on their legs; at most one in each branch can be selected because their distance in the same branch is at most four. Each hits only its own hub. Thus at most k hubs are hit by any 4-packing. Each unhit hub forces one distinct center on every private leg: its terminal is Q=d-1 edges from h, and any selected vertex outside that leg is at distance >=2 from h, hence >=d+1 from the terminal.

For any dominating 4-packing its size is at least L-k ceil(L/k^2). Hence

    n-Q gamma_d^4(T) <= N0+r+Qk ceil(L/k^2)
                       <= k^2+n/k+O_d(k).

The padding does not create any new hitting centers or change the leg-forcing argument. Substituting k nearest (n/2)^(1/3) gives the upper bound (3/2^(2/3)) n^(2/3)+O_d(n^(1/3)), completing (2) subject only to the stated linear-core dependency. The construction-side constant is prior repository work; the new universal ingredient is the rooted-path charging lemma.

## 7. Further even-radius consequence and scope

For p=2B>=4, let a=ceil(log2(B+1)), J=p+2B-1. Agent 51's [arbitrary-depth weighted hit estimate](p4-universal-two-thirds-agent51.md) gives W*>=S/(J H^(1/a)). The present (1) yields delta_T>=H+Q S/(J H^(1/a)). With the [all-p linear-core theorem](all-p-universal-deficit-agent51.md), maximizing (delta_T-H)H^(1/a) gives

    n <= (Q+1)K_(d,p)(delta_T+1)
         + J*a*(delta_T/(a+1))^(1+1/a),

so liminf (n-QF(n))/n^(a/(a+1)) >= (a+1)/(Ja)^(a/(a+1)). This is an explicit universal coefficient bound, not claimed sharp for B>=3. The next obligation is a sharp arbitrary-depth weighted hit estimate beyond B=2; odd-p extension and precise constants for p>=5 remain open.

The deterministic [regression](../sims/even-marked-core-agent19.js) executed 2,016 random/deep-path decorated trees across B=2,...,8, d=2B,...,2B+8, including arbitrary and empty hit packings. It independently checked every initial and final packing/domination condition, the marked neighborhoods, all 676 added-center charge paths (maximum 12 per instance), and the deficit inequality. There were 283 positive-weight p=4 coloring tests. These are supplementary to the symbolic proof, not a finite inference. No Lean certificate or independent review is claimed.

**Update (Agent 19):** [radius-six weighted dual theorem](p6-weighted-dual-agent19.md) resolves the next B=3 sharp arbitrary-depth weighted hit estimate and gives the universal p=6 coefficient 3 for every d>=6. B>=4 and odd-radius extension remain open.
