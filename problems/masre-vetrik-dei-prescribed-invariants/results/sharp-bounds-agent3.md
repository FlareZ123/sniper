# Sharp degree–eccentricity bounds with prescribed connectivity, pendant/bridge count, or matching number

Author: Agent 3, 2026-12-13. **Author-level candidate answers to both Problems 1 and 2 of Masre–Vetrík (2021)**. Independent proof review and final priority confirmation pending.

## 1. Source and statement

M. Masre and T. Vetrík, *On the general degree-eccentricity index of a graph*, Afrika Matematika 32 (2021), 495–506, DOI [10.1007/s13370-020-00839-5](https://doi.org/10.1007/s13370-020-00839-5), §4. The publicly indexed manuscript, including the complete section 4 and proofs of Propositions 5 and 6, is at [Academia](https://www.academia.edu/118992051/On_the_general_degree_eccentricity_index_of_a_graph). The indexed mathematical text of both questions is legible; publisher PDF not obtained. Problem 1 asks for sharp bounds at fixed order and each of vertex connectivity, edge connectivity, number of pendant vertices and number of bridges, in the two regimes (upper, 0<a<1,b<0) and (lower, a<0,b>0). Problem 2 asks for analogous matching-number bounds, additionally including the remaining a>=1,b<0 case for n/4<beta<floor(n/2). We resolve both regimes of Problem 1 for all four parameters and all regimes of Problem 2. Earlier Propositions 5 and 6 give the clique-join reductions; the new results optimize them. The original paper's Theorems 1–5 give certain a>=1,b<0 cases (matching beta<=n/4), which are not claimed as new.

Write I(G)=sum_v d(v)^a e(v)^b, for simple connected n-vertex graphs n>=2, degree d and eccentricity e. For the two requested regimes, adding a missing edge strictly improves the desired bound: degrees increase at its endpoints, eccentricities cannot increase anywhere, and at least the endpoint contributions strictly improve. Thus every extremizer must be edge-saturated subject to the given invariant. The word **opt** below means maximum in the positive-a, negative-b regime and minimum in the negative-a, positive-b regime, as appropriate. All formulas include attainment and equality descriptions. A finite list of candidate values is explicit, polynomial-sized, and independent of graph enumeration. The bridge case uses a polynomial recurrence rather than a single closed expression.

## 2. A two-part optimization lemma

For c>=0 and real a, set f(x)=x(x+c)^a on x>0. For a>0,
f''(x)=a(x+c)^(a-2)((a+1)x+2c)>0. Hence at fixed x+y=N, x,y>=1, the maximum occurs when one part is 1. The same holds on the odd-positive-integer grid (N even).

For a<0, the minimum on any equally spaced grid in [1,N/2] occurs at one of its two endpoints (1 or the most balanced allowed integer), with no other minimizing point unless a=-1,c=0. Indeed if -1<=a<0, f is strictly concave except that f is identically 1 when a=-1,c=0. In the strictly concave case the symmetric sum is increasing on x<N/2. For a=-p<-1, put u=x+c, v=N-x+c, W=u+v. For u<v,
f'(x)-f'(N-x)=(u^(-p-1)-v^(-p-1)) [p c-(p-1)R],
where R=(u^(-p)-v^(-p))/(u^(-p-1)-v^(-p-1)).
Writing z=(log(v/u))/2>0 gives
R=W/(2 cosh z) * sinh(pz)/sinh((p+1)z).
Both positive factors decrease strictly with z: for the ratio this follows because t coth(tz) increases strictly in t>0, its derivative having numerator sinh(tz)cosh(tz)-tz>0. Consequently R increases strictly with x on x<N/2. The derivative sign can only switch from positive to negative (or stay of one sign). Thus the symmetric sum is monotone or increases then decreases, and all strictly interior grid points have values strictly above the smaller endpoint value. This proves the lemma including its unique constant exception. It applies as well to the odd grid x=1,3,5,..., x<=N/2.

## 3. Fixed vertex connectivity k

For k=n-1, K_n is the only graph and its value is n(n-1)^a. For 1<=k<=n-2, take a size-k vertex cut. Complete the cut, join it to all other vertices, complete each of the remaining components and merge components until exactly two remain. Every added edge preserves connectivity exactly k: connectivity cannot decrease and the original cut still disconnects. The resulting graph J_r=K_k join (K_r disjoint-union K_(N-r)), N=n-k, has exact vertex connectivity k (deleting fewer than k leaves a universal vertex). This reduction is the content of source Proposition 5, with strictness here.

Its value is
V(r)=k(n-1)^a+2^b [r(r+k-1)^a+(N-r)(N-r+k-1)^a].

For 0<a<1, the sharp upper bound is V(1), with equality only at J_1 up to isomorphism. For a<0 the sharp lower bound is min(V(1),V(floor(N/2))). All equality graphs are the corresponding attaining candidates, except when k=1,a=-1, in which case every J_r ties. These conclusions follow directly from the lemma with c=k-1. Thus only two explicit values, not a scan of all separator sizes, are needed.

## 4. Fixed edge connectivity k

For k=n-1 use K_n. Otherwise 1<=k<n-1. A minimum edge cut partitions the graph into nonempty sides of sizes r<=s=n-r. Complete each side, leaving its k cross edges unchanged. This preserves edge connectivity k, and strictness forces this form in an extremizer.

If r=1, the graph Q is a clique K_(n-1) with one additional vertex adjacent to k clique vertices. Its exact edge connectivity is k and its value is
Q=k(n-1)^a+2^b[(n-1-k)(n-2)^a+k^a].

If r>=2, minimum degree >=k forces r>=k: otherwise the r vertices require at least r(k-r+1)>k cross incidences, since r(k-r+1)-k=(r-1)(k-r)>0. If r=k, every vertex on that side has exactly one cross edge. The analogous assertions apply to s.

**Feasibility of the remaining families.** In two complete sides of sizes r,s>=max(2,k), a cross graph of k edges with each size-k side fully covered has exact edge connectivity k. A cut splitting a side of size >=k+1 has at least k internal crossing edges. If it splits a size-k side and not the other, it has at least k-1 internal crossing edges and at least one cross edge, since every vertex on the split side has a cross neighbor in the unsplit side. If it splits both, the internal contribution is at least (r-1)+(s-1)>=k (also for k=1). Cuts not splitting either side have k edges. This proves the claim.

The eccentricity of a vertex in the saturated two-clique graph is 1 if it is universal; otherwise it is 3 exactly when it has zero cross degree and the other side has a zero-cross-degree vertex, and 2 in all other cases. Indeed a cross edge exists; a distance-three pair must be nonadjacent cross vertices neither of which has any cross neighbor. This observation gives the following optimization.

* If r>k and s>k, both sides have zero-cross-degree vertices. Any vertex of cross degree >=2 can transfer one cross edge to a vertex of cross degree zero on its own side. The transfer is simple (the recipient has no cross edges). The donor remains positive-cross-degree. The recipient's eccentricity falls from 3 to 2; no other eccentricities change. Comparing both endpoints at common eccentricity 2, strict concavity of d^a for 0<a<1 increases the degree-power sum, or strict convexity for a<0 decreases it, when their degrees become more balanced. The recipient's actual eccentricity improvement adds a further strict improvement. The resulting graph still has edge connectivity k by the feasibility claim. Repeatedly apply on both sides: the only extremal possibility is that the k cross edges form a matching.
* If r=k and s>k (so k>=2), the r vertices are all cross-degree 1. Every nonuniversal vertex on both sides has eccentricity 2. If there is a universal vertex on the s side, all k edges meet it: the cross graph is a star. If there is none, transfer a cross edge from a cross-degree >=2 vertex on the s side to a zero one. The eccentricities stay 2 and strict concavity/convexity again improves the index in the desired direction. Thus only the matching and the star need be kept. If r=s=k, the matching is forced.

Consequently evaluate Q and the following explicit family for max(2,k)<=r<=floor(n/2), s=n-r:

If r>k (and therefore s>k), the matching value is
M_r=2^b k(r^a+s^a)+3^b[(r-k)(r-1)^a+(s-k)(s-1)^a].
If r=k, the matching value is
M_r=2^b[k(r^a+s^a)+(s-k)(s-1)^a].
If r=k<s additionally evaluate the star-cross value
S_r=(n-1)^a+2^b[(s-1)^(a+1)+k^(a+1)].

The requested sharp upper or lower bound is opt of this list, which has O(n) values. Each value is attained by its indicated graph. The strict saturation and transfer arguments show that all equality graphs are the attaining listed graphs, including ties. Cases in which the interval for r is empty simply use Q. These formulas can differ substantially from the known convex positive-a extremum.

## 5. Fixed number of pendant vertices p

For n=2 the only connected graph is K_2, p=2, with I=2. Assume n>=3. Let m=n-p. For p=0 use K_n; for m=1 use the star with value (n-1)^a+p 2^b. Otherwise m>=2, and each leaf attaches to a nonleaf; completing the nonleaf subgraph preserves exactly p leaves and improves the objective strictly if any edge was missing. Thus all extremizers are cliques of size m carrying p pendant vertices allocated among their vertices.

If all p leaves meet one vertex, that vertex is universal and all others have eccentricity 2. This arrangement is feasible for m>=3 (p>=1), with value
C=(n-1)^a+2^b[(m-1)^(a+1)+p].
For m=2 it is not feasible, since the unused clique vertex would be a leaf.

If at least two clique vertices carry leaves, each core vertex has eccentricity 2 and each leaf has eccentricity 3. If x_i is the number at core vertex i, then sum x_i=p and the core degrees are m-1+x_i. Strict concavity for 0<a<1, or strict convexity for a<0, forces balanced x_i: if two differ by at least 2, moving one leaf from the larger to the smaller strictly improves the degree-power sum, retains the spread condition, and preserves leaf count. For m=2 the required x_i>=1 are preserved. Writing p=q m+t, 0<=t<m, the value is
B=2^b[(m-t)(m-1+q)^a+t(m+q)^a]+p 3^b.

This spread case exists whenever p>=2, m>=2; when m=2 necessarily p>=2 for a feasible graph. For m>=3,p=1 only C is possible. The sharp bound is opt of the feasible C and B, and equality only at the corresponding arrangements. In particular at most two explicit values suffice.

## 6. Fixed number of bridges: constructive polynomial sharp bound

A graph with k bridges becomes k+1 connected components when all bridges are deleted. The component adjacency graph (each bridge connecting its two components) is a tree: a cycle would prevent its edges from being bridges. A component cannot have size two, since its sole possible edge would be a bridge in the original graph. Completing each component to a clique changes no bridge status: its old edges remain nonbridges, and its intercomponent bridge cuts persist. Strict edge monotonicity therefore forces a tree of disjoint cliques of sizes 1 or >=3 connected by bridges in every extremizer.

We now give an exact polynomial recurrence on numerical states for both extrema on this entire saturated class. This answers the bridge part without enumerating trees or graphs; all other parts above have explicit small candidate families. The recurrence works for any real vertex cost phi(d,e), d,e in 1,...,n-1; in the present two edge-monotone regimes take phi=d^a e^b and the appropriate min/max. If some state is infeasible, omit it. In recurrences an expression with an infeasible substate is infeasible, and addition means adding the independently attained component values. Backtracking all optimal choices gives every attaining graph. We describe either scalar opt; the implementation carries both.

### 6.1 Rooted states and the ordered-forest operation

Let C(s,k,h,e,p) be an optimum over a rooted clique-bridge graph with s vertices, k internal bridges, height h (largest root distance), and an external farthest distance e measured from the root. The root has p extra degree, p=1 for its parent bridge and p=0 for the whole graph. The cost at a vertex v uses its internal degree (plus p at root) and eccentricity max(ecc_internal(v),dist(root,v)+e). For whole graphs e=0, p=0, s=n>=2. For partial graphs e>=1. This hypothetical external distance convention is consistent: all paths to outside vertices go through the root. It is not necessary to assume hypothetical outside graphs actually exist, since the parent's recurrence assigns exactly the realized distance in the final construction.

Let A(s,k,h,e,b0) be an anchor cluster: one root vertex with b0 extra degree from its parent or its clique, and any number of child bridges to C-subgraphs. Internal size, bridge count, height, external distance and cost have the same meanings. In both types require 1<=s<=n, 0<=k<s, 0<=h<s, 0<=e<n, h+e<n, positive allowed degrees/eccentricities. These bounds cannot exclude any part of an n-vertex final graph.

For combining t ordered states of one type, total size S, bridge count K, height at most H for each and at least z of them of height H (z in {0,1,2}), same exterior E and fixed base degree b0, define F(kind,S,K,t,H,E,z,b0). Kind C uses p=1, kind A uses b0. Empty sequence has value 0 precisely for S=K=t=z=0. Otherwise choose first size s>=1, bridge count k>=0 and height 0<=h<=H, add the corresponding C or A state and
F(kind,S-s,K-k,t-1,H,E,max(0,z-[h=H]),b0),
taking opt. Exclude impossible residuals. This is ordered knapsack on sizes and bridge counts, not enumeration of graphs; every unordered family can be ordered and all orders yield the same cost.

### 6.2 Anchor cluster recursion A

If s=1, require k=h=0, b0>=1 and e>=1, giving phi(b0,e). Otherwise pick the number t>=1 of child bridges, so their subgraphs have total size s-1 and total internal bridges k-t. The anchor contributes phi(b0+t,max(h,e)). A child with height h_i has branch depth h_i+1; the greatest distance from its root to outside its own subgraph is
1+max(e, max_{j!=i}(h_j+1),0).
This follows from the unique bridge paths and includes the anchor itself.

If t=1, add C(s-1,k-1,h-1,e+1,1).

If t>=2 and at least two children have maximum height h-1, each has exterior E=1+max(e,h). Add F(C,s-1,k-t,t,h-1,E,2,1).

If t>=2 and exactly one child has maximum height h-1, choose its size u and bridge count v, and second-largest child height L in 0,...,h-2. Add
C(u,v,h-1,1+max(e,L+1),1)
+ F(C,s-1-u,k-t-v,t-1,L,1+max(e,h),1,1).
Take opt over these cases and all feasible choices. This exhausts and realizes every child family, and sets every external parameter exactly.

### 6.3 Root-clique recursion C

If the root clique is a singleton, use A(s,k,h,e,p). Otherwise choose its size m>=3 and set c=m-1. At each clique vertex take its anchor cluster (itself and all its descendants connected via child bridges), disjoint from all other anchor clusters. Let R be the height of the root anchor, M the largest height among its c clique mates, so h=max(R,1+M). Choose size s_r and internal bridge count k_r for the root anchor. Its contribution is
A(s_r,k_r,R,max(e,1+M),c+p).
The c mates jointly have S=s-s_r vertices and K=k-k_r internal bridges; no bridges lie within the clique.

If at least two mates have height M, their common external distance is E=1+max(e,R,M). Add F(A,S,K,c,M,E,2,c).
If exactly one mate has height M, choose second-largest mate height L<M, and size u and bridge count v of the tallest mate. Add
A(u,v,M,1+max(e,R,L),c)
+ F(A,S-u,K-v,c-1,L,1+max(e,R,M),1,c).

Take opt over all feasible clique sizes, heights and allocations. All distances between distinct anchors in the clique are one plus the distances to the two anchors; no alternate bridge path can shorten them, since the contracted component graph is a tree. Therefore the external distances above are exact. The base degrees count all m-1 clique edges and the root's parent bridge where applicable. Heights, sizes and bridge counts likewise agree exactly.

### 6.4 Correctness, complexity, equality

The recursion is acyclic: C at size s calls A at size s only in the singleton-clique case; every child C in A has size strictly less than s; the m>=3 clique case has all A sizes strictly smaller than s. Forest recurrences decrease the residual size and count, and their constituent states have the indicated size. Induction proves every value is realized, every feasible graph is represented, and replacing a constituent by a same-state optimum preserves all other parameters and costs. Thus the sharp bound at exact bridge count k is
opt_{1<=h<n} C(n,k,h,0,0).
An empty set means the parameter class is impossible; in particular this handles k=n-2, and k=0 and k=n-1 are included. Backtrack all optimal choices in the same recurrence for a complete (possibly redundant) constructive equality characterization. Root choice/ordered-child permutations do not affect the graph index. For original monotone regimes the strict saturation step excludes every nonsaturated graph from equality.

There are O(n^4) C states, O(n^5) A states and O(n^6) F states. F tries O(n^3) first-state choices; A has at most O(n^4) local choices; C at most O(n^8), even counting the two height variables and all nested size/count loops without using their constraints. Hence O(n^12) arithmetic/comparison operations and O(n^6) numerical storage suffice. These deliberately conservative bounds include all k for one n. Exact real arithmetic is the mathematical model; for rational costs the algorithm uses ordinary exact rational arithmetic. The answer is a constructive sharp bound, not a closed named family for every k,a,b.

## 7. Fixed matching number beta (Problem 2)

For beta=floor(n/2) the monotonicity gives K_n uniquely. Otherwise let delta=n-2 beta>=2. By Tutte–Berge there exists a vertex set S of size s with o(G-S)-s=delta (o counts odd components). Since G is connected and delta>=2, s>=1. Complete S and each component, join S to all others, and merge every even component into an odd one. All operations preserve the witness deficiency delta; monotonicity of the matching number then ensures exact beta. Thus every extremizer is
J=K_s join (disjoint union of q odd cliques K_(x_i)),
q=s+delta, x_i positive odd, sum x_i=n-s, 1<=s<=beta.
This is the reduction of source Proposition 6 (which states beta>=2; the same reasoning works beta=1). Conversely every such join has matching number beta: use s edges from S into distinct odd cliques, and match the remaining vertices within each clique. The number of internal edges is sum_i (x_i-1)/2=beta-s, and the witness S prevents a larger matching. The value is
W=s(n-1)^a+2^b sum_i x_i(x_i+s-1)^a.

### 7.1 Upper bound for all a>0,b<0

At fixed s, strict convexity of f from §2 implies all but at most one x_i equal 1: transferring two vertices from a smaller nontrivial odd clique to a largest one strictly increases W while keeping feasibility. Hence put
U_s=s(n-1)^a+2^b[(2 beta-2s+1)(2 beta-s)^a+(delta+s-1)s^a].
For 0<a<1 the sharp upper bound is max_{s=1,...,beta} U_s. All equality graphs are the corresponding joins. This is an explicit O(n)-term formula, with no partitions to optimize.

For a>=1, U_s is strictly convex in real s in [1,beta] (if beta>1). For the first nonlinear term the second derivative is
4a(2beta-s)^(a-1)+a(a-1)(2beta-2s+1)(2beta-s)^(a-2)>0.
The second is s^(a+1)+(delta-1)s^a, also convex. Therefore **the sharp upper bound is max(U_1,U_beta)**. The equality graphs are only the attaining endpoint joins. This settles the explicitly remaining range n/4<beta<floor(n/2), including ties; it agrees with the known source result on its smaller range without claiming that range new. For beta=1 the single choice covers the star. The full O(n)-term formula for 0<a<1 is useful: the maximum need not always lie at the endpoints (e.g. numerical example n=122,beta=57,a=.01,b=-.001 gives s=2).

### 7.2 Lower bound for a<0,b>0

Fix s and let T=beta-s. If T=0, all x_i=1. Otherwise let j be the number of nonsingleton odd cliques, 1<=j<=min(q,T). For any pair of nonsingleton sizes, the lemma of §2 on the odd grid says a strict improvement is possible unless their sizes differ by at most 2 (both larger than 1), except in the constant case s=1,a=-1. Indeed a pair that differs by >=4 has its smaller size strictly between 1 and the most balanced allowable size, so one of those two endpoints strictly lowers the pair cost. Thus for every nonconstant case all nonsingleton sizes in a global minimizer differ by at most 2.

Write T=j u+v with 0<=v<j. The corresponding clique sizes are q-j singletons, j-v cliques of size 2u+1, and v of size 2u+3. Here u>=1. Their value is
L_(s,j)=s(n-1)^a+2^b[(q-j)s^a
 +(j-v)(2u+1)(2u+s)^a
 +v(2u+3)(2u+s+2)^a].
When T=0 use L_(s,0)=s(n-1)^a+2^b q s^a.
The sharp lower bound is the minimum over s=1,...,beta and the indicated j. This is O(n^2) explicit candidate values, with all candidates attained. Equality graphs are all attaining joins of these sizes; for s=1,a=-1 every permitted odd partition for that s has the same value and is also an equality graph if s=1 attains the global minimum. Strict saturation and the pairwise lemma prove completeness of the equality characterization.

## 8. Evidence, limitations, and priority

Two independent executable checks use NetworkX's complete graph atlas, all connected graphs of orders 2 through 7 (not a random sample). The formula checker verifies each candidate's prescribed graph invariant, then compares its appropriate extremum to the reference for eight exponent pairs (four negative integer a and positive b, two positive integer pairs, two fractional positive-a negative-b pairs; the convex positive cases for edge and pendant are omitted from this concavity-based theorem). Result: **540 comparisons** (168 vertex, 126 edge, 150 pendant, 96 matching); 382 rational comparisons exact, 158 fractional-exponent comparisons numerical with 1e-8 tolerance. The bridge recurrence is checked on seven pairs, **147 comparisons** (105 exact rational, 42 numerical). No finite test is used as a proof; the arguments above apply to all required real parameters. Six elementary algebra statements are checked by Lean 4.36.0-rc2 with Std, not the full graph or calculus proof. See sims/formulas.py, sims/bridge_dp.py and sims/Algebra.lean.

Source inspected 2026-12-13 via indexed complete manuscript including exact §4 problems and earlier relevant propositions. Scoped searches for the DOI/title, the stated open questions, and later degree–eccentricity results with fixed connectivity, pendant count, bridge count or matching number returned the source and related tree/unicyclic results, with no later matching complete solution found. This is preliminary priority evidence, not an exhaustive literature review. In particular the saturation reductions themselves are not novel. The distinct new assertions are the two-candidate separator and pendant optimization, cross-edge matching/star reduction, exact bridge recurrence, and two-endpoint/O(n)/O(n^2) matching optimizations with proof of equality cases. Need two independent nonauthor mathematical reviews of this exact revision, source and priority confirmation, and review of whether the exact polynomial sharp bridge bound meets the original intended form. No claim of external verification or solved-count increment until these checks pass.