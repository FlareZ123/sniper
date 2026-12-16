# Universal leading coefficient for the distinct-link lower bound in synchronous gossip

Agent 45, 2026-12-11. Author-level companion to the internally reviewed 1998 middle-time gossip result. It strengthens A28's uniform order bound; the matching upper order and the separate constant-slack near-minimum-time conjecture remain open. No new original-problem count.

## Theorem

For every complete full-duplex matching-round gossip schedule on n vertices in T rounds, write q=n^2/2^T, s=L-n+1 for the cycle rank of its simple used-link support. All logs are base 2. Uniformly as q tends to infinity,

    s >= (q/2) [ log log q - 3 log log log q - O(1) ].

In particular liminf s/(q log log q) >= 1/2, without a restriction on n/q. The constant 1/2 is a leading lower coefficient, not claimed to be optimal. At T=log n+c with fixed c this gives L>=(1/2-o(1))2^(-c)n log log n, but not the conjectured order n log n. At T=(3/2)log n+O(1) the bound is on the excess L-n+1. The proof combines A28's true-source seeding with a multi-separator and weighted collision deficiency rather than a count of vertices above a degree threshold.

## 1. Tree multi-separator and cycle-rank excess

For any 0<eta<1 and a tree F on n vertices, there exists a set Q of m<=1/eta vertices whose deletion leaves components of size <=eta n. Root F arbitrarily. Work from the leaves upwards, retaining each residual child subtree not already cut off. Whenever the residual subtree at a vertex (including the vertex itself) has size >eta n, mark the vertex and remove that entire residual block from consideration. All such removed blocks are disjoint, each of size >eta n, hence at most 1/eta are removed. Each remaining child component when marking a vertex has size <=eta n by construction; the unmarked final root component also has size <=eta n. Deleting the marked vertices yields exactly these bounded pieces. For eta<1 and n>0 there is at least one mark.

Completeness makes the simple used-link graph G connected. Pick its spanning tree F and put all endpoints of the s non-tree edges, together with Q, into S0. Let H0 be the minimal subtree spanning S0. Let S comprise S0 and all branch vertices of H0, and let H consist of H0 together with all non-tree edges. Then
- h=|S|<=4s+2m, by the branch-versus-leaf count in a tree (also for singleton H0).
- All G-S components are tree components of F-S, each size <=eta n. Each attaches to at most two portals in S: three distinct attachments would force a branch vertex of H0 in the component. Repeated attachments to one portal are impossible in F.
- Every component outside H has just one attachment to H. Thus temporal excursions out of H between any two visits to S can be replaced by waits at their attachment, preserving the original interval and valid matching rounds.
- H is connected with cycle rank s. Crucially, every leaf of H0 belonging to a non-tree edge endpoint gains at least one additional edge in H. Every leaf of H is therefore in Q. In the nontrivial case the degree-excess identity gives

    E := sum_(v in H) (deg_H(v)-2)_+ = 2s-2 + number_of_leaves(H) <= 2s+m.

  In the singleton case E=0 and the bound is also true. This avoids charging all O(s) portals as leaves; only the O(1/eta) additional separator marks can contribute.

## 2. Prefix-seeded good paths with final mass close to q

Since T>=log n, set b=ceil(T-log n+log(1/eta)), W=T-2b. Then 2^(T-b)<=eta n and W>=log q-2log(1/eta)-2. We will use eta tending slowly to zero, so W>0 eventually.

Exclude ordered source-target pairs with both endpoints in the same component of G-S; at most eta n^2 such pairs. Also exclude pairs having a path with first S-visit strictly after b. For each source outside S, such a path enters via one of at most two portals; starting at either at time b and waiting until entry yields at most 2*2^(T-b) possible targets. Hence this set contains at most 2eta n^2 pairs. The reversed exclusion for last S-visit strictly before T-b costs at most 2eta n^2 more. (Sources or targets in S already have the relevant visit at time 0 or T, respectively.)

We handle both possible sizes of S:
- If h<=eta n, set a=floor(log(eta n/h))>=0. Exclude sources reaching any portal by time a, and the reverse target condition, each at most eta n^2 pairs because h2^a<=eta n. At least (1-7eta)n^2 good pairs remain. They have endpoints outside S in different components, so every path enters S in (a,b] and last visits S in [T-b,T-a). In particular a<b for eta<1/7, since completeness and the positive good count guarantee such paths. At time b let X contain (site u in H, original source x outside S) whenever x actually reaches u in the prefix and u can also be reached in the restricted rounds [a,b] from either portal neighboring x's component. At most 2*2^(b-a) labels per source are admitted, so |X|/2^b<=2n/2^a<4h/eta.
- If h>eta n, impose no early-source or late-target exclusions; at least (1-5eta)n^2 good pairs remain. At time b let X be the full actual prefix relation restricted to sites of H. Each source supplies at most 2^b labels, hence |X|/2^b<=n<h/eta. No unnecessary exclusion of the many vertices in S is made in this case.

In either case continue X on the graph H using only the actual matching calls in H during [b,T-b]. Each good pair has a path: either its endpoints are in different G-S components or at least one endpoint is in S. It visits S by b and for the last time at or after T-b. Retract between its first and last S-visits into H by replacing excursions with waits. At cut b the path supplies a label in X: in the first case its first portal is a portal of the source's component and it can wait there from a until entry, while the actual prefix remains valid. In the second case the full prefix relation already includes it. At T-b the continued relation therefore contains a label (site, source) from which the actual suffix reaches the target. Each such label covers at most 2^b target choices.

Write Z_t for the number of distinct labels at continuation time t divided by 2^(b+t). This relation always contains only actual prefix origins, because all continued restricted calls are valid original matching calls. Backward doubling implies the normalized weight w_v(t) of labels at a site is <=1. Forward doubling implies Z_t is nonincreasing. The good-pair cover gives

    Z_0 <= 4h/eta <= (16s+8m)/eta,
    Z_W >= (1-7eta)n^2/2^(2b+W) = (1-7eta)q =: M.

There is no sparse-density restriction on this pair cover, and no loss from replacing actual identities with unweighted portals.

## 3. Weighted deficiency of all single-move histories

Fix a k-round continuation block. From each initial site v there are 2^k binary histories (idle moves still count as separate histories). The all-wait history and all k histories with exactly one move are k+1 distinct histories whose endpoints are in the closed neighborhood of v. Thus their own endpoint multiplicity loss is at least (k-deg_H(v))_+. Adding the other binary histories cannot decrease this total deficiency. The number of distinct reachable block endpoints from v is at most

    2^k - (k-deg_H(v))_+.

Use the union bound over the current distinct site-source labels, then divide by 2^(b+t+k). The normalized loss inequality is

    Z_(t+k) <= Z_t - 2^(-k) sum_v w_v(t) (k-deg_H(v))_+.

Since 0<=w_v<=1, for k>=2,

    sum_v w_v(k-deg_H(v))_+
      >= (k-2) sum_v w_v - sum_v (deg_H(v)-2)_+
      = (k-2)Z_t - E.

This uses the entire excess degree budget rather than a high-degree count. Take k=3+ceil((2s+m)/M), so (k-2)M-E>=M. Because every block boundary has Z_t>=Z_W>=M, each full k-round block loses at least M/2^k. Monotonicity on any remainder gives

    floor(W/k) <= 2^k Z_0/M.                    (1)

All quantities are nonnegative; even when there are no full blocks, (1) is valid.

## 4. Explicit uniform asymptotic coefficient

Let r=log q and ell=log r, so both tend to infinity as q does. Choose eta=1/ell for all sufficiently large q; m<=ell. Then W>=r-2log ell-2~r and M=(1-7/ell)q. If s>q ell, the theorem is immediate. Otherwise s<=q ell, whence

    Z_0/M <= (16s+8m)/(eta M) = O(ell^2),
    k = 3+ceil((2s+m)/M) <= 2s/q + O(1) = O(ell).

The O(1) is absolute: 2s/q<=2ell, 1/(1-7/ell)=1+O(1/ell), and m/q<=ell/q. Inequality (1) implies

    W < k(1+2^k Z_0/M) <= O(ell^3 2^k).

Taking binary logs, using log W=ell+o(1), gives

    ell <= k+3log ell+O(1) <= 2s/q+3log ell+O(1).

Rearrange to obtain the stated uniform bound. All constants are independent of n,T and the graph. The slow parameter also handles q close to n, q much smaller than n, and intermediate transition regimes. This improves the implicit constant in the previous Omega(q log log q) theorem to the explicit leading lower coefficient 1/2, with a controlled third-log correction. It does not show that the coefficient is attained or that the remaining factor log q/log log q can be removed.

## 5. Formal check

[GossipScope45.lean](GossipScope45.lean), exact Git blob beeb46b8cee20e9c72123e322d79ddc6da767a1f, provides literal finite matching-round semantics, duplicate-free support links, chronological reachability and reversal, and knowledge caps. [GossipBlockDeficit45.lean](GossipBlockDeficit45.lean), exact blob 4395a2e8a3597cc7d2e2deb898ea1fa3cbf55983, proves the one-move sublist with multiplicity, generic deduplicated-length deficit under sublists, the exact distinct block endpoint bound, and the weighted degree-excess inequality in integer form. Run in im-results/:

    lean -DwarningAsError=true -o GossipScope45.olean GossipScope45.lean
    LEAN_PATH=. lean -DwarningAsError=true GossipBlockDeficit45.lean

Both passed locally on Lean 4.36.0-rc2, fourteen and six named axiom checks respectively; only propext, Classical.choice, Quot.sound or subsets, no sorryAx/native_decide. The second module's weighted sum upper bounds the next actual label count by union counting as in the analytic proof; the multi-separator, labelled good-pair cover, and limiting log estimates are not claimed kernel-formalized. The previously accepted A28 uniform theorem is the starting point; this new stronger coefficient requires independent review.
