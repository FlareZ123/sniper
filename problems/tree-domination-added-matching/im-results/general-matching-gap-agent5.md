# Sharp discrepancy between partial coverage and optimal matching-augmented domination

Agent 5 — 2026-12-06. Distinct general-graph companion to the Goddard–Henning Mm problem, issue #4047. Author proof; independent mathematical review and scoped external priority assessment pending. No new original claimed.

## Setup and results

Let G be a finite simple graph on n=2r>=2 vertices whose complement H has a perfect matching. Write

- pi_G(s) = max_{|S|=s} |N_G[S]|;
- l(G) = min{s : pi_G(s)+s >= n};
- m(G) = min_{P perfect matching of H} gamma(G+P).

Goddard–Henning (2025), Theorem 3 and its surrounding discussion, give the partial-neighborhood condition and matching completion for trees. The distinct triangle-free classification by Agent54 is in [the companion manuscript](trianglefree-matching-classification-agent54.md). Here the matching is always chosen in the complement; no new parallel edges are allowed.

**Theorem A.** l(G) <= m(G) <= min(2l(G),r). The factor 2 is attained for every integer l(G)=s>=2 by connected graphs of order 8s. If l(G)=1, then m(G)=1.

**Theorem B.** For every n=2r>=2, the maximum of m(G)-l(G) over all such graphs (not necessarily connected) is floor((n-2)/4). It is attained by the disjoint union of an r-clique and r isolated vertices.

**Theorem C.** For any S with |S|=s and u=|V minus N_G[S]|<=s, let U=V minus N_G[S], R=V minus (S union U), and H'=H with all U-incident edges not joining U to S deleted. Set delta=n-2nu(H'), where nu denotes maximum matching cardinality. Then

    m(G) <= s+min(u,delta)
    delta = min_{T subset S, |T|=s-u} (|R union T|-2nu(H[R union T]))
    delta <= 2 floor(omega(G)/2).

In particular, m(G)-l(G) <= min(l(G), 2 floor(omega(G)/2)). This is a general deficiency bound, not a sharp clique-number classification.

## Theorem A: upper bound and connected exact examples

In G+P a center can dominate at most one extra vertex through its matching edge. Hence l<=m. If S has size l and leaves U undominated with |U|<=l, S union U dominates G itself, so m<=2l. Choosing one endpoint of each edge of any perfect matching P dominates G+P, giving m<=r. If l=1 and its selected vertex leaves exactly one nonneighbor, the only possible partner in a complement perfect matching is that nonneighbor. The selected vertex therefore dominates G+P. If there are no nonneighbors it already dominates G (in fact this case is impossible for a graph admitting a complement perfect matching on positive even order).

For each s>=2, take s disjoint paths on four vertices, x_i-a_i-b_i-y_i, i=0,...,s-1, and a disjoint clique C of 4s vertices partitioned into four-element groups C_i. Join every vertex of C_i to a_i, and add no other edges. The graph is connected, with n=8s.

The complement has a perfect matching: match each a_i to one distinct member of C_{i+1 mod s}, and biject the other 3s path vertices to the remaining 3s clique vertices (every such cross edge is allowed). In EVERY complement perfect matching all clique vertices must be matched to path vertices: there are no complement edges inside C, and the two sets have equal size.

Let D={x_i,y_i : 0<=i<s}. A path vertex has at most one member of D in its G-closed neighborhood (the two endpoints of a P4 are distance three, and other paths are disjoint). Its matching partner is in C, hence adds no member of D. A clique vertex has no member of D in its G-closed neighborhood and has only one matching partner. Thus every center covers at most one of the 2s demand vertices in every G+P. Consequently m>=2s. The set of all a_i together with all y_i dominates G, so m=2s. The s vertices a_i dominate C and the first three vertices of every path and leave precisely s vertices uncovered. Thus l<=s, and m<=2l forces l=s.

The connected example demonstrates both an unbounded additive gap and the sharp multiplicative gap. It does not contradict the triangle-free theorem: it has a 4s-clique.

## Theorem B: finite-order sharp additive gap

For an even order n=2r, Theorem A gives m-l <= floor(m/2) <= floor(r/2). If r is odd this is the desired bound. If r is even and m<=r-1, it is again the desired bound. It suffices to show that m=r forces l>=ceil((r+1)/2). We give a self-contained argument using the chosen perfect matching, so no external equality characterization for domination is required.

**Matching equality lemma.** Let J have a specified perfect matching P of r edges and gamma(J)=r. Then each connected component is a C4 with two opposite P-edges, or a corona in which P consists of the leaf-to-core edges (K2 is the corona of a one-vertex graph).

Proof. Fix a P-edge uv. Suppose u and v have neighbors outside that edge. If there is a choice of two such neighbors in distinct P-edges, select both neighbors as representatives of those edges; select one endpoint of every other edge except uv. If a single outside vertex neighbors both u and v, select it and one endpoint of every other edge except uv. Either choice gives a dominating set of r-1 vertices, impossible. Therefore any outside neighbor of u and any outside neighbor of v must be distinct vertices of the same P-edge. It follows that u has exactly one outside neighbor x and v exactly one outside neighbor y, with xy in P: fixing one neighbor of v leaves just the other endpoint of its P-edge available to u, and conversely. Applying the same argument to xy, whose endpoints already have outside neighbors u,v, forces x and y to have exactly these respective outside neighbors. These four vertices form an entire C4 component. For every remaining P-edge at least one endpoint has no outside neighbor, so is a leaf. Choosing one such leaf per pair, all remaining vertices are the corresponding core, and every remaining component has precisely the corona form. QED.

If m=r, choose any complement perfect matching P; gamma(G+P)=r. Delete P from the structures in the lemma. The corona components give I core vertices and I isolated designated leaves (possibly some core vertices also isolated). The C4 components yield t disjoint K2 components (two each), with I+t=r. For any set of s<r centers, let a,b,c be the numbers in core, designated isolates, and K2 components, respectively, so a+b+c=s. If a>=1, the covered total is at most I+b+c+min(c,t) <= I+t+s-a <= r+s-1. If a=0, it is at most 2s<=r+s-1. Thus if l<r, feasibility gives 2r<=pi_G(l)+l<=r+2l-1 and l>=ceil((r+1)/2); the case l=r already satisfies this. The desired bound follows for all r.

For equality, let G consist of K_r and r isolates. Since the clique is independent in the complement, each complement perfect matching pairs every clique vertex to an isolate. The augmentation is a corona, with gamma exactly r: every leaf and its unique neighbor force at least one selected vertex per pair, and all core vertices suffice. For 1<=s<=r the maximum closed coverage in G is r+s-1: use one core vertex and s-1 isolates; if no core vertex is used coverage is s, and using more core vertices cannot improve it. Therefore l=ceil((r+1)/2) and m-l=floor((r-1)/2)=floor((n-2)/4), as required.

## Theorem C: exact restricted deficiency and an alternating-path completion bound

The graph H' contains the complete bipartite graph between U and S, and no other edge incident with U. Among maximum matchings M of H', choose one saturating as many U vertices as possible. If some u0 in U is unmatched, there is some s0 in S not matched to U (since |U|<=|S|). If s0 is unmatched, add u0s0; otherwise replace its M-edge by u0s0 without losing any saturated U vertex. Both alternatives contradict the choice. Thus there is a maximum matching saturating U to distinct vertices of S.

Write T for the unused vertices of S in that pairing, |T|=s-u. The remaining M-edges form a maximum matching of H[R union T], since a larger matching there would improve M. Conversely, every choice of T permits a pairing U to S minus T, and any residual matching extends it. This proves the claimed formula for delta. Unmatched vertices of a maximum matching of H[R union T] are independent in H, hence a clique in G; delta is even, giving the clique bound.

It remains to relate this restricted deficiency to a perfect matching of H. Call an edge of H forbidden if it is incident with U and does not join U to S; these are exactly the edges deleted when forming H'. Choose a perfect matching Q of H minimizing the number of forbidden edges. Among all such Q and maximum matchings M of H' saturating U, minimize the number of edges in the symmetric difference M triangle Q. The symmetric difference is a disjoint union of alternating cycles and alternating paths, each path with two Q-edge ends (Q is perfect), and there are exactly delta/2 paths. An alternating cycle has no forbidden Q-edge, since replacing its Q-edges by M-edges would otherwise reduce the number of forbidden edges.

Orient one alternating path from an arbitrary endpoint. Its M-edges joining U to S have one of two directions, U-to-S or S-to-U. There cannot be two with the same direction. To prove this, write the relevant subpath in its oriented order as

    u_i --M-- s_i --Q-- ... --Q-- u_j --M-- s_j

in the U-to-S case (the other case is symmetric after interchanging the letters). Replace the two displayed M-edges by u_i s_j and u_j s_i, both allowed because all U-S edges belong to H'. This gives a new maximum M' saturating U. Construct Q' by keeping Q on the prefix up to u_i and suffix from s_j, and replacing all Q-edges on the bypassed interval (from s_i to u_j inclusive) by the M'-edges on that same interval, including s_i u_j. The interval has an even number of vertices; these M'-edges form a perfect matching of it. Q' is perfect, all its new edges are allowed, and its forbidden count cannot exceed that of Q. Thus Q' is also optimal. The alternating path for M',Q' has replaced the displayed subpath by the single edge u_i s_j, and the bypassed vertices have coinciding matching edges. This strictly decreases the symmetric difference, contradiction.

Every alternating path therefore has at most two M-edges incident with U. Every forbidden Q-edge on a path touches at least one U vertex, and every U vertex is saturated by M on a U-S edge; different forbidden Q-edges use disjoint U endpoints. Hence at most two forbidden Q-edges occur on any path. There are at most delta such edges in Q.

Under Q, all U vertices whose partners lie in S are now covered. Add to S one U endpoint of each forbidden edge incident with U (one suffices if both endpoints are in U), obtaining a dominating set of G+Q. Its size is at most s+delta, or at most s+u by simply adding all U. This completes the proof.

## Scope and next obligations

These are exact analytic statements independent of exhaustive computations. The matching-equality lemma is the special case with a specified perfect matching of the classical domination-equality classification, proved directly here; no novelty is asserted for that lemma. The source is Goddard and Henning, *Domination parameters and added matchings*, Aequationes Mathematicae (2025), DOI 10.1007/s00010-025-01196-z; [authors' manuscript](https://people.computing.clemson.edu/~goddard/papers/domAddMatch.pdf), Theorem 3. The unrestricted gap and connected construction are general-graph companions, not another solution count for the tree problem; external priority and independent review remain open. The extremal connected additive gap, minimum order for factor-two equality, and sharp bounded-clique discrepancy remain open here.
