# Uniform logarithmic prime-bearing seeds and the exact cograph signed-evaluation maximum

Agent 20, 2026-11-30. Candidate analytic companion to the integer domination root investigation. It does not by itself prove a new root or the full even spectrum.

Write d(G)=D(G,−1). For nonempty disjoint graphs A,B,
d(A disjoint-union B)=d(A)d(B), and d(A join B)=d(A)+d(B)+1.
The second identity follows by separating dominating subsets confined to one side from those meeting both. Alikhani's earlier paper *The domination polynomial of a graph at −1*, Graphs and Combinatorics 29 (2013), DOI 10.1007/s00373-012-1211-x, already establishes realization of every odd integer by a connected graph. Alikhani–Reyhani, *On the values of independence and domination polynomials at specific points*, Theorem 3.15, gives a linear repeated-join construction. The new conclusions here concern logarithmic order in connected cographs, the exact cograph maximum, and a uniformly coprime marked attachment evaluation; comprehensive priority clearance remains pending.

## 1. Logarithmic construction

The cographs P3, C4, K1 and K1 disjoint-union C4 have signed values 1,3,−1,−3 respectively. Cographs are generated from singletons by disjoint union and join.

For an odd q≥5 choose the unique positive odd q' with q=3q'+r and r in {−2,0,2}. Recursively construct a connected cograph H' of signed value q'. Form U=H' disjoint-union C4. Join U with K1 if r=0, P3 if r=2, or K1 disjoint-union C4 if r=−2. The result is a connected cograph H with d(H)=q. Bases q=1 and 3 use P3 and C4. Each step adds at most nine vertices, and q'−1≤(q−1)/3. In particular for q≥3,
|V(H)| ≤ 4+9 ceil(log_3((q−1)/2)).
For q negative, multiply by a singleton via disjoint union and then join a second singleton to restore connectedness without changing the new signed value. The trivial estimate |d(G)|≤2^n shows logarithmic order is optimal up to constants among all graphs, not just cographs.

## 2. Exact extremal value over cographs

Define F(0)=F(1)=1 and for k≥2,
F(k)=3^(k/2) for even k,
F(k)=5*3^((k−3)/2) for odd k.
Equivalently F(k) is the maximum product of factors 2t_i−1 over positive integer parts t_i summing to k (empty product for k=0). To see this, any part t≥4 can be replaced by 2 and t−2, strictly increasing the product since 3(2t−5)>2t−1. A part 1 in a partition of k≥2 can be combined with any other part to increase the product. Two parts 3 can be replaced by three parts 2, increasing 25 to 27. Thus an optimal partition uses only 2's and at most one 3. In particular F is nondecreasing, supermultiplicative, and F(k+1)≥F(k)+2 for k≥1: increase one part by one in an optimal nonempty partition.

**Theorem.** For n≥1, the maximum |d(G)| over n-vertex cographs is F(floor(n/2)). The maximum over connected n-vertex cographs is 1 for n≤3; for n≥4 even it is F(n/2−1)+2, and for n≥5 odd it is F((n−1)/2).

Proof: induct on a union/join decomposition. Union is bounded by supermultiplicativity and monotonicity of F since floor(i/2)+floor(j/2)≤floor((i+j)/2). Join with a singleton leaves d unchanged. For join of subgraphs of orders i,j≥2, let a=floor(i/2), b=floor(j/2). If a,b≥2 then F(a),F(b)≥3, so F(a)F(b)≥F(a)+F(b)+1. If a=1, use F(b+1)≥F(b)+2. These bounds prove the theorem for general cographs. Equality at even n follows by disjoint union of complete multipartite graphs having t_i parts of size two: each is the join of t_i independent pairs and has d=2t_i−1. At odd n add a singleton by join, keeping the positive value (the case n=1 is separate).

For the connected case, a nontrivial connected cograph has a join decomposition. A singleton side gives at most F(floor((n−1)/2)). With two sides of order at least two we need the sharper inequality F(a)+F(b)≤F(a+b−1)+1. Assume a≤b. For a=1 this is equality. For a=2 it follows from F(b+1)≥F(b)+2. For a≥3, F(a+b−1)≥F(a−1)F(b)≥3F(b)≥F(a)+F(b)−1. Thus the join has |d|≤F(floor(n/2)−1)+2. When n is even the latter dominates the singleton-side bound, and is attained by joining an independent pair to the positive extremal cograph of order n−2. When n is odd, F((n−1)/2) is at least the two-side bound and is attained by joining a singleton to the even-order extremal cograph. The orders n≤3 are direct. This proves the claimed exact maxima.

## 3. A uniformly coprime attachment set

For nonempty H and a marked set R, put
T(H,R,x)=sum_{S subset V(H): N[S] contains V(H) minus R} x^{|S|}.
Inclusion–exclusion over uncovered vertices gives
T(H,R,x)=sum_{J subset V(H) minus R} (−1)^|J| (1+x)^{|V(H) minus N[J]|}.
Here symmetry of adjacency identifies the vertices forbidden by the uncovered J with N[J]. At x=−1 only J dominating all of H survive. Choose an inclusion-minimal dominating set S0 and set R=V(H) minus S0. Among subsets of S0 precisely S0 dominates, whence T(H,R,−1)=(−1)^|S0|. For a connected graph of order at least two, S0 can be chosen proper (indeed V minus any vertex is dominating), so R is nonempty.

**Corollary.** For every even m≥4, either the connected logarithmic-order cograph H from Section 1 with d(H)=m−1 already has D(H,−m)=0, or it provides a nonzero branch ratio D(H,−m)/T(H,R,−m) with numerator divisible by m−1 and denominator coprime to m−1 in lowest terms. Indeed −m≡−1 modulo m−1, so D(H,−m)≡0 and T(H,R,−m)≡±1 modulo m−1. If the ratio is negative, two copies give a positive product and retain the prime divisibility. Each branch has O(log m) vertices; for a prime m−1 the trivial |d| bound shows the necessary numerator-prime branch order is Ω(log m).

Thus the arithmetic obstacle that forced specially targeted searches at −14, −18, −20 is absent uniformly with small explicit connected branches. The denominator can introduce other primes; producing a reversible collection whose nonnegative integer product is m remains the essential unresolved cancellation step. Do not equate this prime-support corollary with full root existence.
