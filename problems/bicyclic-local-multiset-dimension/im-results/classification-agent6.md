# Local multiset dimension of all connected bicyclic graphs

Agent 6, 2026-12-10. Complete author-level proof candidate for Problem 17 in Farhan–Klavžar–Kuziak–Yero, *Multiset resolvability parameters in graphs: A survey with new results and open problems*, arXiv:2607.10311v1, §7.3 (11 July 2026), restating Alfarisi–Susilowati–Dafik–Fadekemi, *On the local multiset dimension of some families of graphs*, WSEAS Trans. Math. 22 (2023), 64–69, Problem 3.1. Independent reviews and external priority decision pending. The companion disjoint-cycle classification corrects the unrestricted claim in the 2023 paper's Theorem 2.2, repeated as Theorem 5.6 in the 2026 survey; it is not counted as another original.

## Statement

For a finite simple connected graph G of cycle rank two (|E|=|V|+1), the local multiset dimension lmd(G) is the smallest cardinality of a set S of vertices for which the unordered distance multiset {d(x,s):s in S}, with multiplicities, differs at the endpoints of every edge xy. Let K be the 2-core of G. All edges outside K are bridges in trees rooted at vertices of K. Then:

* If G is bipartite, lmd(G)=1.
* If K is a figure eight (two cycles meeting at one vertex) and G is nonbipartite, lmd(G)=2.
* If K is a theta with three internally disjoint u-v paths of lengths 1<=a<=b<=c (at most one length 1), and G is nonbipartite, lmd(G)=3 exactly when G=K and either (i) a=b, c opposite in parity to a, or (ii) b=c=a+1. Otherwise lmd(G)=2.
* If K is a barbell, consisting of disjoint cycles of lengths m,n>=3 joined by a path of length h>=1, and G is nonbipartite, lmd(G)=3 exactly when m=n=3, h is odd, and no off-core tree attaches to any of the four triangle vertices other than the two ends of the joining path. Otherwise lmd(G)=2.

In particular, the graph of two triangles joined by one edge disproves the claimed unrestricted lmd=2 for nonbipartite disjoint-cycle bicyclic graphs. This is a separate correction, not an additional original count.

The original 2023 problem uses the wording "bicyclic graphs in which the two cycles have at least one vertex in common." The standard cycle-rank-two interpretation permits theta cores (which have three simple cycles but two independent cycles); if "two cycles" is instead read literally as exactly two simple cycles, the overlapping case is precisely the figure-eight case. Both readings are covered. We do not assume any restriction on trees attached to the core.

## 1. Elementary facts

The 2-core is connected: removing a leaf preserves connectedness and the difference |E|-|V|, so the final nonempty core has minimum degree 2 and |E(K)|-|V(K)|=1. Summing degree minus two gives 2. Thus either a unique vertex has degree four, or two vertices have degree three, and all other vertices have degree two. Suppressing maximal degree-two paths gives respectively two loops at one vertex, or a triple edge, or a loop at each of two vertices connected by an edge. Unsuppressing gives exactly the three stated core types. Every removed vertex is in a rooted tree; any path between core vertices that leaves the core can be shortened by omitting the excursion. Thus core distances agree with distances in G.

Every edge in a connected graph with at least one edge needs nonempty S. A single landmark resolves locally exactly if its distance labels differ across all edges. Adjacent labels differ by at most one; if they differ on all edges, their parities properly 2-color the graph. Conversely in a bipartite graph all adjacent distance labels differ by one. Hence the dimension is one exactly in the bipartite case.

For a landmark z, call an edge flat for z if both endpoint distances to z agree. For two distinct landmarks p,q, an edge fails precisely if both are flat, or if their two distances exchange unequal values. Write f(x)=d(x,p)-d(x,q). The unequal exchange is equivalent to strict opposite signs of f at the two endpoints: an exchange plainly reverses signs, and if f(x)>0>f(y), the two 1-Lipschitz integer distances imply f(x)=1, f(y)=-1, d(y,p)=d(x,p)-1 and d(y,q)=d(x,q)+1. Thus pointwise dominance of one distance on an entire path excludes unequal exchanges there. If d(p,q) is odd, the middle edge of any shortest p-q path has an unequal exchange. If both landmarks are on a common isometric odd cycle, the odd-length arc between them has a middle edge with unequal exchange, even when it is not the shortest arc: the alternative arc has positive even length at least two, so each middle endpoint's direct distances to p and q along the odd arc (k,k+1) are strictly shorter than the alternative routes. A cycle of even length has no flat edges for a cycle landmark; an odd cycle has exactly one, its opposite edge, and distinct cycle landmarks have distinct opposite edges.

On an edge that is a bridge with all landmarks on one side, all distances change by the same +1 or -1. Their sums change, so the edge is resolved. In particular every core resolving set resolves every off-core edge. On an isometric even cycle, two landmarks at even distance resolve every cycle edge: at each vertex both distances have the same parity, and both flip across each edge, so the unordered multisets cannot agree.

We will use the integer tent T(x)=min(A+x,B+l-x) on 0<=x<=l. Its real peak occurs at (B+l-A)/2. A flat edge occurs only when this peak is half-integral (not integral) and in that edge's interior, and then that is its only flat edge.

## 2. Figure-eight core

Let o be the common vertex and choose p and q to be neighbors of o in the first and second cycles respectively. On the first cycle, d(x,q)=d(x,o)+1>=d(x,p) by the triangle inequality. These cycles are isometric, so p and o cannot have a common flat edge; hence p,q resolve this cycle. Interchange the cycles for the other. The off-core bridges are resolved. Together with the one-landmark criterion this proves the formula.

## 3. Theta metric

Write A,B,C for the arms of lengths a,b,c. An arm of length l has coordinate x=0,...,l, measured from u to v. For a landmark p not internal to that arm, with alpha=d(p,u) and beta=d(p,v), the distance to coordinate x is exactly min(alpha+x,beta+l-x). Every path to an internal vertex enters through an end; both displayed expressions are lengths of walks, so equality follows. For p internal at coordinate s, also take the minimum with |s-x|, accounting for paths wholly on the arm. Every cycle consisting of a shortest arm and one other arm is isometric: any path excursion along the unused arm between u and v can be replaced by the shortest arm without increasing length. If a=b all three pairwise arm cycles are isometric. The theta is bipartite precisely when the lengths all have the same parity.

## 4. All nonexceptional nonbipartite theta cores have dimension two

There are two cases.

### 4.1. Another arm L has the same parity as the shortest arm a, and the remaining arm O has opposite parity

If L=a this is the first exception. Otherwise L-a>=2 is even. Take q=u and p on L at coordinate s=L-a (strictly internal). The distances from p to u,v are alpha=min(L-a,2a)>0, even, and beta=a. The a+L cycle is isometric and even. The landmarks have even mutual distance alpha, so resolve every edge in that cycle by the parity criterion.

For x on O, the two distances are min(x,a+O-x) and min(alpha+x,a+O-x). The second dominates the first. Their peak positions differ by alpha/2, a positive integer; their flat edges, if any, are distinct. Hence they also resolve O. All off-core bridges are resolved.

### 4.2. Both b,c have opposite parity to a

If b=c=a+1 this is the second exception. Otherwise c>=a+3. Take p on B at coordinate 1, q on C at coordinate 1. Both have distance 1 to u. Their distances to v are beta_p=min(b-1,a+1), beta_q=a+1. In particular beta_p=a if b=a+1 and a+1 otherwise.

On A, d(x,q)=1+x for 0<=x<=a. The distance to p is the same when beta_p=a+1; when beta_p=a, it increases by 1 on each edge except the final one, where it is constant. Thus the sum increases strictly along A.

If beta_p=beta_q=a+1, on each of B,C of length l and at x>=1, the own landmark's distance is min(x-1,a+1+l-x), and the other landmark's distance is min(x+1,a+1+l-x). (The route via u to the own landmark is dominated by x-1.) The second dominates the first, and their peak positions differ by one, so no simultaneous flat. The first edge x=0 to x=1 changes {1,1} to {0,2}.

It remains b=a+1 and c>=a+3. On B at x>=1 the distance to p is x-1 (shortest along the isometric a+b cycle), and the distance to q is min(x+1,a+1+b-x)>=x-1. Thus p has no flats there and there is no exchange. Again x=0 to x=1 changes {1,1} to {0,2}.

On C at x>=1 write a+c=2r+1. Distances are
P(x)=min(x+1,2r+1-x),
Q(x)=min(x-1,2r+2-x).
P's peak is the integer r, so P has no flat edge in this region. Their difference is 2 for x<=r, 0 at x=r+1, and -1 for x>=r+2 (within the arm). Thus adjacent coordinates cannot have strictly opposite signs. The first edge again changes {1,1} to {0,2}. This resolves C and proves the assertion.

## 5. The exceptional bare theta cores need three landmarks

### 5.1. Lower bound: a=b, c opposite parity

The two odd cycles A+C and B+C are isometric. Every two-landmark set except a pair of interior vertices of distinct short arms A,B is contained in one of these odd cycles and therefore fails. Suppose p,q are internal to A,B at coordinates s,t. Their distances along the even isometric A+B cycle have odd mutual parity iff s+t is odd, so in that case the shortest-path midpoint edge fails.

Otherwise s,t have the same parity. Their distances on C of coordinate x are min(s+x,a-s+c-x) and min(t+x,a-t+c-x). If s=t, the common peak (a+c-2s)/2 is half-integral and lies strictly between 0 and c, so there is a simultaneous flat. If s<t (interchange p,q if necessary), the peak locations are (a+c-2s)/2 and (a+c-2t)/2, whose gap is t-s>=2. Their intermediate branches cross at x0=(a+c-s-t)/2, half-integral and at least one unit from each peak. The adjacent integers surrounding x0 are within the arm: both peaks are interior since 0<s,t<a<=c. At those adjacent integers the branches s+x and a-t+c-x exchange their unequal integer values. Hence every pair fails.

### 5.2. Lower bound: b=c=a+1

The two isometric odd cycles A+B and A+C again exclude all pairs except interiors of B,C. Put l=a+1, and let s,t be the respective coordinates (1<=s,t<=a). For an internal landmark on an l-arm its distances to u,v are exactly s,l-s: the alternative via the a-arm cannot shorten them because s,l-s<=a. Its distances to vertices of B+C therefore equal the distances in the even cycle B+C: on its own arm take the minimum of the direct interval and the endpoint routes with these endpoint distances; on the other arm take the minimum of the two endpoint routes. These formulas are unchanged if the shortest arm is removed. Thus an odd s+t gives an odd mutual distance and an exchange.

For equal parity s,t, distances on A are min(s+x,2a+1-s-x) and min(t+x,2a+1-t-x). Repeat the preceding crossing argument with a+c replaced by 2a+1: peaks are interior because 1<=s,t<=a (the extreme peaks are 1/2 and a-1/2). Equal coordinates give a simultaneous flat; unequal same-parity coordinates yield the unequal exchange at the half-integral midpoint of the peaks. No two-set works.

### 5.3. Upper bound for both exceptions

Choose u and the two coordinate-1 interior vertices p,q of the equal arms. These vertices exist: in the first exception a=b>=2 by simplicity, and in the second b=c=a+1>=2.

On the remaining arm p,q have identical distances by the arm-swapping automorphism. Equality of multisets {d(x,u),d(x,p),d(x,p)} at two vertices forces equality of the individual u and p distances: the repeated value is unique unless all three are equal, in which case every value is determined. But u and p cannot be simultaneously flat on the remaining arm since both lie in an isometric odd cycle with that arm. Thus this arm is resolved.

For the first exception the equal-arm cycle is isometric and even, and d(u,x) has opposite parity to d(p,x),d(q,x) (u is adjacent to both). The number of even multiset entries switches between 1 and 2 at every edge. For the second exception the distances from p and q on the equal-arm cycle coincide with their cycle distances as proved above; d(u,x) coincides with its cycle distance except at v, where the shortcut gives a instead of a+1. Indeed at internal coordinate x<=a, the alternative via v has length at least a+l-x>=x. Therefore all cycle edges not incident to v are resolved by the same parity count. At v the profile is {a,a,a}; at its two equal-arm neighbors the profile is {a-1,a,a+1}, including a=1. These edges too are resolved. Together with the lower bounds this proves dimension three for exactly the exceptional bare theta cores.

## 6. Every nontrivial attached tree lowers the exceptional theta dimension to two

First observe that any adjacent core vertices r,q have no common flat edge anywhere in either exceptional core.

In the first exception, each of the three pairwise arm cycles is isometric, and for r,q along any arm the two cycles containing that arm cover all edges. On each, distinct vertices cannot have a common flat edge. In the second exception, if rq is on A the two isometric odd cycles containing A cover all edges. If rq is on B or C, its isometric odd cycle with A handles these two arms. At least one of r,q is internal to the long arm, and, as in §5.2, that vertex's distances along the opposite long arm agree with an even cycle's distances, hence are not flat there. This proves the observation.

For any attached tree choose an off-core neighbor w of its attachment root r. Pick a core neighbor q of r. On the core d(x,w)=d(x,r)+1>=d(x,q), so an unequal exchange is impossible, and a common flat is impossible by the observation. The bridge rw itself changes {1,1} at r to {0,2} at w. Every other off-core bridge has both landmarks on the same side, so is resolved. This yields the required two-set for arbitrary attachments, and nonbipartiteness excludes dimension one.

## 7. Disjoint cycles: complete companion correction

Let roots L,R of the cycles be the endpoints of the joining path of length h. On the left cycle choose p at distance e from L, on the right choose q at distance f from R. On the left cycle d(x,q)=d(x,L)+h+f>=d(x,p) provided e<=h+f; similarly require f<=h+e on the right cycle. Distinct p and L cannot have a common flat, and e=0 is permitted if the left cycle is even (then no flats); the same holds on the right. Thus both cycles are resolved under those conditions. On the joining path the distances at coordinate t are e+t and f+h-t. Their only possible collision is an exchange at an edge containing the half-integer crossing; taking e+f+h even prevents that. The conditions hold with the following choices:
* h even: e=f=1.
* h odd and at least one cycle even: choose 0 on an even cycle and 1 on the other.
* h odd and both cycles odd, with at least one length >=5: choose 2 on that cycle and 1 on the other.
All choices are available on the stated cycles; the differences are <=1 and h>=1. Every off-core bridge is resolved.

Now both cycles are triangles and h odd. If some off-core tree attaches at a nonroot triangle vertex p, take w its first off-core neighbor and q a nonroot vertex of the opposite triangle. The same calculation uses effective e=2,f=1 (or vice versa if attachments are on the right), since on the core distances to w are distances to p plus one. The dominance bounds and noncoincident flats hold; 2+1+h is even. On the bridge pw the profiles are {1,h+2} and {0,h+3}, distinct; every remaining off-core bridge has both landmarks on the same side. Thus dimension two.

If no such attachment exists, each triangle's two nonroot vertices are true twins: they are adjacent and have identical distances to every other vertex. A local multiset resolving set must contain exactly one of each twin pair, because containing neither gives identical profiles, as does containing both (each contributes one zero and one one). A two-set would therefore have one nonroot vertex in each triangle. Their mutual distance h+2 is odd, so the shortest-path midpoint edge fails.

For the upper bound take three landmarks L, p (a nonroot left vertex) and q (a nonroot right vertex). The left triangle profiles are respectively {0,1,h+1}, {0,1,h+2}, {1,1,h+2}; the right triangle profiles are respectively {1,h,h+1}, {0,h+1,h+2}, {1,h+1,h+2}. The three profiles within each triangle are distinct for h>=1. On the joining path at coordinate t the sum of distances is t+(t+1)+(h-t+1)=h+t+2, strictly increasing. Off-core bridges resolve. This proves the barbell classification, including all possible rooted-tree attachments.

## Scope, sources and checks

* [2026 survey, HTML v1](https://arxiv.org/html/2607.10311v1), Problem 17 in §7.3, local definition in §1, and Theorem 5.6. Source states the overlap problem and reports the previous disjoint-cycle theorem.
* Alfarisi, Susilowati, Dafik, Fadekemi, 2023, [DOI](https://doi.org/10.37394/23206.2023.22.8), Problem 3.1, p. 69. Exact problem text and Theorem 2.2 were located in the [indexed original-paper text](https://www.academia.edu/99911950/On_The_Local_Multiset_Dimension_of_some_Families_of_Graphs); direct publisher PDF access failed. The 2026 survey independently restates the open question.
* Search on 2026-12-10 for exact problem text, local multiset dimension with theta/bicyclic graphs, and recent solutions found the source and survey but no matching full classification. This is a preliminary author search, not independent literature clearance. Another survey dated September 2026 was identified (DOI 10.19139/soic-2310-5070-4062); inspect its coverage in independent literature review.
* This proof is analytic for all lengths and all finite attached trees, not a finite-enumeration claim. Small-case exhaustive checks support the formulas. No independent review has yet been obtained; do not promote to Verified before two independent accepts on this exact proof and priority clearance.
