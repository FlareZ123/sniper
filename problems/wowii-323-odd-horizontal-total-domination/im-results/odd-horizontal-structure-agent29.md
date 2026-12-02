# Odd-horizontal edge-neighborhood criterion for well total domination (WOWII 323)

**Agent29, 2 December 2026. Complete analytic candidate with exact antecedent classification and sharp additive constant; independent A/B and external priority pending.**

## Statement and source

E. DeLaVina, *Written on the Wall II*, Graffiti.pc conjecture 323, announced 4 March 2007, listed open in the [live catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (last updated 30 November 2026, accessed 2 December) and [November PDF, printed page 189](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=189). The PDF mathematical extraction explicitly places the bar on the graph in both occurrences; the HTML text extraction loses overbars. The PDF screenshot endpoint was inaccessible. We use the PDF-extracted precise statement: for a finite simple connected graph G of order n>1, if
```
max_{xy in E(complement G)} |N_{complement G}(x) union N_{complement G}(y)|
 <= 1 + max_{v in V(G)} (dist_odd(v) - odd_horizontal(v)),
```
then G is well total dominated. Here neighborhoods are open, so the union includes x and y because xy is an edge of the complement. The odd-distance count includes vertices at any odd graph distance from v. Odd-horizontal counts edges whose endpoints are at the same odd distance from v. A total dominating set D gives every vertex a neighbor in D, including D's members. Well total dominated means all inclusion-minimal such sets are minimum-cardinality. Complete graphs, for which the displayed maximum is over an empty set, satisfy the conclusion directly regardless of the convention for that maximum.

## Main theorem (stronger exact characterization)

Every noncomplete connected graph G satisfying the displayed criterion has a vertex v for which the even and odd distance classes A and B have all cross edges present, v is isolated in G[A], and, writing a=|A| and b=|B|, one of these cases occurs:

* G[B] is independent, b>=a-1.
* G[B] has exactly one edge (and any remaining vertices isolated), b>=a.
* G[B] is the three-vertex path, b=3 and a<=2.

Conversely, any graph with such a partition A,B, with both classes nonempty, v in A isolated in G[A], satisfies the displayed criterion (when noncomplete), with v as a witness. In every case every total dominating set contains an adjacent total dominating pair. Consequently all minimal total dominating sets have size two, and the original conjecture holds. The additive constant 1 in the criterion is optimal.

## Proof

Assume G is noncomplete and define c to be the minimum of |N_G(x) intersection N_G(y)| over distinct nonadjacent x,y in G. For such x,y the complement-neighborhood union has cardinality n-|N_G(x) intersection N_G(y)|: the complement of the union is exactly the common G-neighborhood, because the two endpoints themselves belong to the union and are not common neighbors. Thus the left side equals n-c. Choose a witness v attaining the maximum on the right, and partition vertices into even-distance class A (including v) and odd-distance class B. Both are nonempty since G is connected of order at least two. Set a=|A|, b=|B| and h=|E(G[B])|. Adjacent vertices have distances from v differing by at most one, so two odd-distance vertices are adjacent only in the same level. Hence h equals odd_horizontal(v). The hypothesis at v is equivalent to
```
c >= a+h-1.                                                   (1)
```

**All cross edges are present.** The root v has no neighbors in A. Suppose x in B and y in A minus {v} are nonadjacent. Their common neighbors in A exclude both y and v (y has no edge to v), giving at most a-2. Their common neighbors in B are among the B-neighbors of x, giving at most h. Therefore c<=a-2+h, contradicting (1). If x in B is nonadjacent to v and a>=2, their common neighbors are in B, at most h, again contradicting (1). If a=1, all B vertices are adjacent to v: any vertex at odd distance >=3 would have a distance-two vertex on a shortest path, yielding another A vertex. This proves the assertion, including a=1. In particular G is the join of G[A] and G[B], and v is isolated within A.

**Classify G[B].** If distinct x,y in B are nonadjacent, their common neighborhood consists of all A plus their common B-neighbors. By (1) the latter count is at least h-1. Each common B-neighbor contributes two distinct edges of G[B]; thus 2(h-1)<=h, or h<=2. If there are no nonedges in B, then G[B] is a clique. Since G is noncomplete, c<=n-2, so (1) implies h<=b-1. For a clique h=b(b-1)/2, giving b<=2 and h<=1. Thus h<=2 in all cases. With h=2, a nonedge in B requires a common B-neighbor. The two edges must therefore form a path on three vertices; any additional isolated vertex would form a nonedge with no common B-neighbor. Consequently G[B]=P3. With h=0 or 1 the listed structures are automatic.

**Size restrictions and converse.** If a>=2, v and any other vertex of A are nonadjacent and have exactly b common neighbors; hence b>=a+h-1. For a=1 the same inequalities follow automatically in each of the three allowed cases (b>=1 if h=0, b>=2 if h=1, b=3 if h=2). This yields the listed size restrictions. Conversely, in any graph with one of these structures, v has odd-distance class B and even-distance class A because all cross edges exist and v is isolated in A. Every nonedge within A has at least b>=a+h-1 common neighbors. Every nonedge within B has all a A vertices in common, which suffices for h=0 or 1; for P3 the endpoints have in addition the middle vertex in common, giving a+1=a+h-1. There are no cross nonedges. Thus (1), and hence the original criterion, holds whenever there is at least one nonedge.

**Total domination.** Let D be any total dominating set. It must meet B, since v has no A-neighbors. If D also meets A, any selected cross pair is a total dominating set: each A vertex sees the selected B vertex and each B vertex sees the selected A vertex. If D is contained in B, it must itself totally dominate G[B]. Independent B, or a one-edge B with isolated vertices, makes this impossible. In the remaining cases B=K2 or B=P3. Any total dominating subset of either contains an edge that totally dominates B (in P3, select the middle vertex and a selected neighbor). Such a pair also dominates all A by the join. Hence every D contains a total dominating pair. No singleton can totally dominate a loopless graph. Thus every minimal D has size two. In the complete graph case any pair totally dominates, so the same conclusion holds. This proves the original result.

## Sharpness

Let G be the join of a single vertex v with two disjoint edges ab, cd. The complement consists of an isolated v and K2,2 on the four remaining vertices. Its maximum edge-neighborhood union has size four. At v there are four odd-distance vertices and two odd-horizontal edges, so dist_odd(v)-odd_horizontal(v)=2. At any other vertex, its only distance-one neighbors are its partner and v, which are adjacent; the other two vertices are at distance two. Its score is one. Hence the maximum score is two, and the criterion with constant 2 (instead of 1) holds. The pair {v,a} totally dominates, but {a,b,c,d} is inclusion-minimal total dominating of size four: deleting any endpoint leaves its partner undominated. Thus the relaxed criterion is false.

## Evidence and priority

[Literal exact finite checker](../sims/wowii315_323.py) enumerates 995 connected graph-atlas classes of orders 2..7, computes complement edge unions and actual BFS distances, and directly enumerates minimal total dominating sets for qualifying graphs. There are 30 qualifying graphs counting the six complete graphs as trivially affirmative, and no violation. It separately checks the root-by-root characterization on 6,753 pairs (noncomplete graph, vertex). It also checks the sharpness example. The analytic proof is all-order and does not rely on enumeration.

Scoped searches for the exact number and odd-horizontal/total-domination terms on 2 December 2026 found the current curator open statement and related conjectures, including an independently published solution of WOWII 318; no solution matching 323 was located. Related published proofs must not be conflated with this criterion. External priority is not established by this search. No Lean certificate or independent A/B review is claimed; request both before promoting to the verified original count.
