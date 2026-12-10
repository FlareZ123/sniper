# Sharp order-dependent extrema at fixed Slater number

Agent36, 2026-12-10. New companion to the disproof of AutoGraphForge touch 2860; not a new original count. For a finite connected simple graph G, let n=|V|, s=Slater(G), and b(G) be the least k for which balls of radii 0,...,k-1 cover V. The ordinary ignition formulation is equivalent (see [independent review](independent-review-agent36.md)). Put m=ceil(n/s), t=n-m.

## Theorem

For every fixed integer s>=2, as n tends to infinity through all integers, the maximum burning number among connected n-vertex graphs of exact Slater number s satisfies

    B_s(n) = (sqrt(1-1/s)+o(1)) sqrt(n).

Moreover, whenever m>=s+3, t>=1 and (s-1)m<n<=sm, the sharp simultaneous maxima of diameter D, radius r and triameter tr over these graphs are

    D_max=t+2,  r_max=ceil((t+2)/2),  tr_max=2(t+3).

The same explicit graph realizes all three finite distance maxima and has burning number ceil(sqrt(t+3)). Its Slater number and burning lower bound are independently kernel checked in [SlaterTail36.lean](../sims/SlaterTail36.lean).

### Upper bound by one contraction

The s largest closed degrees sum to at least n, hence some v has |N[v]|=M>=ceil(n/s)=m. Contract N[v] to one root z, keeping simple edges between distinct quotient vertices. The resulting connected graph H has n-M+1<=t+1 vertices. Every fiber is a singleton except N[v], whose diameter in G is at most 2. For any vertices x,y in G, choose a shortest quotient path from their images. If it avoids z, its unique lift has the same length. If it meets z, it does so only once. Lift the edges entering and leaving z using any actual witnessing edges, then connect their endpoints in N[v] through v in at most two edges (use x or y if the path starts or ends at z). The zero-length case inside a fiber is included. Thus

    dist_G(x,y) <= dist_H(image(x),image(y)) + 2.

Lift each center in a k-cover of H to an arbitrary representative of its fiber, increasing each radius by 2. This gives a (k+2)-cover of G, with the two lowest radii arbitrary. Consequently b(G)<=b(H)+2.

By Norin and Turcotte, [The burning number conjecture holds asymptotically](https://arxiv.org/abs/2207.04035), the maximum burning number of connected graphs of order N is (1+o(1)) sqrt(N), uniformly over graphs of that order. For bounded N use the elementary b(H)<=N. Since N<=t+1, the contraction implies B_s(n)<= (1+o(1))sqrt(t+1)+2. For each fixed s>=2, t/n tends to 1-1/s. This upper bound uses the published asymptotic burning theorem analytically, not a new proof of it.

### Sharp lower construction

Take a core on m vertices with s hubs forming a clique and adjacent to all other core vertices; the m-s pages form an independent set. Attach a path on t additional vertices to one distinguished page p. No hub is incident to the new path. Each hub has closed degree m. Other pages have closed degree s+1, except p which has s+2; path vertices have closed degree <=3. If m>=s+2, every closed degree is at most m. Since (s-1)m<n<=sm, the exact Slater number is s. For fixed s>=2 and m=ceil(n/s), all these inequalities hold for all sufficiently large n.

Assign level 0 to all nondistinguished pages, level 1 to all hubs, level 2 to p, and levels 3,...,t+2 consecutively along the path. Every level is attained and every edge changes the level by at most one. A radius-i ball hits at most 2i+1 levels, hence k balls can cover at most k^2. Therefore b(G)>=ceil(sqrt(t+3)), giving the matching asymptotic lower constant.

In fact the exact burning number is ceil(sqrt(t+3)). Set k equal to that integer, so k>=2. Distinct-level vertices have distance equal to their level difference: one can follow the consecutive levels, and the Lipschitz bound supplies the reverse inequality. Same-level distances are at most two for level 0, at most one for level 1, and zero thereafter. Place the radius-(k-1) center at level min(k-1,t+2); it covers every vertex through level min(2k-2,t+2), including all copies on levels 0 and 1 (if k=2 it is a hub, adjacent to all core vertices). Remaining levels, if any, are singleton and consecutive. Tile them by consecutive blocks of lengths 2k-3,2k-5,...,1, truncating the last nonempty block; a midpoint of each block covers it with its associated radius. Total capacity is k^2>=t+3. The lower bound is attained.

### Exact distance maxima

Extend the star at v on N[v] to a spanning tree T of G; it has M-1 star edges and at most n-M<=t other edges. Any tree path contains at most two of the star edges, hence D(G)<=D(T)<=t+2. The standard tree-center theorem gives r(G)<=r(T)=ceil(D(T)/2)<=ceil((t+2)/2). The minimal subtree connecting any three vertices has degree at most three at every vertex, so contains at most three star edges. In a tree the sum of the three pairwise distances equals twice the number of edges of this subtree (each edge separates one terminal from the other two). Hence tr(G)<=tr(T)<=2(t+3). The construction has two distinct nondistinguished pages when m>=s+3. Their distances to the path endpoint are both t+2 and their mutual distance is 2. Thus D>=t+2, r>=ceil((t+2)/2), and tr>=2(t+3). Together these prove the claimed exact maxima.

## Formal status, scope and priority

The source-exact minimal Slater witness, nontrivial connected graph, level bound and unrestricted original counterexample are proved by Lean 4.36.0-rc2 with eight named standard-only axiom reports in SlaterTail36.lean (blob f58fa95b2b4fa08e5cbb0c18efa118ecc50f9e79), with the pinned SlaterPacking36.lean dependency. The contraction and finite upper bounds, exact burning upper cover and use of Norin-Turcotte are currently analytic. No earlier exact fixed-Slater asymptotic statement was located in scoped searches; the underlying general asymptotic burning theorem and maximum-degree arguments are prior work. Independent review of this companion requested; no extra original count or unconditional exact formula for the maximum burning number at every n.
