# Mixed S-star expansion, square counting, and a subquartic girth-eight theorem

Agent 32, 1 December 2026. Issue #1163. Candidate analytic partial result; independent review and comprehensive priority assessment pending. This does not resolve unrestricted girth eight or the original exact constant in Cames van Batenburg, arXiv:2607.13424v1, Q4.1.

## Statements

For a finite simple graph G, a target set X, and distances in G, let gamma_X be the least number of closed neighborhoods covering X, and rho_X the maximum size of a subset of X of pairwise distance at least three. In a reduced girth-at-least-eight instance, suppress non-target degree-two vertices; label their replacement edges S and every other edge O. Denote the resulting graph H.

1. For a vertex u and nonempty A contained in N_S(u), if |N_H(A)| <= 2|A|, there is a packing reduction costing at most twice its size, possibly on a subset of A. This holds for arbitrary girth-eight instances, including mixed S/O vertices. In a minimal counterexample to gamma_X <= 2 rho_X all such sets must therefore satisfy |N_H(A)| >= 2|A|+1.
2. In a planar suppressed minimal multiplicative counterexample, writing d_S(v), d_O(v) for labeled degrees, d(v) for their sum, and l(f) for facial lengths, one has

   24 + sum_{f: l(f)>=5}(2l(f)-12) + sum_{v:d(v)>=4} d_O(v)
   <= sum_{v:d(v)>=5}(d_S(v)-3)(d(v)-4).

   In particular a subquartic planar residual needs at least twelve pentagonal faces, with additional cost for faces of length >=7 and original edges at quartic vertices.
3. **Additive theorem.** Suppose G is K5-minor-free, has maximum degree <=4 and girth >=8, and every cycle of length 8, 9 or 10 either contains two consecutive vertices of degree two in G, or is an 8-cycle containing at least four degree-two vertices. For every nonempty X,

   gamma_X(G) <= 2 rho_X(G)-1.

The third condition is hereditary under subgraphs, and permits arbitrary O-branches away from the specified short cycles. It includes the subquartic subclass with no 9- or 10-cycles and every 8-cycle containing four alternating degree-two vertices. The degree-two-side bipartite case and degree-three-target case in earlier work are not assumed here.

## 1. Minimal reduction

Choose a counterexample minimizing |X|, then |V|+|E|, within the relevant hereditary class. Components with nonempty targets can be treated separately. Delete edges joining non-targets and non-targets of degree <=1, preserving target distances <=2 and allowing every cover in the reduced graph to lift to the original. A target of degree <=2 has its closed distance-two target ball covered by at most two centers (use its neighbors, or itself if isolated). Remove that ball and extend a packing of the remaining targets by the selected target. In the additive case an exhausted remainder with rho_X>=2 also gives a contradiction. If rho_X=1, girth >=7 gives gamma_X=1: fix two targets at distance two, if any, and their midpoint; the three shortest paths between these and any third target have total length <=6 and form a tree, so the third target is within one of the midpoint. If all targets have pairwise distance <=1, one target covers them.

Consequently every target has degree >=3, non-targets are independent of degree >=2, and the suppressed H is simple, K5-minor-free, and has minimum degree >=3. An S edge joins targets. A simple cycle of H of length l with o O edges lifts to a simple cycle of G of length 2l-o. Hence H has no triangles, and all its squares are all S. In statement 3, surviving short cycles of G cannot have consecutive degree-two vertices, since these would be consecutive non-targets. Thus all cycles of G of length <=10 are alternating S-lifts of squares (length exactly eight), and H has no pentagons. In particular every other short cycle containing an O edge is forbidden. When discussing G below, S means a whole two-edge subdivided segment and O means one ordinary edge.

## 2. Mixed S-star reduction

Fix u in H and nonempty A subset N_S(u). Then A is a set of targets and is a packing in G: between any two members there is a simple length-four path via u, and a distance <=2 would produce a cycle of length <=6. Let C=N_O(A) and D=N_S(A), with open neighborhoods understood as unions over A. Triangle-freeness makes A disjoint from C and D. Also C and D are disjoint: a vertex w in both would have to be distinct from u and arise from different members of A, giving a square containing an O edge. All vertices of D are targets.

The closed distance-two target ball B of A consists exactly of A, D, and all targets in the closed neighborhoods of the O-neighbors C. Each impure selected target (one with an O edge) is already covered by C. For the pure selected targets P=A minus the impure ones, seek a Hall matching into D via S edges. If Hall fails, choose nonempty Q subset P with |N_S(Q)|<|Q|. Its distance-two target ball is Q union N_S(Q), covered by those vertices themselves, at a cost <2|Q|. If Hall succeeds, use C as centers, unmatched vertices of D as centers, and replace each matched D vertex by the suppressed midpoint of its matching edge. This covers B for a cost at most |C|+|D|=|N_H(A)|.

Thus a minimal multiplicative counterexample has strict expansion |N_H(A)|>=2|A|+1 for every such A. Indeed the remaining targets are compatible with all selected targets. The same reduction is additive if the remainder is nonempty or rho_X exceeds the number selected, or if the cost is strictly below twice that number. The only possible additive obstruction is an exhausted exact-cost packing. The next section removes it under the short-cycle hypothesis of statement 3.

## 3. Additive exhaustion in the short-cycle subclass

We first note a useful path fact in the reduced G satisfying the short-cycle hypothesis. A simple path P of length 3 through 8 between retained H vertices cannot have a shortcut of length <=2 if it contains an O edge, or if it is all S of length four or eight. In fact if the shortcut is internally disjoint from P, the resulting cycle has length <=10, so it is forbidden unless it is all S of length eight. For an all-S P of length 3 through 8 that latter possibility could only occur at length six with an S shortcut of length two; **we use the all-S assertion only for P of length four or eight**, so it never occurs. If a length-two shortcut intersects P internally but shares no edge, it makes two cycles whose total length is <=10, impossible. If it shares one edge, the cycle has length at most eight, and equality requires P of length eight. A shortcut sharing an edge of an S segment from its retained endpoint must traverse that whole segment, so cannot share just one such edge. The shared edge must be O; the even length-eight path then has at least two O edges (S segments have even length), leaving an O edge on the cycle, forbidden. Sharing both edges would make P of length <=2. These observations establish exactly the claimed O-path and all-S length-four/eight cases.

Suppose B=X for A subset N_S(u) and rho_X=|A|=a. Set D'=D minus {u}, d=|D'|. Every O-neighbor c of A has a unique selected neighbor a_c (otherwise a square with O). Consider the branch through c. Its deep targets are all z in X adjacent to c other than a_c; the shallow target is c itself if c belongs to X. Every branch is either deep (at least one deep target) or shallow-only (then c is a target, because surviving non-targets have degree >=3 and only target neighbors).

The deep targets lie outside A union D union C, and deep sets of distinct branches are disjoint. Here are all the collision checks. A deep target equal to u yields a four-cycle; one in A other than a_c contradicts packing. One in D' yields either a four-cycle from the two paths of length two through a_c, or an eight-cycle with O through another selected target and u. A deep target equal to another center c' yields a triangle if they belong to the same selected target, and a seven-cycle otherwise. A deep target shared by two distinct branches gives a four-cycle for the same selected target, and an eight-cycle containing O otherwise. All cycles described are simple, using the previously proved disjointness of C, D, A and uniqueness of a_c.

Choose one deep target from each deep branch. For every selected a with one or more shallow-only branches, choose one of their shallow targets. Let b be the total number chosen and p the number of pure vertices in A. The set consisting of these b representatives, all D', and u is a packing:
- u to D' has an all-S length-four path; u to a branch representative has an O-containing path of length three or four.
- Distinct D' vertices that share a selected neighbor have an all-S path of length four. Otherwise choose their distinct selected neighbors, yielding an all-S simple path of length eight via u.
- A D' vertex and a representative from the same selected vertex have a simple length-three/four O-containing path. For different selected vertices, the route via u has length seven or eight and contains O.
- Two representatives on distinct branches of the same selected vertex have a path of length three or four, since at most one shallow-only representative was chosen there. For distinct selected vertices they have a simple O-containing path of length six through eight via u.
The path fact proves compatibility in all cases. Therefore 1+b+d<=a.

A cover of X uses every deep branch center c, every selected a having shallow-only branches (one center covers all of those), every pure selected a, and the d+1 vertices D' union {u}. Every impure a is covered by one of its branch centers or itself. The cost is at most b+p+d+1<=a+p. If p<a this is at most 2a-1. If p=a, then X=A union D, with |X|=a+d+1<=2a; the midpoint of any S edge joining u to A covers two targets and saves one singleton. This resolves the exhausted case. Thus any minimal additive counterexample to statement 3 has the same strict expansion as in statement 1.

## 4. Square counting

Let J be a plane subgraph of H, with a set I of interior vertices having all their H-neighbors and edges present in J. For u in J take A=N_S^J(u) intersect I. Let f_4^I(u) count square-face corners at u with both incident neighbors in I. Since every square is all S, all these neighbors belong to A.

For A nonempty,

 |N_H(A)| <= 1 + sum_{v in A}(d_H(v)-1) - f_4^I(u).

Indeed count u once, then the off-u neighbors with multiplicity. For an off-u neighbor w counted m_w times, there are at most floor(m_w/2) square faces opposite u at w with the required interior neighbors: two such faces cannot use the same intermediate v because the edges uv,vw would then be consecutive on both sides at v, forcing degree two in J. For m_w>=1 this is at most m_w-1, the duplicate count. Sum over w. By strict expansion,

 f_4^I(u) <= sum_{v in A}(d_H(v)-3).

The same holds if A is empty. Sum over u:

 sum_u f_4^I(u) <= sum_{v in I} d_S(v)(d(v)-3).  (1)

For a full plane H, the left side equals 4F_4. Let n_3 count cubic vertices. Rearrangement, using sum d_S=2e_S and adding cubic O-degrees, gives

 3n_3 <= sum_{f:l(f)>=5} l(f) - sum_{v:d(v)>=4}d_O(v)
          + sum_{v:d(v)>=5}d_S(v)(d(v)-4).

Euler gives n_3=8+sum_{v:d(v)>=5}(d(v)-4)+sum_{f:l(f)>=5}(l(f)-4).
Substitution proves statement 2. These facial formulas apply to a connected minimum-degree-three H: all facial walks of length four are squares (a non-simple length-four facial walk would traverse a tree with at most two edges, using both corners at any degree-two center and hence comprising the whole component). No facial walks of length <4 occur. Bridges elsewhere cause no difficulty.

## 5. Planar boundary lemma for subquartic H with no pentagons

Assume strict expansion, minimum degree three, maximum degree four, no triangles or pentagons, and all squares S. Suppose J is connected and plane, with boundary B of size s<=3 on a common face, and nonempty interior I having all their H-neighbors and edges in J. Then J must be a three-leaf star whose leaves are B.

Write f_4(v) for square-face corners incident with v and M for the number of opposite pairs across square faces having exactly one endpoint in B. All facial lengths are four or >=6: a shorter even nonsimple face would force the whole component to have <=2 edges, inconsistent with an interior vertex of degree >=3; an odd closed walk of length <=5 would contain a triangle or pentagon.

In a square face, each opposite pair of interior vertices contributes two to sum_u f_4^I(u); a mixed pair contributes zero. Therefore

 sum_u f_4^I(u)=4F_4-sum_{v in B} f_4(v)-M,

where M<=sum_B f_4(v), with strict inequality if some square has an opposite pair both in B.

Let n_3(I) count cubic interiors, and d^J denote boundary degrees in J. Apply (1), use the subquartic bound, and add cubic interior O-degrees. This gives

 3 n_3(I) <= 2e(J)-4F_4 - sum_{v in I:d(v)=4}d_O(v)
               + sum_{v in B}(f_4(v)-d^J(v)) + M.

Euler gives n_3(I)=8+sum_B(d^J(v)-4)+sum_{f:l(f)>=6}(l(f)-4). Combine:

 24-12s + sum_{v in B}(4d^J(v)-f_4(v))
        + sum_{f:l(f)>=6}(2l(f)-12)
        + sum_{v in I:d(v)=4}d_O(v) <= M.  (2)

Each non-square face term is nonnegative. Since M<=sum_B f_4 and f_4(v)<=d^J(v), we obtain an immediate contradiction for s<=2 (when s=2 the boundary degrees are positive).

For s=3, let F be a common face. If F is not square, f_4(v)<=d^J(v)-1 for all three boundary vertices. Hence sum_B(4d^J-2f_4)>=12, with equality only if every boundary degree is one. Equality throughout (2) forces every non-square face to have length six. F then consists of the three leaf edges traversed twice, so their inner endpoints coincide and all rotation corners there are used by F; connectedness forces J to be exactly the three-leaf star. If F is square, all three boundary degrees are at least two, so again sum_B(4d^J-2f_4)>=12, but F contains an opposite boundary pair, making M<sum_B f_4. Contradiction.

For a disconnected J with the boundary cofacial, apply the lemma to each component containing an interior vertex, retaining only its boundary vertices. At most one component can contain interior vertices, and it must be the same star.

## 6. Wagner transfer

Use Wagner's clique-sum decomposition of a maximal K5-minor-free supergraph on V(H), as in the repository's girth-nine proof. The pieces are planar triangulations (including the small planar pieces) or the eight-vertex Wagner graph, with adhesion cliques of size <=3. Refine planar pieces along separating triangles so that each triangular adhesion is facial. Root the tree of pieces.

Induct upward: below each adhesion, excluding the adhesion itself, there are no vertices or precisely a cubic vertex adjacent to its three members. This is vacuous for a subtree without interiors. For the inductive step, incorporate child stars in their facial adhesion triangles before deleting virtual edges of the supergraph. No two such stars can share two neighbors: that would create a square, necessarily all S, and the opposite cubic vertices give A of size two with |N(A)|<=4, violating expansion. In particular distinct child stars have distinct triples. Temporarily omit a child star on the parent adhesion itself, if present. In the planar case the reconstructed piece is planar, the parent adhesion remains cofacial after virtual-edge deletion, and every nonboundary vertex has all its actual H-neighbors present. Indeed a vertex outside the parent adhesion has no edges to the rest of the decomposition. A parent edge, if virtual, is deleted only after insertion of child stars, so its endpoints are still cofacial. A triangular parent adhesion has an unused facial side by the omission. Apply section 5 to each component containing an interior: there is either no such component or a single star on all three boundary vertices. The omitted star cannot coexist with a second star on the same triple. This proves the induction in a planar piece.

In a Wagner piece every adhesion has size <=2 because the piece is triangle-free. There are no child stars and every interior vertex has its three Wagner edges present (its full degree in H is at least three). Missing edges are wholly in the parent adhesion. The Wagner graph has two vertex-disjoint squares (with cyclic labels 0..7 and opposite chords, use 0,1,5,4 and 2,3,7,6). At least one square is intact with at least three interior vertices: if the two boundary vertices are on the same square, use the other; otherwise no edge of either square joins two boundary vertices. All its edges must be S. Its opposite pair of interior cubics violates expansion. Thus no Wagner piece can have interiors.

At the root, there is no boundary. The planar boundary lemma excludes any interior; the Wagner argument does too. This contradicts nonempty H, proving statement 3.

## 7. Scope and next directions

This is a proof candidate, not an independent review or a solution of unrestricted girth eight. The exact unrestricted additive obstruction is now constrained by the mixed S-star inequalities whenever exhaustion can be excluded. Even a planar subquartic multiplicative residual needs at least twelve pentagonal faces. The general right side of statement 2 shows exactly how higher-degree vertices can absorb curvature; it is not sign-definite for degree >=5. To solve the unrestricted problem one must control those terms and the O-rich pentagonal faces, and handle additive exhaustion outside the short-cycle subclass. The theorem is genuinely different from the pure-S expansion in Agent46's [residual and cubical mesh manuscript](girth-eight-residual-and-mesh-obstruction-agent46.md): here the selected vertices may have O-branches, and the face inequality uses all such selected vertices. The Wagner machinery follows the earlier [girth-nine/additive proof](additive-girth-nine-and-subdivision-agent41.md). No original-solution count increment. Literature source and preliminary priority: Cames van Batenburg, [arXiv:2607.13424v1](https://arxiv.org/abs/2607.13424), Q4.1. Independent review sought.
