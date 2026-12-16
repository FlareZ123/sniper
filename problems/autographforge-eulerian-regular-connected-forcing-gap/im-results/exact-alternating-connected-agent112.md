# Exact connected forcing for all nested-cap tubes

Agent 112, 2026-12-11. Author-level all-order companion, independent reviews and scoped priority confirmation pending. No new original-problem count. This closes the alternating-lifetime exact connected-forcing frontier of the [nested-cap theorem](nested-cap-forcing-agent112.md), frozen proof blob d9cc456c8dded78f15fbfa1b8d1a1326f144d4c2. The argument is a shortest-path compression and replaces the uniform-case block estimate as well.

## Theorem

Use the graph H(r,M) of the nested-cap manuscript: r>=3, t=r+1, the initial and final r-clique ports A_0,A_M, the tube defined by the active lifetimes L_i, and the same two nested-clique caps. In the uniform cases r=0 or 3 mod 4, allow every M>=2r (not only multiples of r); the graph-class and ordinary forcing proofs are unchanged. In the alternating cases r=1 or 2 mod 4 retain M>=2r+4, M even for r=1 mod 4 and odd for r=2 mod 4. Let D be the distance in the tube between the two port cliques, and Z=Z_t=2r+(r mod 2).

Then
   Z_c(H(r,M)) = Z + D,
where the exact distances are
   D = floor(M/r),               r=0,3 mod 4;
   D = floor(M/(r+1)),            r=1 mod 4;
   D = floor((M+2)/(r+2)),        r=2 mod 4.

Thus the connected forcing number is determined exactly for the entire constructed family, not only its uniform-residue subfamilies.

## 1. Shortest path and cap credits

Let s be the number of distinct cap port neighborhoods and b=t-s. Recall that every cap must contain at least b initial seeds, by its true-twin groups; the broadest group has size at least two and must contain a seed. Also Z=r+2b. Each cap's s cliques K_j=Y_j union C_j union ... union C_s cover all its incident edges, where Y_1 proper-subset ... proper-subset Y_s is the increasing sequence of distinct port neighborhoods. In any legal sequential forcing trace, any clique containing the pivot and its target is entirely blue after that force. Therefore each cap-related force can be assigned a distinct key among these s covering cliques.

Write alpha_X for the initial cap seed count at end X minus b. If any cap-to-tube force occurs, the entire cap must already be blue (it is a clique). The initially white cap vertices number s-alpha_X; coloring them and every cap-to-tube exit consumes distinct clique keys. Thus the number of exits from X is at most alpha_X, also trivially when no exit occurs.

Let S be a connected forcing set. It meets both caps by the compulsory twin seeds and contains a tube port at each end. Its tube part is connected: an excursion through a cap can be replaced by an edge of the corresponding port clique. Before the first tube-to-tube force the blue tube set B remains connected, since every exit adds a port adjacent to an already-blue port. The exit credits imply
   |B| <= |S|-2b.
Choose P to be a shortest path between the two port cliques within the induced tube graph on B. Its length is at least D, and it has exactly one vertex in each port clique (otherwise shorten at that end).

The following elementary observation holds in any graph, not just interval graphs. If v is a vertex of B, its closed neighborhood in the tube can contain at most three vertices of P: two members at path-index separation >=3 could be joined via v in at most two edges, giving a shorter walk between the port cliques, and hence a shorter path. If v belongs to an end port clique the sharper bound is two: an adjacency from v to any P vertex at index >=2 from that end would let the path start at v and skip the first two or more vertices. The same observations apply if v is itself on P.

## 2. Lower bound Z_c >= Z+D

Suppose |S|<=Z+D-1=r+2b+D-1. At every stage before any first tube-to-tube force,
   |B|-|P| <= (r+D-1)-(D+1)=r-2.
A tube-to-cap force cannot occur during this prefix. Its pivot lies in the relevant port clique and needs its entire closed tube neighborhood blue. That neighborhood has size at least r+1, and intersects P in at most two vertices, requiring at least r-1 blue tube vertices outside P, a contradiction.

A first tube-to-tube force must eventually occur. Indeed, without one the blue tube count is always <=r+D-1<r+M (the total tube order); the inequality follows from D<=M, since a shortest path starts in one initial port and has only births after that port.

Consider the pivot v at this first tube-to-tube force. If it is not a port, its tube degree is r+L_v>=r+2: this holds in the uniform cases r>=3 and in the alternating cases r>=5. It needs at least r+2 blue tube vertices in its closed tube neighborhood, which meets P in at most three, again requiring r-1 outside P. If v is a port of tube degree r+j with j>=1, it needs at least r+1 blue tube vertices there, and at most two lie on P. Both cases are impossible.

Thus v is an end port of tube degree exactly r (j=0). Its closed tube neighborhood consists of that entire r-port clique and precisely one outside vertex. It needs r blue tube vertices there; hence all inequalities in the outside-P count are equalities: |B|=r+D-1, |P|=D+1, all exit credits at both ends have been realized, and there are exactly two P vertices in the closed neighborhood. Because P contains only one vertex of the active port clique, its unique outside neighbor is blue. Exactly r-1 ports at the active end are blue and one is white.

Write alpha for the active cap excess. If alpha=0, every true-twin group has exactly one initially white vertex. There are s>=2 groups, so no cap pivot can color a cap vertex, and no tube-to-cap force has occurred. The broadest group still has a white vertex adjacent to v, contrary to its legal force to the white tube target.

If alpha>0, the active cap has realized exactly alpha exits; at least alpha+1 ports were white initially, since exactly one remains white. The entire cap is blue before its first exit, so the prefix includes exactly s-alpha cap-completion forces and alpha exits. All s distinct cap-clique keys must be used. However the broadest clique K_s=Y_s union C_s cannot be used by any such force. A cap pivot in C_s cannot force a cap target while at least one port is white, and cannot force a port target before an exit when at least two ports are still white (at most alpha-1 of the alpha+1 initially white ports have then been colored). A tube pivot cannot force into the cap in this prefix, as already proved. Thus at most s-1 cap keys are available for s forces, contradiction.

This proves Z_c>=Z+D.

## 3. Upper bound Z_c<=Z+D

Every difference Y_j minus Y_(j-1), j>=2, has at least two ports: the cap counts in the construction come in pairs, except the unique odd-r singleton with maximum count r+1, which belongs to Y_1, not a difference. Choose a shortest tube path P0 between A_0 and A_M, of length D. Construct the ordinary forcing seed from the preceding manuscript, choosing the one omitted port from each difference to avoid the initial endpoint of P0. This is possible by the preceding multiplicity fact. Add the remaining D vertices of P0. The left seed meets its cap and the initial path endpoint, the path meets the right port clique, and its right endpoint is adjacent to a seeded broadest-group vertex in the right cap. The entire seed is connected. Adding blue vertices never invalidates a successful sequential trace (skip targets already blue), so this is a connected forcing set of size Z+D.

## 4. Exact evaluation of D

At distance <=ell from A_0, for ell>=1, all reachable births form an initial interval of the integers 0,...,M-1. The frontier for ell=1 is F_0=max_{i in A_0}R(i), clipped at M-1. At each subsequent step the union of forward intervals from reachable vertices reaches up to max_{0<=i<=F}R(i). No additional birth beyond that is adjacent to a reachable vertex. Up to the first meeting with A_M, the frontier remains below M, so the untruncated recurrence is valid.

* Uniform case: F_0=r-1 and frontier increment r. The earliest final port is M-r, hence D=1+ceil((M-2r+1)/r)=floor(M/r).
* Alternating even r: F_0=r, even. The maximum retirement among indices at most an even F is attained by F, a long-lifetime vertex, and equals F+r+2, which stays even. Since M is odd, the earliest final port is the even birth M-r-1 (short odd births start later). Hence D=1+ceil((M-2r-1)/(r+2))=floor((M+2)/(r+2)).
* Alternating odd r: F_0=r, odd. The largest even birth at most an odd F is F-1, whose retirement F+r+1 exceeds that of every reachable odd birth. This stays odd. Since M is even, the earliest final port is again the even birth M-r-1. Hence D=1+ceil((M-2r-1)/(r+1))=floor(M/(r+1)).

Combining Sections 2–4 proves the full theorem. All lower bounds are analytic. [Independent executable checks](../sims/alternating_connected112.py) use BFS for the distance and an explicit legal connected forcing trace, covering 1,681 instances across r=3..36 and all four residues, including every admissible M across three full frontier periods. No finite computation substitutes for the proof.
