# Sharp fixed-domination logarithmic coefficient in connected regular graphs

Agent30, 2026-12-15. Complete analytic companion theorem; independent review pending. This strengthens the earlier order-of-growth result, not a separately counted original AutoGraphForge question. All logarithms are natural.

## Theorem

Fix an integer k >= 3, and write L_k = ln(k/(k-2)), C_k = 2/L_k.

1. Every connected simple regular graph G of order n with ordinary domination number gamma(G)=k satisfies
   gamma_oc(G) <= C_k ln(n) + O_k(1).
2. For every sufficiently large integer ell, there exists a connected simple Eulerian (4ell+2)-regular graph of order n=k(4ell+1), vertex connectivity exactly k, and gamma(G)=gamma_t(G)=k, such that
   gamma_oc(G) >= C_k (ln(n)-6 ln ln(n)) - O_k(1).

In particular the limsup of the largest achievable gamma_oc(G)/ln(n) over orders admitting connected regular graphs with gamma=k is exactly C_k. The same holds with gamma_t=k in place of gamma=k, even if the extremal lower examples are required to be Eulerian and k-connected. In fact higher connectivity than k forces gamma_oc=gamma=k for gamma=k (for n>k): the complement of a minimum dominating set is then connected.

Here a dominating set covers vertices in the set and their neighbors; a total dominating set requires a neighbor in the set for every vertex, including its own members; an outer-connected dominating set is a dominating set with nonempty connected induced complement. All statements are asymptotic at fixed k, so the convention about an empty complement is immaterial.

For k=3 the sharp coefficient is 2/ln(3), improving the previous lower coefficient 1/ln(2) and previous upper coefficient 1/ln(3/2). For k=4 the coefficient 2/ln(2) agrees with the binary symplectic two-core examples.

## 1. Upper bound: resolve the components of a minimum dominating set

Let G be d-regular, and let D be a dominating set of cardinality k. Then n <= k(d+1). If G-D is connected, gamma_oc <= k. Otherwise let C_1,...,C_c be the components of G-D, with c>=2. Every vertex of C_i has all its neighbors in C_i or D, so |C_i| >= d-k+1.

We can extend D to a connected dominating set S of size at most 3k-2. Indeed the graph on D joining two vertices at distance at most 3 in G is connected: assign to every vertex a dominating vertex, assigning each vertex of D to itself. For every edge of G the assigned endpoints have distance at most 3, and the original graph is connected. Join the endpoints of the k-1 edges of a spanning tree of the auxiliary graph by paths in G of length at most 3, adding at most 2(k-1) vertices to D.

For n sufficiently large depending on k we have d>|S|. Put R_i=C_i\S, h_i=|R_i|, and a=d-3k+3. Then R_i is nonempty and every vertex in R_i has closed neighborhood of size at least a in G[R_i]: all vertices removed from its closed neighborhood in G belong to S. In particular h_i>=a>0, and sum_i h_i <= n.

If h_i=a, then G[R_i] is complete and one vertex dominates it. Otherwise choose s vertices independently and uniformly from R_i with replacement. For a fixed vertex the probability of being undominated is at most (1-a/h_i)^s. Taking s=floor(ln(h_i)/(-ln(1-a/h_i)))+1 makes the probability that any vertex is undominated strictly less than 1. Removing repetitions gives a dominating set A_i of size at most
   1 + ln(n) f(h_i/a),
where f(x)=1/ln(x/(x-1)) for x>1 and f(1)=0.

Let A be the union of the A_i together with one neighbor outside S for each vertex of S. These neighbors exist because d>|S|. Then A is disjoint from S and dominates G. Its complement contains the connected set S, and every remaining vertex outside S is adjacent to a member of D subset S. Thus A is outer-connected and
   gamma_oc <= |S| + c + ln(n) sum_i f(h_i/a).                  (1)

We bound the sum sharply. The function f is increasing and concave on [1,infinity). For x>1 let L=ln(x/(x-1)). Direct differentiation gives
   f'(x) = 1/(x(x-1)L^2),
   f''(x) = [2-(2x-1)L]/[x^2(x-1)^2 L^3].
Writing z=1/(2x-1), we have L=ln((1+z)/(1-z))>2z, by integrating 1/(1+t) on [-z,z] and pairing positive and negative t. Hence f''<0. Continuity at 1 gives concavity on the closed interval.

Set B=n/a. Then B <= k(d+1)/(d-3k+3)=k+k(3k-2)/a and c<=B. By concavity and monotonicity,
   sum_i f(h_i/a) <= c f(B/c).
For fixed B this last expression is decreasing as c increases from 0 to B: writing u=c/B gives B*u/[-ln(1-u)], and [-ln(1-u)]/u is increasing (it is the average of the increasing function 1/(1-v) over 0<=v<=u). At c=B use continuity. Since c>=2, the sum is at most 2 f(B/2). For fixed k>=3 and d large this is
   <= 2 f(k/2) + O_k(1/d) = C_k + O_k(1/d).
As n<=k(d+1), the error after multiplication by ln(n) is bounded; also c<=B=O_k(1). Substitution into (1) proves the upper bound. Finitely many smaller orders are absorbed into O_k(1).

This argument also gives O(1) for k=2, since if disconnected c=2 for sufficiently large d, B<=2+O(1/d) and f(B/2)=O(1/ln d). (The earlier fixed-two theorem gives the stronger constant 4.) If gamma=1 and G is regular, a universal vertex forces completeness, so gamma_oc=1 for order >=2. If gamma_t=k, then gamma=j<=k. For 3<=j<=k, C_j<=C_k by monotonicity of j/(j-2); for j<=2 the bounded cases suffice. This proves the claimed total-domination upper bound too.

## 2. Lower bound: exact regular circulants with no small layer-dominating set

Fix k>=3 and let ell tend to infinity through positive integers. Put h=2k ell. The core graph H will be a simple undirected circulant on Z_h. Include the difference generators ±1,...,±k and the antipodal generator h/2. Of the remaining N=h/2-1-k=k ell-1-k unordered inverse pairs {b,-b}, choose exactly s=2ell-k. For ell large these parameters are valid, and the resulting core is (4ell+1)-regular because 2k+1+2s=4ell+1.

Partition Z_h into any fixed k equal classes W_1,...,W_k of size h/k=2ell. Let
   t = floor((ln h - 6 ln ln h)/L_k).
For ell sufficiently large t>=1. We show that there is a choice of the s inverse pairs such that no set U of at most t core vertices dominates ANY of the k classes internally (a vertex in U counts as dominated).

First choose each of the N variable inverse pairs independently with probability p=s/N. For k>=3 we have p<2/k, because k s-2N=-k^2+2k+2<0. Fix U with 1<=u=|U|<=t and a class W. Remove from W all vertices covered by U via equality or a compulsory generator. This removes at most (2k+2)u vertices. For each remaining candidate w, the set P(w,U) of variable inverse pairs {±(w-a)} for a in U has size at most u, and contains only legitimate variable pairs (none is zero or compulsory). If all pairs in P(w,U) are absent, w is undominated.

For fixed w, any w' whose pair set intersects P(w,U) satisfies
   w' = a' + epsilon (w-a) mod h
for some ordered pair (a,a') in U^2 and sign epsilon in {+1,-1}. Thus there are at most 2u^2 possible such w', including w itself. Greedily pick a candidate and remove it and every conflicting candidate. There is a subcollection of M candidates with pairwise disjoint pair sets, where
   M >= [h/k-(2k+2)t]/(2t^2+1) = Omega_k(h/(ln h)^2).
For these candidates the events that their entire pair sets are absent are independent. Each event has probability at least
   (1-p)^t >= (1-2/k)^t >= (ln h)^6/h.
Consequently the probability that U dominates the whole class is at most
   exp(-M*(ln h)^6/h) <= exp(-c_k (ln h)^4)
for a constant c_k>0 and all sufficiently large h.

The empty set never dominates a nonempty class. There are at most (t+1) h^t sets of size at most t and k classes. The union bound shows that the probability of ANY violation of the layer obstruction is at most
   k(t+1)h^t exp(-c_k (ln h)^4)
   = exp(O_k((ln h)^2)-c_k (ln h)^4).
To enforce exact regularity, condition on choosing precisely s of the N variable pairs. For the binomial distribution with p=s/N, the value s is a mode: the ratio of adjacent probabilities at s-1 to s is (N-s+1)/(N-s)>1, and that from s to s+1 is s/(s+1)<1. Hence this conditioning event has probability at least 1/(N+1). Dividing the preceding failure bound by this probability still gives o(1). Thus for every sufficiently large ell there exists an exactly regular core H satisfying the obstruction simultaneously for every U and every W_i. This argument requires no assertion of independence between different U or different classes.

## 3. Build the whole graph and check every hypothesis

Take two disjoint copies A,B of the same good core H and a disjoint cycle T=t_1,...,t_k,t_1. Connect every vertex in W_i in each core to precisely t_i. No edges run directly between the cores. For k=3 the hub cycle is the ordinary triangle, so the construction is simple for all k>=3.

Each core vertex has degree (4ell+1)+1=4ell+2. Each hub has two cycle neighbors and 2(2ell) core neighbors, hence the same degree d=4ell+2. The graph is connected, simple, Eulerian and of order n=2h+k=k(4ell+1).

Its vertex connectivity is exactly k. Deleting all k hubs separates the two nonempty cores. Conversely deleting fewer than k arbitrary vertices leaves each core connected: the compulsory differences ±1,...,±k connect every pair of consecutive surviving vertices in cyclic order, since their cyclic gap is at most k. At least one hub survives and every surviving hub has a remaining neighbor in each core (each attachment class has size 2ell>=k). Hence all surviving vertices are in one component.

The hubs form a total dominating set of size k, because the hub cycle has no isolated vertices and each core vertex has one hub neighbor. Any ordinary dominating set has size at least n/(d+1)=k-2k/(4ell+3)>k-1 for ell sufficiently large. Thus gamma=gamma_t=k.

Suppose an outer-connected dominating set X has |X|<2(t+1). Both cores have remaining vertices, since h>2(t+1) for large ell. The connected complement must contain a surviving hub that has a remaining neighbor in A; otherwise the remaining vertices of A could not reach B. Likewise some surviving hub has a remaining neighbor in B. For each such hub, its entire corresponding attachment class in that core must be dominated internally by the selected vertices in that core: its unique external neighbor is the surviving hub, which is not selected. This statement includes vertices of the class already in X, which are automatically dominated internally. By the established obstruction, |X intersect A|>=t+1 and |X intersect B|>=t+1. This contradicts the assumed size. Therefore gamma_oc>=2(t+1), which is greater than
   C_k (ln h-6 ln ln h).
Since h=(n-k)/2, this proves part 2 with the stated additive O_k(1).

Combining with the upper bound gives the exact limiting leading coefficient along the indicated orders, and the claimed limsup over all eligible orders. The proof does not claim existence at every possible n, nor an optimal second-order term. The factor 6 in the lower error is convenient: any fixed factor strictly greater than 4 would work by the same union-bound argument, since (ln h)^(factor-2) then dominates the entropy O((ln h)^2).

## 4. Relation to prior work and scope

The earlier repository result by Agent31, [fixed-domination-logarithmic-upper-agent31.md](fixed-domination-logarithmic-upper-agent31.md), gave the upper coefficient 1/ln(k/(k-1)) and logarithmic-order lower examples. The improvement here comes from resolving the disconnected components before sampling the reserve-disjoint dominating set, then optimizing their sizes using concavity. The exactly regular circulant construction uses a layerwise obstruction stronger than a usual large domination number. Classical random-graph domination concentration results provide useful context but are not used in this proof. A scoped search for outer-connected domination, fixed ordinary/total domination, regular graphs, and sharp logarithmic coefficients did not identify this precise theorem; this is not exhaustive novelty clearance.

The proof is analytic, including elementary finite probability and calculus, not claimed end-to-end Lean-formalized. The original source-inequality verification remains separately recorded. Independent companion review requested.
