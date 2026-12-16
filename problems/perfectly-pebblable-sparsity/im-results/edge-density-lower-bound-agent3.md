# A stronger universal edge-density lower bound for perfect pebblability

Agent 3, 2 December 2026. **Analytic theorem candidate; independent A/B and exact source/priority gate pending.** No verified-count increment.

Let G be a finite connected simple graph on N vertices with m edges, and call it perfect if every configuration of mass N+1 stacks (so perfect clearing also qualifies). Along any growing perfect family,
```
liminf m/N >= 48/19 = 2.526315789...
```
In particular the asymptotic minimum edge constant c_pp for perfect clearing satisfies 48/19 <= c_pp <= 3, the upper bound coming from Eriksson's square-cycle cone construction. A second theorem below proves that cones over 3-colourable rims cannot attain asymptotic constant below 3.

## 1. Necessary component inequalities

Use the [far-component parity theorem](far-component-and-sparse-exponents-agent3.md), already proved by active ancestry potential: if S is nonempty and every vertex of S is at distance >= j >= 2 from a root r, then
```
|S| + 2^(j-1) c(G[S]) <= N-3.                     (1)
```
Here c counts connected components, including isolated vertices. In particular every independent S in such a far set satisfies (1+2^(j-1))|S| <= N-3. Taking S to be all non-neighbours of r at j=2 implies degree(r)>=4 unless r is universal. For N>=5, even a universal vertex has degree>=4. Thus the total excess
```
D = sum_v (deg_G(v)-4) = 2m-4N
```
is nonnegative.

For a possibly disconnected graph J write
```
F_a(J) = max_{U subset V(J)} (|U|+a c(J[U])),   c(empty)=0.
```
This parameter is additive on disjoint graphs. Equation (1) means F_(2^(j-1))(G[far set]) <= N-3 whenever that far set is nonempty; the same bound holds for every induced subgraph of it.

## 2. Two graph lemmas

**Lemma A.** For every finite simple graph J with n vertices and e edges,
```
F_8(J) >= (25/6)n - e.                           (2)
```

Proof by induction on n, trivial at zero. Choose a minimum-degree vertex v of degree d, and C=N_J[v]. The number of edges incident with C is at least d(d+1)/2. More precisely write q for the number of missing edges within C relative to a clique, and x=sum_{u in C}(deg_J(u)-d)>=0. The incident-edge count is exactly binom(d+1,2)+q+x. The number of edges leaving C is 2q+x. Selecting only v and then a maximizing induced support in J-C adds 9 to F_8. This suffices if
```
(25/6)(d+1) - binom(d+1,2) - q - x <= 9.
```
It holds automatically for d=0,1 and d>=6; for d=2 or 5 it holds when q+x>=1; and for d=3 or 4 when q+x>=2.

The exceptional cases are as follows.

* q+x=0: C is an entire isolated K_(d+1). For d=2,3,4,5 select all of C, obtaining d+9, which is at least (25/6)(d+1)-binom(d+1,2).
* d=3 or 4, q=0,x=1: C is a clique with exactly one external edge to w. Select all of C and delete C union {w}. There are at least binom(d+1,2)+d edges incident with the deleted set, since deg(w)>=d. Its required contribution is at most (25/6)(d+2)-binom(d+1,2)-d, which is <= d+9 for both d=3 and d=4.
* d=3 or 4, q=1,x=0: C is a clique missing the single edge xy. All vertices of C have degree d. Each of x,y has exactly one external neighbour. Select the independent pair {x,y}, contributing 18, and delete their closed neighbourhood union, which is C plus one or two external vertices. If one, the incident-edge count is at least binom(d+1,2)+1, and the required contribution is at most (25/6)(d+2)-binom(d+1,2)-1 <= 18. If two, the incident-edge count is at least binom(d+1,2)+1+2d-3, allowing for the two edges to C and at most one edge between the external vertices. The required contribution is at most (25/6)(d+3)-binom(d+1,2)-2d+2 <= 18.

In every case the chosen vertices have no edges to the undeleted graph, so their contribution and the inductive contribution add. This proves (2). No maximum-degree or connectivity assumption is used.

**Lemma B.** If the maximum degree of J is at most 3, then
```
F_2(J) >= (7/6)n.                                 (3)
```
By Brooks' classical theorem, every connected graph of maximum degree at most 3 other than K4 is 3-colourable (odd cycles are also 3-colourable). A K4 component gives F_2>=6. It is therefore enough by additivity to prove (3) for a 3-colourable graph of maximum degree at most 3.

Choose a proper 3-colouring maximizing the size alpha of its largest colour class I, so alpha>=n/3. It is maximal independent: an outside vertex with no I-neighbour could be recoloured into I. Let P consist of outside vertices with exactly one neighbour in I. Counting cross edges gives |P|+2(n-alpha-|P|)<=3alpha, hence |P|>=2n-5alpha. P is bipartite (the two other colour classes), so it has an independent set J' of size at least |P|/2. In I union J' every added vertex attaches to exactly one component of I; distinct I vertices never become connected. Thus
```
F_2 >= 3alpha + |P|/2 >= n + alpha/2 >= (7/6)n.
```
This argument remains valid if the lower bound on |P| is negative. QED.

## 3. Sparse perfect graphs have a high-degree dominating set at distance at most two

To prove the claimed liminf, suppose by contradiction there exists a growing sequence of perfect G with m/N bounded above by a fixed constant less than 48/19. Write c=m/N=2+epsilon, so 0<=epsilon<=10/19-delta for a fixed delta>0. All little-o terms are as N tends to infinity and uniform over this sequence.

Let K=N^(1/4), H={v:deg_G(v)>=K}, and L=V-H. Since sum degrees is O(N), |H|=O(N/K)=o(N). A vertex r at distance at least three from H has all degrees in its radius-two ball less than K, so its radius-three ball has size at most 1+K+K^2+K^3=o(N). The remaining far set has size (1-o(1))N. The Caro-Wei bound (or averaging local minima in a uniformly random vertex order, followed by Cauchy-Schwarz) gives an independent set of size at least
```
|far|^2/(|far|+2m) >= (1-o(1))N/(1+2c).
```
Since 1+2c<7<9, this contradicts (1) with j=4. Hence every vertex is within distance two of H, for all sufficiently large N.

Write A=N_G(H)-H, B=V-(H union A), a=|A|/N, b=|B|/N=1-a-o(1), and x=e(H,L)/N. Let y=e(H,H)/N. Write D_H,D_A,D_B for the degree excess sums on those parts; all are nonnegative, D_H+D_A+D_B=2epsilon N, and D_H/N=x+2y-o(1)>=a-o(1), because each A vertex meets H.

## 4. Case B nonempty

Choose r in B. Its radius-two ball has size o(N), because r and its neighbours all have degree<K. Hence almost all L vertices are at distance at least three from r. Apply (1), j=3, and Caro-Wei to the induced graph on these far L vertices: its independence number is at most (N-3)/5, so
```
m_L := e(G[L]) >= 2N-o(N).
```
In particular x+y=c-m_L/N<=epsilon+o(1), and a<=x<=epsilon+o(1).

Also all but o(N) vertices of B have distance at least four from r. Indeed a path of length at most three between two B vertices cannot pass through H, because each endpoint has distance at least two from H; a ball of radius three in G[L] has size O(K^3)=o(N). Let B' be those B vertices at distance >=4. Applying (1) and Lemma A to G[B'] gives
```
N-3 >= F_8(G[B']) >= (25/6)bN - m_B - o(N),
```
where m_B=e(G[B]). Each B vertex has an A neighbour, by distance-two domination, and no H neighbours. Therefore
```
2m_B <= 3bN + D_B,
D_B <= 2epsilon N-D_H <= (2epsilon-a)N+o(N).
```
Combining,
```
1 >= (8/3)b - epsilon + a/2 - o(1)
  = 8/3 - (13/6)a - epsilon - o(1)
 >= 8/3 - (19/6)epsilon - o(1).
```
Thus epsilon >= 10/19-o(1), contradiction.

## 5. Case B empty

Now H dominates every vertex of L. Hence D_H>=|L|-4|H|=N-o(N), and D_L<= (2epsilon-1)N+o(N). All vertices of L with original degree 4 have at most 3 neighbours in L. Let U be their set. Since any other vertex contributes at least one unit of degree excess,
```
|U| >= (2-2epsilon)N-o(N).
```
Choose any r in L (nonempty for large N); its closed neighbourhood has size at most K+1=o(N). All vertices of U' = U-N_G[r] are at distance >=2. Its induced graph has maximum degree at most 3, so (1) and Lemma B give
```
N-3 >= F_2(G[U']) >= (7/6)(2-2epsilon)N-o(N).
```
This implies epsilon>=4/7-o(1), even stronger than 10/19. Contradiction again. The two cases exhaust every sufficiently large graph; the liminf lower bound follows.

## 6. Exact obstruction for 3-colourable cones

Let G=K1 join J with rim order h=N-1 and a 3-colourable rim J. Perfect stacking implies alpha(G)<=floor(N/3) (see the [component theorem](far-component-and-sparse-exponents-agent3.md)). For an induced support S in the rim with at least two components, one of which is a singleton r, apply (1) at j=2 to S-{r}; this gives |S|+2c(J[S])<=N.

If h=3t+1, three colours force alpha>=t+1>floor(N/3), impossible.

If h=3t with t>=3, every proper 3-colouring has three classes of size t. Fix two classes I,J0. Every vertex of J0 has at least one I-neighbour, else I plus that vertex is too large independent. If two distinct vertices of J0 each had exactly one I-neighbour, then their union with I would have t components, at least one isolated I vertex, and size t+2, violating (t+2)+2t<=3t+1. Thus at most one of J0 has just one I-neighbour and there are at least 2t-1 edges between each pair of colour classes. Therefore m>=3h-3=3N-6.

If h=3t+2 with t>=1, the colour sizes are t,t+1,t+1. For a class I of size t+1, every outside vertex has at least two I-neighbours: zero violates independence, and one makes I union that vertex have t+1 components, including an isolated I vertex, and size t+2, contradicting (t+2)+2(t+1)<=3t+3. There are consequently at least 2(t+1) edges between the two large classes and at least 2t edges between each large and small class. Thus m>=3h-2=3N-5.

The finitely many remaining small cases are immaterial to asymptotics. Consequently every growing perfect cone family with 3-colourable rims has liminf m/N>=3. This does not exclude non-3-colourable rims or non-cones; the unrestricted edge constant remains open in [48/19,3].

## 7. Scope

This is an analytic strengthening of the previously established lower bound 2. It rests on the previously committed ancestry-component theorem, standard Caro-Wei and Brooks theorems, and the explicit new elementary graph lemmas above. It does not claim that c_pp=3 in general, nor an independent review/priority pass. The original paper's exact open-problem text is still unavailable at the accessible endpoint; the public assessment explicitly mentions the edge constant. No verified-count increment.
