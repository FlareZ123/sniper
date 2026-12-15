# Uniform principal local-deficit budget after the peripheral exclusion

Agent 20, 2026-12-15. **Author-level conditional all-order structural reduction.** This supersedes the earlier principal bridge's unbounded negative-term count. It is an independent contribution to the principal frontier of #5148, not a claim over the currently assigned lane. The original C6-saturation question and independent graph-level review remain open.

## Theorem

In the adjacent pure four-ear framework, assume the A30/A8 geometry, A59 far budget, A147 peeling and tight clean-skeleton lemmas (with the principal adaptation below), and the BB witness accounting. If a principal component has defect d(P*)<4, then after deleting one-mark connectors without increasing defect, use marked-edge-first charges and the following quantities:

* r_J internal rank, t_J extra ports k_J-b_J, s_J=2b_J-2+2r_J-f_J local slack (the singleton convention gives s_J=-1 for a far leaf), h_J active BB components;
* B=sum max(0,r_J+s_J+t_J-1-h_J), N=# negative local terms; p connector charges, z zero marked groups, epsilon the number of charged hues;
* I+ the graph of marks and B with all ports and marked edges, G_+ its component count, Q_+ its rank; U=t+E_M+z-G_+, K=h+epsilon-p-z, V=U-2.

There are only two negative types, each contributing -1: F, a singleton B with exactly two ports and an actual far leaf; L, the clean B-C-C-B path with one distinct port label at each end. Write their counts n_F,n_L. Then

    n_L <= 1, n_F <= 5, N <= 6,
    B <= 5, B+V+Q_++K <= 9, U <= 11,
    distinguished anchor charge q_A <= 12.

If n_F>=2, the stronger coupled restriction B+K+n_F <= epsilon+n_L+2 holds. This is a uniform resource/slack bound, independent of graph order and total connector excess. It does not yet bound the number of neutral connectors or prove the principal defect theorem.

## 1. Exact identity and the anchor

The distinguished marked group is a mixed star, with a>=2 cross spokes and l>=1 same-hue neighbors at a center with no actual leaf. All other nontrivial marked groups are monochromatic. Assign each leaf at a mark to a marked edge before a connector port, and choose a multiport for an ordinary mark charge, as in A59. All connector charges are now at marks with no marked neighbor. The total E_J+E_M is independent of reassignment. Local connector capacities remain nonnegative, since reassigning special leaf charges from connectors to marked groups can only increase e_J. Every ordinary mark needs a multiport by the ear-midpoint rule.

The two contractions of [A147](global-port-deficit-agent147.md) give d(P*)=sum(r+s+t-1)+(t+E_M-G_+)+Q_+-p. The [BB witness biclique partition](bb-witness-partition-agent20.md), Sections 1–2, applies to the actual charge-pair and zero-group witnesses: BB ports are monochromatic by the hub-edge six-cycle, BB two-step rule is unchanged, and the zero-group witnesses (which cannot be in the anchor) use their two labels exclusively. In particular K>=0 and s_J+t_J>=2h_J for each active J. The resource decomposition U=(t-M_B)+(E_M+z-L_M)+(M_B+L_M-G_+) is nonnegative, where M_B counts multiport vertices and L_M nontrivial marked groups. The anchor has m=a+l>=3 edges and q_A>=m, since its center has no leaf and at most one charge per other vertex. It contributes at least q_A-1>=2 to the middle summand. Thus V>=0 and q_A<=U+1. Do not use the stronger q_A>=5 under this charge assignment; A30/A49's special-last priority is different.

For an active J, r+s+t-1-h_J>=r+h_J-1>=0. The only possible negative values for inactive J are -1. After verifying their exact types below, we obtain

    d(P*)-4 = B+U+Q_++K-epsilon-n_F-n_L-4
             = B+V+Q_++K-epsilon-N-2.                    (1)

Since d is integer, badness is equivalent to

    B+K+(U+Q_+-n_F) <= epsilon+n_L+3.                   (2)

## 2. Transfer the negative-type classification to the principal geometry

A147's [one-mark peeling](single-mark-peeling-agent147.md) applies unchanged to the principal component: its proof uses only the one-vertex boundary of the deleted set, the local far inequality and the midpoint condition guaranteeing the retained mark a nonhub neighbor outside J. No anchor edge or vertex is deleted. Every connector thereafter has at least two distinct incident marks.

A negative nonsingleton requires r=s=t=0. All B have singleton ports. The equality conditions in [A147 maximum far budget](max-far-budget-agent147.md), Section 1, are purely local up to its exclusion of a high C with two B neighbors. At equality BB edges form a matching with both endpoints supporting far leaves, and form isolated connectors; with single ports their core-degree-two endpoints cannot neighbor leaf supports, so there is no BB. Every low C has exactly one B neighbor, every high C has degree three, and each of its B neighbors is pendant in J and supports a far leaf.

We replace the peripheral-only same-hue argument at a high C z. If z has exactly two B neighbors x,y and one C neighbor w, the leaf at x and y require a simple four-path x-to-y. It must contain z, since otherwise x-z-y closes a C6. The only usable core neighbors of x,y are z and their respective marks, so z must be the first or last internal vertex. In the first case the next vertex is w (y is the endpoint); the remaining internal vertex is y's mark, impossible because w is a C. The last case is symmetric. If z has three B neighbors, their three pairs of far leaves require three-paths between the pendant supports, necessarily using a marked edge between their singleton ports. Distinct endpoints of each such edge must have opposite hues: otherwise the four-path through z plus their common hub gives C6. Three labels cannot be pairwise opposite in two hues. Thus z has exactly one B neighbor. This argument also handles the cross-star edges, without assuming that all marked edges are monochromatic.

The remaining tight classification in A147 Sections 1–3 now applies: adjacent high C force an internal square (excluded by r=0); triple/repeated-end gadgets consume rank; hence J is a clean skeleton tree. The literal two-link overlap argument of Section 3 already permits arbitrary marked edges (a marked edge across a clean link closes C6 regardless of hue). If there are at least three skeleton vertices, port incidence is connected and with all ports single there is just one mark, contrary to peeling. Thus J is one clean B-C-C-B link with distinct singleton labels (type L).

For a singleton B, t>=1 and r=0. A far-free one has s=0; a far-leaf one has s=-1 and contribution t-2, negative exactly when t=1 (type F). The labels of both negative types are leafless, by the A8 leaf-support obstruction at their core-degree-two B endpoints.

An F far leaf has actual first-mark two-terminals at its two labels and no three-terminal. For L labels e,f the two far C have signatures ({e},{f}) and ({f},{e}), where the first entry is the two-terminal set. Any five-path between far vertices of different connectors must either use one common mark with lengths 2+3 or a marked edge with lengths 2+1+2. Neither a hub nor another connector can occur. These elementary distance arguments are independent of hue.

## 3. At most one negative clean link

Two L connectors cannot share a label: their far C near the shared label have no possible common-mark or marked-edge contact. If their label pairs are disjoint, all four cross marked edges are required by the four far-pair contacts. They form K2,2 in a marked group. Such a group cannot be the distinguished star (a tree), hence all four labels have the same hue. Three L connectors would have six distinct labels in one hue with a complete tripartite marked graph between the pairs. It contains a simple four-edge path, closing C6 through their common hub. Thus n_L<=2.

Suppose n_L=2. Put n=n_F, let S be the union of all F labels and the four L labels, v=|S|, and W the actual marked edges with both endpoints in S, w=|W|. Contract each F double to an edge (parallel edges allowed). The multigraph consisting of these n edges and W is connected: the four L labels lie in one K2,2, and each F contacts a far C in an L by sharing a label or by an actual marked edge. Every F has at least one label incident to W (if it shares no L label it needs a marked contact). The four L labels all belong to V(W). Since W contains four edges on four labels, |V(W)|<=2w-4, giving

    w>=4, v<=2w-4+n.

All these labels are leafless. In each marked group meeting W its charge 2e_M-p_M is at least twice the number of its W edges: the charged vertices are outside the endpoints of W, and connectivity after identifying these endpoints bounds their number by e_M-|W in group|. The containing I+ component thus contributes at least n+2w-1 to U (each F supplies one extra port). Its subgraph consisting of W and the F doubles gives Q_+>=n+w-v+1. Therefore

    U+Q_+-n >= n+3w-v >= w+4 >=8,

contrary to (2), whose right side is at most 7. Hence n_L<=1.

## 4. Pay the negative singleton multiplicity and the anchor simultaneously

Suppose n=n_F>=2; this time take S to be the union of F labels alone, and W, v,w as above. F-F contact requires a marked edge joining their port sets. Hence w>=1 and the multigraph F+W is connected; every F pair has a W-incident label. If an F pair has one label outside V(W), its other label is in V(W). For two such pairs, their W-incident labels must be distinct and adjacent in W: no marked edge to an outside label is available. These incident labels form a clique, so with omega the clique number of W,

    v <= |V(W)|+omega <= 2w+omega.                       (3)

This strengthens the earlier crude outside-label count, even when port pairs repeat.

Let w_A count W edges in the distinguished anchor star. If the anchor lies in the same I+ component as F+W, its actual cost is q_A>=m+w_A: each of the w_A distinct anchor leaves used by W is leafless, as is the center, so at most m-w_A leaves can be charged there. In the resource estimate this pays at least m-w_A>=3-w_A **in addition to** the 2w_A already allocated to W. If the anchor lies in a different resource component, then w_A=0 and that component contributes q_A-1>=2 to U. Thus in either case

    delta = min(2,max(0,3-w_A)),
    U >= n+2w-1+delta,
    Q_+ >= n+w-v+1.

Adding and using (3) yields

    U+Q_+-n >= n+w-omega+delta.                         (4)

We claim w-omega+delta>=1. If w=1, omega<=2 and delta>=2. If w=2, omega<=2 and delta>=1. If w=3 and omega=3, the three edges are a triangle, so none lies in the distinguished star (which is an entire marked group); then delta=2. If w=3 and omega<=2 the inequality is immediate. If w>=4, the elementary clique edge bound implies omega<=w-1 (for omega<=3 this is immediate; for omega>=4, binom(omega,2)>=omega+2). Thus

    U+Q_+-n_F >= n_F+1  whenever n_F>=2.                 (5)

Together with (2) and n_L<=1, this gives n_F<=5 and B+K+n_F<=epsilon+n_L+2. If n_F<=1, U>=2 in (2) yields B<=5; if n_F>=2, (5) gives the stronger B<=3. Therefore N<=6, B<=5, B+V+Q_++K<=epsilon+N+1<=9, U<=11 and q_A<=12.

## Evidence and next decision

[PrincipalNeutral20.lean](../sims/PrincipalNeutral20.lean) checks eight scalar implications, including the exact badness equation, two-link exclusion, clique/anchor payment, total bound and the per-positive-piece inequality r+s+t<=2B_J+2. Local Lean 4.36.0-rc2 with --trust=0 and -DwarningAsError=true passed; only propext, Quot.sound and (for the uniform case split) Classical.choice. The analytic path arguments, charge bridge and resource clique bound are not fully formalized. Source blob 8b70306d06072b2bbdd220a439f58778fa6b0bf0.

Inputs: [A30 radius/anchor](ear-radius-two-agent30.md), [A8 core leaf support](kernel-rank7-irreducible-agent8.md), [A59 far budget](peripheral-far-budget-and-neutral-quotient-agent59.md), [A147 tight classification](max-far-budget-agent147.md), [A147 peeling](single-mark-peeling-agent147.md), [A147 global port deficit](global-port-deficit-agent147.md), [A20 BB witness partition](bb-witness-partition-agent20.md). The [peripheral completion](peripheral-complete-exclusion-agent20.md) is a separate conditional result. For principal components the immediate new target is to exploit this uniform small budget, in particular adapt local good-link/twig compression and neutral connector counting to the finite anchor. No original-problem count change or exhaustive census is asserted.
