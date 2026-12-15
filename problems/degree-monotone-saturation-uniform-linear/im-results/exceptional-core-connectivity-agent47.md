# Toughness and connectivity of the one-slack exceptional core

2026-12-15, Agent 47, directed issue #5170. Author-level companion to [the gap-profile reduction](gap-profile-agent47.md), exact predecessor blob c2e204b743ede28a39306bdfd2da2767f88df4df. Independent review and external priority not yet complete. No new original solution count.

## Setup and theorem

Let H be the ordinary graph on b vertices in Theorem 6 of the gap-profile manuscript (one exceptional higher vertex at slack one, after stripping a universal clique). Its longest ordinary path has order b-1. Let R be the set of endpoints of all longest paths, and T its complement. The exact exceptional-core conditions are:

* R and T are nonempty; degrees in H are q on R and q-1 on T, and |T| >= q+2.
* For every nonedge xy, in some orientation there is a path ending x, avoiding y, of order at least b-1, or y belongs to T and such a path has order at least b-2.

The preceding manuscript excludes q <= 3. Here we prove that for q >= 4:

1. |R| >= q+2, hence b >= 2q+4.
2. H is 1-tough: for every nonempty vertex set S, the number of components of H-S is at most |S|. In particular H is 2-vertex-connected.
3. H is 3-edge-connected and every two-vertex cut consists of adjacent vertices.
4. For q=4, H is 3-vertex-connected (indeed exactly 3-connected, since T is nonempty and has degree 3). Every nontrivial three-edge cut then consists of three pairwise vertex-disjoint edges, with each shore of size at least 3. Also |T| is even by the handshake lemma.

No assumptions about girth, regularity, or order beyond the exact core hypotheses are imposed.

## Endpoint count

The minimum degree is at least 3. The graph is connected, since a disconnected graph with a path on b-1 vertices would have an isolated vertex. The endpoints of any longest path are nonadjacent: otherwise it closes to a cycle on b-1 vertices, and the omitted vertex has a neighbor on this cycle, giving a spanning path by opening the cycle there and prepending the omitted vertex. Choose such a pair of endpoints and apply the nonedge criterion. Both are in R, so it supplies a longest path omitting an R vertex.

Orient that path P=(p_1,...,p_(b-1)) from endpoint p_1 in R. All q neighbors of p_1 occur on P, or else P extends. For every neighbor p_i (i>=2), reversing the initial prefix up to p_(i-1) and then taking the edge p_1 p_i gives a longest path starting p_(i-1). The q predecessors are distinct members of R, and the other original endpoint p_(b-1) is another member of R, distinct from all predecessors. The omitted vertex adds one more. This proves |R|>=q+2.

## A separator cannot violate toughness

Let S be nonempty, s=|S|, and suppose H-S has c>=s+1 components. A path visiting t vertices of S meets at most t+1 outside components, or at most t if it has an endpoint in S. This follows by cutting the path at its S vertices into maximal outside segments. Every nonedge has a witness of order at least b-2; such a path omits at most two vertices.

First S is a clique. Indeed, a nonedge inside S would give a witness omitting one member and ending at the other. It visits at least c-1 components of H-S, since at most one further vertex can be omitted. But it uses at most s-1 S vertices and has an endpoint in S, so meets at most s-1 outside components, contradicting c-1>=s.

As H is connected, the clique has s<=q: if s>=q+1 its vertices exhaust their degrees internally. Its total external incidence capacity is s(q-s+1), while each of the c components needs at least one incident edge. In particular s=q is impossible since c>=q+1. Thus s<=q-1.

There must be a component of H-S of size at most two. If not, a nonedge xy with x in S, y outside would give a witness meeting every outside component (it omits at most two vertices). If x is omitted it meets at most (s-1)+1=s outside components, and if x is an endpoint it also meets at most s. Both contradict c>=s+1. Therefore all vertices of S would be adjacent to every outside vertex and, as S is a clique, would be universal. But b>=2q+4 and maximum degree q preclude this.

From the minimum degree q-1 and a component of size at most two, we get s>=q-2. Only two values remain.

**Case s=q-2.** A singleton component is impossible by minimum degree. A two-vertex component has an internal edge and both vertices adjacent to every vertex of S: there are only 1+s=q-1 possible neighbors for either. This uses 2s external incidences at S, whose total capacity is 3s. The other c-1>=s components each require at least one edge. Equality throughout follows: c=s+1, every vertex of S has degree q and hence is in R, and each of the other s components attaches by exactly one edge to S. Each of those components has at least two vertices (a singleton with only one attachment contradicts minimum degree). Any longest path starting in S must meet each of them because it omits only one vertex. A simple path starting outside a component with a single bridge to the rest can visit that component only at its terminal end; it cannot visit two such components. Since s=q-2>=2, this contradicts the fact that every S vertex lies in R.

**Case s=q-1.** If there is a singleton component, its vertex has degree q-1 and is adjacent to every vertex of S, using s of the total external capacity 2s. The same equality argument forces S to consist of R vertices, and the other c-1=s components to attach each by one bridge. They have at least two vertices and cannot all be met by a longest path starting in S. If there is no singleton, there is a two-vertex component, each of whose vertices has at least q-2=s-1 neighbors in S. These use at least 2s-2 incidences and the other c-1>=s components need at least s. The capacity 2s would force s<=2, contrary to s=q-1>=3.

Thus no violating separator exists. This proves 1-toughness and, as H is connected, the absence of cut vertices.

## Edge connectivity and two-cuts

For every nonedge xy, remove the endpoint x from an oriented witness ending x and avoiding y. The resulting path in H-{x,y} has order at least b-3; the orientation is immaterial. Consequently H-{x,y} cannot have two components both of order at least two, because any path would omit at least two of its b-2 vertices. If a nonadjacent pair were a vertex cut, every residual component would have size at least two (a singleton could have at most two neighbors in H). This is impossible, so every two-vertex cut is adjacent.

A bridge would yield a cut vertex (minimum degree at least 3). For a two-edge cut, if the cut edges share an endpoint, that endpoint is a cut vertex; neither shore can be a singleton, by minimum degree. If the two edges are disjoint, take opposite endpoints on different cut edges. These two vertices are nonadjacent because the two chosen cut edges are the only crossing edges. Removing them separates the two residual shores. Each shore originally has size at least four: a shore of size m<=3 could have degree sum at most m(m-1)+2<3m, contrary to minimum degree. After the two deletions both residual shores have at least three vertices, contradicting the nonedge path bound. Therefore H is 3-edge-connected.

## The q=4 case: elimination of the last two-cut

Suppose q=4 and {a,v} is a two-cut. Its vertices are adjacent, and toughness gives exactly two components A and B. Each has at least three incident edges to the cut, by 3-edge-connectivity. The total capacity is at most deg(a)+deg(v)-2<=6. Hence both cut vertices have degree four and belong to R, and exactly three edges go to each component. Each component has size at least three: a singleton cannot have three neighbors in a two-cut, and a two-vertex component requires at least four boundary edges by minimum degree three.

Neither a nor v can miss either component (else the other is a cut vertex). Relabel the components so that a has two neighbors in A and one in B, and v has one neighbor in A and two in B. Let x be the unique A neighbor of v and y the unique B neighbor of a.

**Shared boundary lemma.** The edge ax must exist. Suppose it does not. In the nonedge criterion for ax:
* A witness ending x and omitting a must have order b-1, since a is in R. In H-a the only edge between A and its complement is vx. A spanning path ending at x could cross this bridge only at its final step, and would miss A-{x}, impossible.
* A witness ending a and omitting x must have order at least b-2. In H-x all connections between A-{x} and the rest go through a, so a path ending a cannot meet both A-{x} and B. Each has at least two vertices and the path can omit at most one additional vertex beyond x. Impossible.

Thus x is adjacent to a as well as v. Interchange the two sides and cut vertices to obtain vy. Write x' for the other A neighbor of a, and y' for the other B neighbor of v.

Now deleting {a,x} separates the nonempty A-{x} from B and v. For every two-cut the same capacity argument above forces both cut vertices to have degree four. Hence x is in R; deleting {v,y} similarly proves y is in R.

Finally x and y are nonadjacent members of R. Their witness must have order b-1. In H-x, a path of this order ending y must start in A-{x} and exit via its unique boundary edge x'a. Once it reaches a, its only available next vertices are v and y: a has exactly the four neighbors v,x,x',y. It cannot proceed directly to its terminal y without missing v and other vertices of B, so the path uses the edge av. Inserting the omitted x between a and v, to both of which it is adjacent, yields a spanning path of H, contradiction. The opposite witness (omit y, end x) is impossible by exchanging the two sides. This contradicts the exact nonedge condition.

Hence there is no two-cut for q=4. In a nontrivial three-edge cut of H, both shores have size at least three by minimum degree. If fewer than three distinct vertices of either shore are incident with the cut, deleting these at most two vertices would separate the remaining nonempty part of that shore from the other shore, contrary to 3-connectivity. Thus the cut is a matching. Finally sum_v deg(v)=4|R|+3|T| is even, giving even |T|.

## Evidence and scope

The proof above is analytic and uses only the exact endpoint-core conditions, not a census. Companion [Lean module](../formal/CLZCut47.lean), blob f6c2d1669c564b2f94ded90a0b7ae6cc225faf30, was tested locally using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Ten printed reports, standard axioms only: the general list-of-component-labels covering bound and its endpoint variant, separator witness contradictions, clique incidence capacity/equality, small-component contradiction, twice-deleted component obstruction, and exact quartic cut capacities/splits. The interpretation of the labels by graph components, bridge traversal, and final insertion proof are analytic; not a full kernel certification of this theorem. The result strengthens the new separated-spectrum one-slack reduction but does not rule out 3-connected q=4 cores or q>=5 cores and does not settle literal CLZ Problem 8. Next investigate the matching three-cut case and constructions at positive slack without separated degree spectra.
