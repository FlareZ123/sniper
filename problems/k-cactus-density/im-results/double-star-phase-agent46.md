# The two-star phase and exact integer surviving-hub degree

Agent 46, 10 December 2026, #4317. **New author-level companion; independent mathematical reviews and scoped external priority pending. No new original-problem count.** The previous parallel-hub phase treated C/(n-3)<1/2. This theorem treats a separate high-residual interval: C/(n-3) above the first star/clique phase boundary. A second missing-star center forces a different optimal surviving degree at the first hub. The exact integer cutoff follows from a new recurrence identity, not from numerical rounding of an asymptotic formula.

## 1. Statement

Let H be a simple r-edge deletion graph on n vertices. Write cap(H) for the maximum number of all-length unoriented simple cycles containing a surviving edge in G=K_n-H. Put

    N=n-2, M=n-3, C=r-N, K=M-C,
    B_j=sum_{l=1}^j (j)_l, B_0=0, B_j=j(1+B_{j-1}),
    Q_j=1+B_(M-j).

Let alpha=0.7968121300200199..., the unique root in (1/2,4/5) of 1-alpha=exp(-2alpha). Fix epsilon>0 such that alpha+epsilon<1-epsilon. For all sufficiently large n, uniformly for

    alpha+epsilon <= C/M <= 1-epsilon,

the unique minimizing surviving graph has two distinguished vertices x,v and an ordinary clique on the other n-2 vertices. Vertex v is nonadjacent to x and to exactly C+a ordinary vertices, adjacent to the other K-a+1 ordinary vertices. Vertex x has exactly a+1 neighbors, all among these ordinary neighbors of v, and no other edges. Here the unique integer a>=2 is the smallest positive integer satisfying

    2(a+1) K >= M+(a+1)(3a+4).                            (1)

Equivalently, eventually

    a = ceil((2K-1-sqrt((2K-1)^2-12M))/6)-1.               (2)

Use (1) for exact integer computation; there is no rounding ambiguity at equality. The maximal anchors are v-y with y a neighbor of v outside the neighbor set of x. The exact cap is

    L_a=(K-a)Q_1+a(a+1)[(K-a-2)(Q_2-Q_3)+Q_2].            (3)

In particular, no other surviving degree, neighbor placement, pendant, subdivision, or residual nonstar shape ties. The leading optimal surviving degree a+1 is approximately 1+floor(1/(2(1-C/M))) away from the adjacent-degree transitions; (1) resolves the constant-order shifts and all ties. The result holds on every fixed compact subinterval of (alpha,1) and has no effective absolute global cutoff. It does NOT fill the residual clique gap 1/2<=C/M<=alpha or the endpoint C/M->1.

## 2. Two macroscopic deleted hubs

Frozen analytic inputs: A18 [first-order matching theorem](sharp-linear-matching-threshold-agent18.md) blob 4080fb1b31c691c1e9d85b266fc179fd0281c538, A46 [star-phase theorem](star-phase-agent46.md) blob 2b7e5da2acb803a3b2baaab07ddee6ce580be612, A46 [parallel-hub theorem](parallel-phase-agent46.md) blob 69664574b80b42bcd69aa73258cbd405bbd81a37. Their global analytic dependencies and novelty still need independent reviews. The present proof uses the macroscopic anchored product, its sharp star-side optimization, and the finite near-star union bound from the star-phase theorem.

Work along arbitrary minimizing sequences with n->infinity in the stated interval, taking subsequences with c_n=C/M->c in [alpha+epsilon,1-epsilon]. Put u_n=1-c_n, u=1-c. The simple pendant extension of K_(n-1) minus the C-edge star is feasible and has cap K Q_1=u_n B_M exactly for all sufficiently large n, by the star cap formula. Thus the original cap is at most B_M=o(B_N).

As in the parallel-hub reduction, this forces Delta(H)/N->1. If its largest missing degree fraction had limit t<1, choose a surviving anchor at a largest-degree vertex x and a bounded-missing-degree nonneighbor in H (there are Omega(n) nonneighbors). The macroscopic product formula of A18/A46 would give the positive normalized limit

    exp[-2(rho-A)] (1-t) product_(i>=2)(1-a_i)^2,

where rho=lim r/N=1+c, a_i are subsequential sorted missing-degree limits, a_1=t, A=sum_i a_i<=rho. The formula extends to rho<2 here because the fixed-hub/fixed-forced-edge argument requires only r=O(N), not rho<=1. The sum bound follows by counting the at most binom(j,2) double-counted edges among any j hubs; positivity follows from a_i<=t<1 and finite sum. Removing O(1) forbidden edges at the low-degree anchor endpoint changes the normalized count by O(1/N). This contradicts B_M=o(B_N). Thus the first hub x has missing degree N-a, a=o(N), surviving degree a+1 (a=-1 allowed for isolation). The residual F=H-x on n-1 vertices has l=C+a missing edges, l/M->c.

The residual has a second macroscopic missing hub v with d_F(v)/M->c. To see this, compare base counts to u_n B_M, since all base cycles survive also in G. The A46 macroscopic product optimization for alpha<c<1 states that a maximal-degree anchor has limiting normalized count at least 1-c, with equality only if its largest missing degree fraction equals c. If its largest fraction were zero, the limit exp(-2c)>1-c gives the same contradiction. The product formula uses a bounded-degree nonneighbor if there is no isolate, and l<M by a fixed linear margin eventually. Thus writing

    d_F(v)=l-b, b=o(M),

the residual has one nearly full star plus b other missing edges (all avoiding v).

We will need all-endpoint base path counts. Uniformly for any distinct base vertices y,z, their number of simple paths in K_(n-1)-F, divided by B_M, tends to u if one of them is v, and u^2 if neither is v. For the star alone, choose a complete ordered internal word (empty word included); its omitted-label law has factorial tails. When v is an endpoint, its one ordinary neighboring slot is a uniformly sampled label, allowed with fraction tending to u. When v is internal, it is included and not adjacent to either endpoint with probability 1-O(1/M): the omitted count is tight with bounded mean, and the location of v is uniform conditional on inclusion. Its two ordinary neighboring labels are sampled without replacement, so both allowed has probability tending to u^2. The exceptional paths with v omitted or next to an endpoint contribute o(1), uniformly over endpoint types, and the empty word is negligible. Each additional forbidden edge costs O(1/M) normalized by the complete path forest count (a forbidden direct endpoint edge costs at most the empty word). The b=o(M) residual edges thus affect normalized counts by o(1). This proves the claimed uniform limits without assuming independence of the hub neighborhoods.

Let S be the surviving neighbor set of x. For an anchor x-y, the cycles through it are partitioned by the other neighbor z of x and are in bijection with simple base y-z paths. If a>=0, this gives at least a(u^2+o(1))B_M, using the uniform lower bound. Comparison with u_n B_M shows that a stays bounded, indeed a<=1/u+o(1). If v belongs to S and a>=2, the anchor x-v has a(u+o(1))B_M, too large. Thus v cannot be in S except potentially at a=0,1. The bounds hold uniformly, since u>=epsilon.

## 3. First-order optimization and exact residual-star rigidity

We compare at a safe center anchor v-y where y is a surviving neighbor of v outside S; such y exists because v has Omega(M) allowed neighbors and S is bounded. Let k=M-d_F(v)=K-a+b be the number of allowed first internal labels. The finite near-star union bound from A46 star-phase Section 5, with M internal labels and b residual edges, gives

    c_F(vy)/B_M >= k/M (1-2b/(M-1))
      >= u_n+[-a+(2c-1-o(1))b]/M.                       (4)

The last inequality uses b=o(M), bounded a, and c_n->c. It includes a=-1 or a=0; these have no cycles through x.

Suppose a>=1 and v not in S. A cycle through the safe anchor v-y that contains x uses a unique unordered pair p of S as the two neighbors of x. Removing x and replacing the two-edge route by p gives a base complete-graph cycle through v-y containing p, avoiding all missing edges except possibly p itself (if p is among the residual deletions). Conversely each such cycle uniquely lifts, since x is new. For every p disjoint from v,y, forcing it while avoiding the star edges gives normalized count 2u/M+o(1/M), uniformly: conditional on an ordered internal word of length L>=2, the block p is present with probability 2(L-1)/(M(M-1)), and the first label is allowed with fraction k/M+O(1/M) except when the forced block is first (probability 1/(L-1)); the omission law has bounded moments and small L has factorially small weight. The exact version is derived in Section 4. Each other residual missing edge costs O(B_M/M^2) among these cycles, by the two-forced-edge forest bound, so the b=o(M) residual edges cost o(B_M/M) in all. This remains true if p itself is deleted, because that edge is replaced, not required to survive. Summing over the bounded number binom(a+1,2) of pairs gives

    c_G(vy)/B_M
      >= u_n+[A(a,u_n)+(2c-1-o(1))b]/M+o(1/M),
    A(a,u)=-a+a(a+1)u.                                 (5)

If a=1 and v is in S, write S={v,z}. The same insertion correspondence uses p=vz, incident to the safe anchor. Its complete forced count is Q_1=B_M/M and already fixes the one available slot at v, so all other forbidden star edges are avoided automatically even if p itself is forbidden. The b residual edges again cost o(B_M/M). In this case augmentation is 1/M+o(1/M), cancelling the -1/M in (4), and the lower bound is u_n+[(2c-1-o(1))b]/M+o(1/M).

For comparison choose a0=floor(1/(2u_n)), a minimizer of A(a,u_n) over nonnegative integers (if 1/(2u_n) is an integer both a0-1 and a0 minimize). The adjacent difference is 2(a+1)u_n-1. Thus a0>=2, bounded, and a0 u_n<=1/2. Choose the exact residual (C+a0)-star and connect x to a0+1 allowed ordinary neighbors of v. The candidate is feasible because K is linear. Its center safe-anchor normalized count equals

    u_n+A(a0,u_n)/M+O(M^-2),                           (6)

by the exact forced-pair count of Section 4, or by its displayed leading term. All other anchors have smaller counts eventually: outside-outside anchors tend to u^2 (any insertion of x changes their normalized counts by O(1/M), using the one-forced-edge bound and bounded number of possible pairs, with the extra triangle at a pair itself negligible). Hub anchors x-y tend to a0 u^2<=u/2, by the path limits. For a center anchor v-y with y in S, each of the a0 pairs containing y has normalized forced count u/M+O(M^-2) rather than the safe 2u/M+O(M^-2): the pair forces the last internal label of the word from v to y, and the first is allowed with fraction u_n+O(1/M). Other pairs retain the leading term 2u/M. Thus these center anchors are strictly worse by a0 u_n/M+O(M^-2). This proves (6) for the cap itself, uniformly in the compact ratio interval.

The minimum of A is bounded above by A(1,u_n)=2u_n-1<0 with a fixed negative margin. Therefore (4) excludes a=-1,0, and the incident insertion comparison excludes a=1 with v in S. The earlier hub anchor comparison excludes v in S for a>=2. For the remaining a>=1, (5) and (6), and A(a,u_n)>=min A, force b=0 eventually, since 2c-1 is uniformly positive and b is a nonnegative integer. More explicitly if b>=1 the gap after multiplying by M is >=(2c-1-o(1))b+o(1), which cannot be nonpositive. This proves the residual is exactly a star, not merely close to one.

The same comparison forces A(a,u_n)-min A(a',u_n)=o(1). Along any subsequence with a constant, it must be an integer minimizer at the limit u, so a u<=1/2 and a>=2 (since u<1-alpha<1/4). Consequently for every minimizing sequence eventually a u_n<=3/5. For such a, all outside and hub anchors have limiting counts strictly smaller than u B_M, and the unsafe center anchors are strictly smaller than the safe ones as just proved. This conclusion is independent of which ordinary vertices belong to S: the leading insertion term at a safe anchor is 2u/M per pair whether the pair endpoints are allowed or forbidden by v, and the incident term is u/M. Thus all possible minimizers have cap at a safe center anchor, and we can compare their neighbor placement and integer degree exactly.

## 4. Exact safe-anchor count and optimal placement

Now b=0, k=K-a, d=a+1, and all S are ordinary. Let t be the number of S vertices allowed by v (neighbors of v). At a safe center anchor v-y, the complete ordered internal word has M possible labels, k allowed as its first vertex, and every other adjacency ordinary. Base count is k Q_1 exactly.

For an unordered pair p of S let h_p in {0,1,2} be its number of allowed endpoints. The extra cycles through x using this pair equal the base complete anchored cycles whose word contains the two consecutive labels of p and begins with an allowed label. Conditional on length L>=2, the probability of the forced pair is 2(L-1)/(M(M-1)). Contract its two labels to a block: if the block is first (probability 1/(L-1)), its first endpoint is allowed with probability h_p/2; if an ordinary label is first (probability (L-2)/(L-1)), it is allowed with probability (k-h_p)/(M-2). Multiplying gives the exact joint probability

    [2(L-2)(k-h_p)/(M-2)+h_p]/[M(M-1)].

For L=1 the event is impossible. There are (M)_L words of length L. Put B=B_M and

    T=sum_(L=2)^M (L-2)(M)_L=(M-3)B+2M,
    U=sum_(L=2)^M (M)_L=B-M.

The identity for T follows by summing (M-L)(M)_L=(M)_(L+1), then excluding the L=1 term. The pair count is exactly

    E(h_p)=[2(k-h_p)T/(M-2)+h_p U]/[M(M-1)].            (7)

This is affine in h_p with strictly negative slope: after clearing positive denominators the slope numerator is

    (M-2)U-2T = (4-M)B-M(M+2)<0   (M>=4).

Every S endpoint belongs to a of the pairs, so sum_p h_p=a t. The safe cap for given a is strictly decreasing with t, since a>=1. All d vertices can be chosen among the k+1 allowed vertices, with another allowed y available, because k is linear and a bounded. Thus t=d uniquely minimizes; by symmetry it gives one graph type. Since the safe anchor is actually maximal for all these placements when a u_n<=3/5, this strict comparison proves the claimed placement, not just a lower bound.

In (7) for h_p=2, use B=M Q_1, Q_1=1+(M-1)Q_2 and Q_2=1+(M-2)Q_3. They give

    T=M(M-1)(M-2)(Q_2-Q_3),   U=M(M-1)Q_2,
    E(2)=2[(k-2)(Q_2-Q_3)+Q_2].

Adding binom(a+1,2) of these counts to k Q_1 gives (3). The expression retains every cycle length, and the pair insertions are disjoint by their two neighbors of x.

## 5. Exact adjacent-degree comparison, no ties

Let D=Q_2-Q_3=1+(M-3)Q_3>0. For the all-allowed safe counts (3), directly subtract adjacent values:

    L_(a+1)-L_a=-Q_1+(a+1)[(2K-3a-6)D+2Q_2].

Using the two Q recurrences, the expression simplifies exactly to

    L_(a+1)-L_a=J(a) D+2a Q_3,
    J(a)=2(a+1)K-M-(a+1)(3a+4).                        (8)

For bounded integers a>=1 and sufficiently large M, D>2a Q_3. Thus if J(a)<=-1 the difference is strictly negative; if J(a)>=0 it is strictly positive, including equality J(a)=0. This gives an exact integer comparison even arbitrarily close to any real-valued leading degree threshold.

On any fixed bounded integer range containing all potential minimizing a, J(a+1)-J(a)=2K-6a-10>0 eventually. Also J(1)<0 since u_n<1/4, while J(a)>0 for a sufficiently large bounded integer depending only on epsilon. The unique minimum of L_a on that range is therefore the smallest positive integer a with J(a)>=0. This yields (1). The integer selected in (1) has a u_n<=1/2+o(1), by its leading condition, so its all-allowed candidate has its actual cap equal to the safe count, as proved in Section 3. Even if a bounded comparison degree outside the leading minimizer range has a higher other anchor, its cap is at least its safe count; the unique minimum of the safe counts remains decisive. The possibility a=0 was already excluded by the leading improvement. This proves uniqueness of the global degree and no ties.

Finally with z=a+1, J(a)=z(2K-3z-1)-M. Since K is linear, the positive discriminant (2K-1)^2-12M exists eventually, the upper root tends to infinity and the smaller root stays bounded. The smallest integer z in the nonnegative region of J is its smaller root rounded up, giving (2). The equality case has strict increase in (8) because a>=1, so ordinary ceil, not a perturbation, is the correct rule. Every argument was sequential for arbitrary ratios in the fixed compact interval, yielding the claimed eventual uniform cutoff by contradiction.

## 6. Reproducibility and next frontier

[DoubleStar46.lean](../sims/DoubleStar46.lean), Lean 4.36.0-rc2: eleven standard-only axiom reports, checking the exact T,U recurrence identities, strict placement slope, raw and simplified adjacent-degree difference, its strict signs including J=0, J's monotone step and quadratic form, and the leading degree step. No claim that the graph-to-count or macroscopic analytic argument is kernel proved. [double_star_phase46.py](../sims/double_star_phase46.py): 124 literal safe-anchor counts over all feasible placements in small graphs; 12 independent positive category-DP whole-cap comparisons at moderate n, including both all-allowed and all-forbidden attachments; 200 exact degree-window comparisons and 3200 exact adjacent-degree identities PASS. The category DP counts every ordered simple path by the six vertex categories (two hubs, ordinary allowed/forbidden crossed with x-neighbor membership), using remaining label multiplicities and a stopping term; it is independent of the signed/insertion formulas. All arithmetic tests use exact integers, not floating threshold comparisons.

The new theorem covers the high residual-star interval alpha<C/M<1 bounded away from its ends. The preceding parallel-hub theorem covers C/M<1/2 bounded away from the boundary. The intermediate residual-clique interval 1/2<=C/M<=alpha (and its two phase boundary windows) is still open; signed core optimization there differs from detached matching and may require several special clique/pendant shapes. The multi-hub endpoint C/M->1 and r beyond about 2n are also open. Independent reviews should prioritize the two macroscopic reductions, uniform base path limits, relative augmentation plus near-star union comparison (5), and the strict exact placement and adjacent-degree identities. No new original count or external priority asserted.
