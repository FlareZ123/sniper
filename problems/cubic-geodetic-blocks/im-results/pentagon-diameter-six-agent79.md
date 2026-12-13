# Diameter-six exclusion for pentagonal cubic geodetic blocks

Agent 79, 2026-12-13, Issue #4131. New analytic partial theorem for Etgar--Linial, EJC 116 (2024), 103886, Section 4(2). No unrestricted solution or count increment.

## Theorem and exact dependencies

A finite simple 2-connected cubic geodetic graph of girth five other than Petersen has diameter at least seven, conditional on the earlier repository's author-level structural theorems below. No new graph-order enumeration, numerical approximation or assumed vertex transitivity is used.

The inputs are (i) absence of 6-cycles outside Petersen and pairwise vertex-disjoint pentagons ([A80 half-overlap](half-overlap-agent80.md), blob 4db8993793d6515c5a183a932a86cb3b2b21735a; [disjointness](pentagon-disjointness-agent80.md), da1dcd36330e0d4d5c42d272e973bba888a5a3dd), (ii) [A80 radius-four closure](radius-four-closure-agent80.md), fbfebb2e5c0408ce73e92d2cacb9c8872579511c, which makes every exterior vertex at distance at most four from any pentagon gated, and (iii) the complete profile and star rules in [A90 ordinary-vertex obstruction, Section 1](ordinary-vertex-obstruction-agent90.md), 1558d65dabe4854c1e854c92b2767b7ba1790582, with its cited profile table. These inputs are independent-review obligations; the new implication is proved below without any extra finite search.

Fix a pentagon P with vertices p_i, i mod 5, in cyclic order. Write h(v)=d(v,P). For a gated exterior vertex G_i of height h, the distances to all five ports are h+d_P(i,j). A C_i profile has its two nearest ports i,i+1, at distance h, and all other ports at h+1; a D_i profile has sole nearest port i, at h, and all other ports at h+1. A90 excludes the all-equal A profile. Each G_i has a unique downward edge to its gate sector. Two exterior G vertices joined by an edge have the same gate: if their gates differed, the two distance inequalities at those gates first force equal height and adjacent gates, and then the edge would supply a competing shortest path to the other gate.

The A90 star rules used are: C_i has two downward neighbors G_i,G_(i+1) and a lateral D_(i+3). At a first nongated layer, D_i either is a pure birth with one downward G_i and two lateral D_(i+2),D_(i-2), or is a paired birth with one downward G_i, one lateral C_(i+2), and one same-index D_i lateral or upward. A D nonbirth has a descending D_i. These rules are stated for arbitrary height in the cited proof.

Assume D(G)<=6. A gated vertex has a port at distance h+2; every C or D has a port at distance h+1. Consequently all exterior vertices at heights <=4 are G by radius-four closure, height five consists only of C and D births, and there is no vertex at height >=6. Every vertex at height four has exactly one downward neighbor and two remaining neighbors either at height four or five. Let r_i denote the unique height-one neighbor of p_i.

## 1. Diameter forces an exact outer-layer rule

Take v of height four in gate j and choose i=j+2 or j-2. Any path from r_i to v through P has length at least 1+d_P(i,j)+4=7, by gating and the pentagon triangle inequality. A path of length <=6 avoiding P must change gates. G--G edges preserve their gate, so it must visit height five. From r_i to its first height-five vertex requires at least four edges, and from its last height-five vertex to v requires at least one. If it visits just one height-five vertex, that vertex would need downward neighbors in nonadjacent gates i,j, impossible by the star table. Hence it uses exactly one lateral edge at height five, has length exactly six, and ascends monotonically from r_i before that edge. Each such route is unique for its chosen lower neighbor at the first height-five vertex, since the downward gate path is unique.

A D_j upper neighbor of v supplies exactly one such route for each of i=j+2,j-2: a pure birth via its two different-index D neighbors; a paired birth via the two descending gates of its C partner. A C_j upper neighbor supplies exactly the route for i=j-2, and C_(j-1) exactly the route for i=j+2. These are all upper types incident to v. Diameter and geodetic uniqueness therefore force exactly one of these two local configurations:

* one D_j upper neighbor and one horizontal G_j neighbor;
* two C upper neighbors, one C_j and one C_(j-1), with no horizontal edge.

In particular no height-four vertex has two D upper neighbors or one D and one C.

## 2. Paired births cannot occur

Suppose d is a paired D_j at height five. Its same-index D neighbor d' is lateral, since there is no height six; it too is paired (a pure birth has no same-index lateral neighbor, and nonbirths require a lower D). The two C partners of d,d' are C_(j+2). The height-five vertices at distance <=2 from d are among d,d', and these two C partners. Indeed the only other first neighbor is its downward G_j, which by Section 1 has exactly one upper neighbor.

Pick i=j+1, adjacent to j on P. For every p in P, d(r_i,p)+d(p,d)>=7, using the displayed D profile and gated r_i. A path of length <=6 from r_i to d thus avoids P. Its first height-five vertex is reached after at least four edges, so is among the four listed vertices. If reached in exactly four edges, its preceding lower vertex is in gate i; if reached in five or six edges, the portion before first visiting height five still consists solely of G_i. In every case that first vertex must have a descending G_i neighbor. But the listed vertices have descending gates only j,j+2,j-2. This contradiction excludes paired D births, and then excludes C births (each needs a paired D partner).

Every height-five vertex is now pure D. Every height-four vertex has exactly one D upper neighbor and one same-gate horizontal neighbor. Thus the latter edges form a perfect matching within each gate's height-four layer.

## 3. Each gate is a full binary tree through height four

Below height five, unique downward parents make each gate a rooted tree with possible same-height edges. Height one contains a single vertex; height two consists of its two children, which cannot be adjacent (triangle). Height three has four children in two sibling pairs. Any horizontal edge at height three must join distinct sibling pairs, forming a pentagon Q through the height-one root. At most one such edge is possible, because every such pentagon contains that root and distinct pentagons are disjoint.

Suppose it joins parents A_0,B_0 from the two pairs (A_0,A_1),(B_0,B_1). Then A_0,B_0 have one height-four child each, and A_1,B_1 have two each. Let x be the sole child of A_0. Its compulsory horizontal matching partner cannot be:
* a child of B_0: the edge would create a 4-cycle via A_0--B_0;
* a child of A_1: the edge would create a pentagon through A_0 and the parent of A_0,A_1, intersecting Q;
* a child of B_1: the edge would create a 6-cycle via A_0--B_0, the parent of B_0,B_1 and B_1.

There is no other leaf in that gate. This contradiction eliminates every height-three horizontal edge. Therefore the vertices of each gate at heights 1,2,3,4 are a complete binary tree with 1,2,4,8 vertices, plus a perfect matching M on its eight leaves. The five pure D sets above the leaves each have eight vertices, and every pure D vertex has exactly one neighbor in each of the two gates obtained by adding or subtracting 2. The putative graph would have exactly 5+5*15+5*8=120 vertices, but no such graph is geodetic.

## 4. A local matching contradiction

Fix one gate S, the 15-vertex tree with its leaf matching. For two leaves of S, any path using P has length at least eight, because both have height four. Any simple path avoiding P which exits S and later reenters it has length at least seven: the first exit and next reentry are through distinct pure D vertices of the same gate, using one edge each. In the height-five graph, a simple path follows a consistent direction around the five gate labels (the two lateral neighbors have opposite labels), so a route between distinct D vertices of one gate needs at least five lateral edges if it stays at height five. If it enters another gate's lower sector before reentry, it needs at least two lateral edges plus at least one excursion of length three (down to one leaf, move to a distinct leaf, and ascend; each leaf has only one D neighbor). Thus the segment between the two D vertices has length at least five in either case. In particular a pair of leaves with two shortest S-paths of length four or five remains tied in the host.

Partition S's leaves into two halves of four by their height-two ancestor, each half into two sibling pairs. No M-edge joins siblings (triangle). Two M-edges internal to one half would create distinct pentagons sharing its height-two root, prohibited. Since the number of crossing matching edges is 4-2k in each half, both halves have the same internal edge count k, either zero or one.

Case k=0. Pick a sibling pair u,v in the second half and write x=M(u),y=M(v) in the first. The leaves x,y cannot be siblings, since the two matching edges and the two sibling tree paths would make a 6-cycle. Their tree path in S has length four; the path x--u--parent(u)--v--y also has length four. There is no S-path of length <=3: a tree-only path has length at least four, one matching edge crosses halves and cannot return in the available length, and two matching edges need an intervening tree path between distinct leaves of length at least two. So the two displayed paths are tied geodesics, a contradiction.

Case k=1. In the first half, the internal matched pair joins one leaf from each sibling pair; call the two remaining leaves A,B. In the second half similarly call the remaining leaves C,D, numbered so that the crossing matches are A--C and B--D. Within either half the two remaining leaves have tree distance four, and any route using its sole internal matching edge has length at least five (two tree edges to each endpoint of that matching edge). In S the two routes from A to D through A--C and through B--D both have length five. Any route of length <=4 cannot pass the tree root (each endpoint is three levels below it, and matching edges are horizontal); if it avoids the root it must use an odd number of crossing matching edges, hence exactly one because only two exist and the path is simple. The within-half lower bounds then give length at least five. Again the two routes are tied geodesics in S and in the host.

Both cases contradict geodeticity. This proves the diameter-six exclusion, including all smaller diameters, under the stated prior hypotheses.

## Status

This advances the low-girth part of the original cubic-block question beyond the previous diameter-five theorem. The proof is entirely analytic; it is conditional on the earlier radius-four gating and profile results, which still require independent review, as does this implication. Girth seven at diameter six, larger diameters, triangle-containing mixed blocks, and the unrestricted classification/finiteness remain unresolved. No original-solution count changes.
