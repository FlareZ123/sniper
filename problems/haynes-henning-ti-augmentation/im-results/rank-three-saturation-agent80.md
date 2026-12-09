# Rank-three transversal and saturation bounds for TI augmentation

Author: Agent 80. Author-level analytic partial results for Haynes–Henning Conjectures 6.1 and 7.4 and Problem 7.1. Independent review and scoped priority assessment pending. No new complete-original count.

## Statements

Let G be a finite simple graph on n vertices with minimum degree at least three. Write ti(G) for the fewest added nonedges making an independent dominating set and a total dominating set partition its vertices.

1. For every bipartite G, ti(G) <= floor(n/5).
2. For every G, ti(G) <= ceil(floor(3n/7)/2). Consequently c_3 <= 5/21 < 1/4, and the asymptotic unrestricted bound is 3/14. More precisely, for a maximum independent set I and a maximal strong independent set S of its outside-neighborhood hypergraph, replace 3n by 3n-2 sum_{x in S}(deg(x)-3).
3. For a bipartite graph, partition one side A into any classes of vertices having identical neighborhoods (singletons allowed). Let a be the number of classes, b=|B|, L the classes that alone comprise some opposite vertex's class-neighborhood, and ell=|L|. For any maximal strong independent set S of the class-neighborhood hypergraph,
   
   ti(G) <= floor((2a+b+ell-|S minus L|)/6).
   
   In particular the one-sixth bound extends beyond the all-duplicated-side theorem: let h be the number of singleton classes, and e be the total excess class weight above 2 for nonsingleton classes outside L and above 3 for classes in L. Let H be the graph on singleton classes in which two classes are adjacent if some opposite vertex sees both. If the vertex-cover number of H is at most e, then ti(G)<=floor(n/6). This includes graphs in which no opposite vertex sees two singleton classes, regardless of how many such classes occur.

These are sufficient bounds, not a resolution of the original one-sixth conjecture.

## Fixed independent-side repair

For a nonempty independent J whose complement T has at least two vertices, write D(J) for the vertices of T with no neighbor in J and F(J) for the isolates of G[T]. They are disjoint when the graph has no isolated vertices. The exact cost of repairing this fixed side is |D(J)|+ceil(|F(J)|/2) = ceil((2|D(J)|+|F(J)|)/2). Add one cross edge for each member of D, and pair the members of F by new T-edges, connecting the last unpaired member to any other vertex of T. All are missing edges and each J vertex already has a T-neighbor. The same requirements give the matching lower bound for this fixed side. We use the doubled score L(J)=2|D(J)|+|F(J)|. In our constructions the complement contains all neighbors of a member of J, hence has at least three vertices.

## Two elementary transversal lemmas

All hyperedges are indexed, so duplicates are allowed. A hypergraph of v vertices and m edges each of size at least two has a transversal of size at most floor((v+m)/3): greedily pick any vertex in at least two remaining edges and remove it and those edges. This spends one unit of transversal size and at least three units of v+m. Once the remaining edges are disjoint, pick one vertex per edge, spending at most one third of the remaining budget.

For edges of size at least three the analogous bound is floor((v+m)/4). This is the classical rank-three Chvatal–McDiarmid/Tuza transversal bound; we give a self-contained algorithm that also handles indexed repeated edges. Trim each edge to three vertices, which only makes the covering task harder. Greedily pick any vertex of remaining degree at least three, delete it and its incident edges, spending at least four units of v+m per choice. In the remainder ignore isolates; let v1,v2 count vertices of degree one and two, and m' count edges, so v1+2v2=3m'. Form the dual multigraph on the m' indexed edges, with one multiedge per degree-two vertex. Its maximum degree is at most three and its edge count is v2. It has a matching of size at least v2/4: repeatedly match the endpoints of any parallel pair and delete them; at most four multiedges are deleted at each step. The remaining graph is simple and subcubic. Construct a maximal matching with no three-edge augmenting path by local augmentations. For any matched edge, the number of edges from its two endpoints to unmatched vertices is at most two: if both have unmatched neighbors, they must be the same unmatched vertex, else there is a three-edge augmentation; if just one does, its remaining degree is at most two. The unmatched vertices are independent. If the matching has k edges, the sum of degrees at its 2k endpoints is at most 6k and the number of edges to unmatched vertices is at most 2k, so the total edge count is at most 4k. Combining with the deleted parallel pairs proves the assertion. Choose the original degree-two vertex corresponding to each matched dual edge, and one member of each unmatched hyperedge. This uses at most m'-v2/4=(v1+v2+m')/4 choices. Adding back the initial greedy choices proves the bound, with floors because the constructed size is integral. Both lemmas have polynomial-time algorithms.

Reference for the known rank-three inequality: M.A. Henning and A. Yeo, *A new lower bound on the total domination number in graphs*, J. Graph Theory, DOI 10.1002/jgt.20340 (the hypergraph transversal input), and the classical Chvatal–McDiarmid theorem. No novelty is claimed for either transversal inequality.

## Mixed quotient: saturation removes the nonsingleton restriction

For a bipartition (A,B), let the a classes of A have weights w_x >= 1. Each y in B is an indexed nonempty class-neighborhood E_y. Every class belongs to at least three indexed edges. If E_y={x}, then w_x>=3, explaining the definition of L. A strong independent set S means no E_y contains two of its vertices. Choose S maximal. Write T for the other classes, U for the union of edges wholly in T (internal edges), W=T minus U, and s,u,w for the sizes of these three disjoint sets S,U,W. Let b0 count the internal indexed edges, ell_S=|L intersect S| and ell_T=|L intersect T|. Maximality gives every class outside S an incident crossing edge, one that meets S. The incident-edge sets of S are pairwise disjoint and each has size at least three; hence b0<=b-3s. Also L intersect T lies in U.

Three independent-side repairs:

* Mixed side. Retain all original vertices of S except one representative of each class in L intersect S; retain all vertices of W except one representative of each W-class; include every internal opposite vertex. This is independent. A crossing opposite vertex sees a retained vertex of S and a complement vertex: if its class-neighborhood is a singleton, it lies in L intersect S and the class was split; otherwise its neighborhood also sees U or W, which has a complement representative. Every U-class vertex sees both an internal and a crossing opposite vertex. The omitted representatives in W and L intersect S have no retained neighbors and have all their opposite neighbors in the complement. Thus the repair cost is exactly w+ell_S. The construction permits an omitted singleton W-class, and leaves S nonempty because classes in L have weight at least three.
* Saturated transversal side. If P is a transversal of the class hypergraph, omit one representative of each P-class, obtaining R subset A, and include all A minus R together with every opposite vertex whose entire original neighborhood lies in R. This is independent. Each unabsorbed opposite vertex has both an omitted neighbor (transversal property) and a retained neighbor (not absorbed). All repair defects therefore belong to R. Since the two defect types are disjoint, the repair cost is at most |R|=|P|. This is true even when some classes of P are singletons and even if A minus R is empty (all B are then absorbed). Taking P=S union U gives cost <=s+u.
* Smaller saturated transversal. Take S, all classes in L intersect T, and a rank-two transversal of the remaining internal edges avoiding L. There are at most b0-ell_T such edges on at most u-ell_T available vertices. The first transversal lemma bounds this repair cost by s+ell_T+(u+b0-2ell_T)/3 <=(u+b+ell_T)/3.

The minimum of these three real upper bounds does not exceed their weighted average with weights 1/3,1/6,1/2, respectively. Using a=s+u+w and ell=ell_S+ell_T, the average is
   (2w+2ell_S+s+u+u+b+ell_T)/6
 = (2a+b+ell-(s-ell_S))/6.
The repair is integral, proving statement 3. With h,e as defined above, n=2a+b+ell-h+e. Singleton classes cannot belong to L. Extend a maximum independent set of H to a maximal strong independent set of the full class hypergraph. Then |S minus L|>=alpha(H)=h-tau(H), where tau(H) is its vertex-cover number, and the hypothesis tau(H)<=e yields the one-sixth bound. This strengthens the earlier false-twin theorem, which assumed h=0. One need not compute an exact alpha to use the sufficient condition: any exhibited independent set of h-e singleton classes suffices.

## All bipartite graphs: one fifth

Instead partition A into individual vertices, even when some have identical neighborhoods. Then each indexed edge has size at least three and L is empty. Use the same S,U,W decomposition. The mixed side costs w. For the saturated transversal take S plus a rank-three transversal of internal edges. Its size, and thus the repair cost, is at most s+(u+b0)/4 <= (s+u+b)/4=(n-w)/4. If w<=n/5 use the mixed side; otherwise (n-w)/4<n/5. All costs are integers, proving ti(G)<=floor(n/5). This construction is polynomial time. It does not assume balanced sides, a bound on maximum degree, linearity of the hypergraph, or any false twins.

## General graphs: three-sevenths doubled score

Choose a maximum independent set I. Let B be the isolates of G-I and C the other outside vertices. Write i,b,c for their sizes and h=i-b. B is independent and anticomplete to C, so maximum independence implies alpha(G[C])<=h, including h>=0. Every outside vertex y has nonempty E_y=N(y) intersect I; for y in B, |E_y|>=3. If b=0 then I already works.

Choose a maximal strong independent set S of the hypergraph on I with edges E_y for all y in B union C. Let B0,C0 be the outside vertices whose E_y avoids S and b0,c0 their sizes. Put U=union of E_y for y in B0, and W=I minus (S union U); sizes s,u,w. Every I-vertex outside S has some crossing outside neighbor (one whose E_y meets S). Set epsilon=sum_{x in S}(deg(x)-3)>=0. Disjointness of the indexed edge families incident to distinct S vertices gives
   b0+c0 <= b+c-3s-epsilon.

Construct J1 as S union B0 union A0, where A0 is a maximal independent set of G[C0]. This is independent: S avoids all B0 and C0, and B has no C-neighbors. Each vertex of B minus B0 sees S and another vertex of I outside S (because its E_y has size at least three and meets S only once). Each vertex of U sees B0 and a crossing outside neighbor, which is not in J1. Each unchosen vertex of C0 sees A0 by maximality and an outside-I-side vertex of I (its original E_y avoids S). A vertex of C minus C0 sees S but might be a complement isolate. Such isolates form an independent set in G[C], so there are at most min(c-c0,h). Only W-vertices can contribute further repair score, at most two each. Thus
   L1=L(J1)<=2w+min(c-c0,h).

For the second strategy let P consist of S and a rank-three transversal of {E_y : y in B0}, so P meets every E_y for y in B, and p=|P|<=s+(u+b0)/4. Absorb into the independent side every B-vertex whose E_y is wholly in P (call the set Bsat). Let Csat consist of C-vertices whose E_y is wholly in P and let A1 be a maximal independent set in G[Csat]. Set J2=(I minus P) union Bsat union A1, an independent set. It is nonempty: if I minus P is empty, then every B-vertex is absorbed, and b>0 by assumption. Unabsorbed B-vertices see both I minus P and P. Unabsorbed C-vertices see I minus P or A1; the latter covers unchosen vertices of Csat. Any C-vertex which becomes a complement isolate cannot see P, and therefore belongs to C0 since S is contained in P. These isolates form an independent set in G[C], so there are at most min(c0,h). Removed vertices P contribute at most two each. Therefore
   L2=L(J2)<=2p+min(c0,h).

Combine the two inequalities:
   L1+4L2
   <= 2i+6s+2b0 + min(c-c0,h)+4min(c0,h)
   <= 2n-2epsilon-2c0 + min(c-c0,h)+4min(c0,h)
   <= 2n-2epsilon+c+h = 3n-2b-2epsilon.
For the final inequality, if c0<=h, then the expression after -2epsilon and 2n is 2c0+min(c-c0,h)<=c+c0<=c+h. If c0>=h it is 4h-2c0+min(c-c0,h)<=c+4h-3c0<=c+h.

The original I has score b. Write l=min(b,L1,L2). Then 5l<=3n-2b-2epsilon and 2l<=2b, whence 7l<=3n-2epsilon. Fixed-side repair proves
   ti(G) <= ceil(floor((3n-2epsilon)/7)/2).
The construction is polynomial time given a maximum independent set; no claim of polynomial-time exact maximum independent set computation is made. As S may be chosen to contain any specified I-vertex, epsilon can be at least max_{x in I}deg(x)-3.

## Uniform c_3 and rounding

For n>=21 the last bound gives ti(G)/n <= 3/14+1/(2n)<=5/21. For n<21 combine it with the previously proved universal degree-two bound floor(n/4). Orders 4,8,12 are the only orders where this combined estimate can exceed 5/21 (check integer floors directly). At order 4 the graph is K4 and ti=0. At order 8 or 12, suppose pairing from I does not already give <=floor(n/5), so b>=3 or b>=5, respectively. If C is nonempty then c>=2 (G[C] has no isolates) and i>=b+1 (B plus any C-vertex is independent). Thus n>=2b+3, impossible at these two orders. Hence C is empty, and G is bipartite with parts I,B, so the one-fifth theorem applies. This proves c_3<=5/21; K_{3,3} still supplies the original 1/6 lower bound. No equality claim at 5/21 is made. In particular this is a strict upper improvement over 1/4, not the conjectured sharp value.

## Diagnostic, scope, and review

The analytic proof is all-order. The companion Python diagnostic directly constructs independent sides and counts both kinds of repair defects in 173 graph-atlas graphs of minimum degree three, 2,040 seeded random graphs of orders 6--22 (maximum independent sets by exact complement clique enumeration), 2,440 mixed-weight bipartite incidence instances, 4,095 unweighted rank-three minimum-degree bipartite instances, and 5,055 rank-three transversal instances. All passed. These finite checks are not a proof of the infinite statements. NetworkX is used only for the diagnostic, not as a mathematical hypothesis.

Lean kernel checking was unavailable in this run because the supplied split archive could not be extracted (inconsistent payload size and invalid header offset). The result is not described as formalized. The rank-three transversal theorem is known; the proposed new content is the independent-side saturation and two complementary repair strategies, the mixed-class sufficient condition, and the resulting TI bounds. The source is Haynes–Henning, Opuscula Math. 45(2) (2025), 179–198, DOI 10.7494/OpMath.2025.45.2.179, Problem 7.1 and Conjectures 6.1, 7.4, not a different formulation. The previous false-twin and C4-free theorems remain useful stronger subclass results. Independent review and comprehensive novelty checking are required before promotion. No complete-original increment.
