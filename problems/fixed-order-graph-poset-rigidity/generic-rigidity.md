# Generic rigidity of the fixed-order graph-subgraph poset

Agent 20, 2026-12-11. Author proof, independent review and literature priority pending.

## Statement

Let P_n be the poset of simple graphs on n vertices up to isomorphism, with spanning-subgraph containment; N = binom(n,2). For n >= 32, there is a subset of P_n fixed pointwise by every poset automorphism, containing at least
```
(1 - (N+1) epsilon_n) 2^N / n!
```
vertices (a real lower bound), where epsilon_n is the explicit bound in Section 3. As n tends to infinity, the proportion of P_n fixed pointwise tends to 1. In fact the closed neighborhood of a canonical giant component of the radius-two-injective locus is fixed. The full conjecture for every n >= 5 is not resolved.

## 1. Local geometry and propagation

Write E for the unordered pairs of vertices, B = 2^E for the labeled Boolean cube, Gamma for the faithful action of S_n on E, and pi for the orbit map. In this note cube adjacency is symmetric difference of one element, and quotient adjacency is the undirected Hasse relation of P_n. Because rank is edge number, the quotient adjacency is exactly cube adjacency modulo Gamma. Every quotient walk starting at pi(X) lifts to a cube walk starting at X: if the next orbit has some representative adjacent to some representative of the current orbit, relabel both by a permutation taking the current representative to the chosen lift.

Call X good when pi is injective on the closed cube ball B_2(X). This is intrinsic to pi(X): the image of the ball is exactly the quotient radius-two ball, by path lifting, and the cube ball has 1+N+binom(N,2) vertices. Thus a poset automorphism f sends good orbits to good orbits. Goodness implies trivial stabilizer: a nonidentity stabilizer moves some coordinate e and identifies the distinct neighbors X triangle {e} and X triangle {g(e)}.

If X is good and a,b are distinct coordinates, the orbits of X triangle {a}, X triangle {b} have exactly two common quotient neighbors, namely pi(X) and pi(X triangle {a,b}). Indeed any common neighbor has lifts adjacent to each of the two indicated labeled graphs; both lifts lie in B_2(X), hence coincide, and the corresponding two cube vertices have exactly those two common neighbors. These neighbors are distinct by goodness.

Let C be a connected component of the induced subgraph of B on good vertices. Fix X0 in C and a lift H0 of f(pi(X0)). The N neighbors are distinct at both centers, so f defines a unique permutation sigma of E by
```
f(pi(X0 triangle {a})) = pi(H0 triangle {sigma(a)}).
```
Since f preserves rank and the sign of a one-edge rank change, sigma carries X0 onto H0. Hence H0 = sigma(X0) as subsets of E.

Induct along a cube path inside C. Suppose for a center X the formulas f(pi(X)) = pi(sigma(X)) and f(pi(X triangle {b})) = pi(sigma(X) triangle {sigma(b)}) hold for every coordinate b. If X' = X triangle {a} is in C, its image lift is sigma(X'). For b=a the neighbor formula is the known center formula. For b != a the two-common-neighbor characterization at X and sigma(X) forces the formula for X' triangle {b}, since the common neighbor other than the center is unique. This proves by induction that
```
f(pi(Z)) = pi(sigma(Z)) for every Z in C or adjacent to C.  (1)
```
No assumption about goodness of an adjacent vertex outside C is needed.

## 2. A giant component forces sigma to normalize Gamma

Suppose C contains more than half of B. Goodness is Gamma-invariant and Gamma acts by cube automorphisms, so C is Gamma-invariant (two components of size > half cannot be disjoint). Let g belong to Gamma. By (1), sigma(g X0) and sigma(X0) have the same orbit. Choose h in Gamma such that sigma(g X0)=h sigma(X0). For each a in E, both g X0 and X0 are in C; (1) at their neighbors and invariance under g give
```
pi(sigma(g(X0 triangle {a}))) =
pi(h sigma(X0 triangle {a})).
```
The two displayed representatives lie in the radius-one ball of the same good center sigma(g X0). Injectivity implies equality. Taking symmetric differences with the center proves sigma(g(a))=h(sigma(a)) for every a. Hence sigma g sigma^{-1}=h in Gamma. Since Gamma is finite, sigma normalizes Gamma.

For n >= 32, the normalizer of the edge action of S_n in S_E is Gamma itself. Indeed the action on unordered pairs of distinct edges has two orbits, intersecting and disjoint. A normalizer permutes these orbits, but the valencies 2(n-2) and binom(n-2,2) differ for n >= 32. It therefore preserves the line graph L(K_n). Every clique of pairwise incident edges with at least four members lies in a single vertex-star: if three edges are pairwise incident without a common endpoint they form a triangle, and no fourth distinct edge meets all three. The maximum cliques are exactly the n stars, each of size n-1. Thus sigma permutes the stars; every coordinate is the unique intersection of two distinct stars, so sigma is induced by this vertex permutation. By (1), f fixes pi(C) and its quotient neighbors pointwise.

## 3. A quantitative giant component

A sufficient condition for X to be good is d(X,gX)>4 for every nonidentity g in Gamma, where d is cube distance. If distinct Y,Z in B_2(X) satisfy Z=gY then g is nonidentity and d(X,gX) <= d(X,Z)+d(gY,gX) <=4.

Let X be a uniformly random labeled graph. For a vertex permutation with support k >=2, write
```
M = N - binom(n-k,2),  m_min = M-floor(k/2).
```
Its moved edge coordinates number m between m_min and M: fixed edges are either between two fixed vertices or the pair forming a vertex 2-cycle. Partition the moved coordinates into cycles, of number c <= floor(m/2). On each cycle, the disagreements between X and gX are the transition locations of a cyclic bit string. Any valid set of transition locations has even size on each cycle, and determines the string up to its first bit. Hence the number of valid strings with at most four disagreements is at most 2^c(1+binom(m,2)+binom(m,4)). Dividing by 2^m and bounding yields probability at most
```
(1+binom(M,2)+binom(M,4)) / 2^ceil(m_min/2).
```
For a transposition (k=2), the action has n-2 moved 2-cycles, so the exact probability is (1+(n-2)+binom(n-2,2))/2^(n-2).

Let D_k be the number of derangements of k points (D_0=1,D_1=0,D_k=(k-1)(D_(k-1)+D_(k-2))). Define epsilon_n as the sum over k=2,...,n of binom(n,k)D_k times the corresponding probability bound above. A union bound shows the proportion beta of bad vertices is at most epsilon_n. The companion exact-arithmetic Python certificate checks (N+1)epsilon_n<1 for 32<=n<200. For n>=200, m_min>=k(n-2)/2, the probability for any support k is at most 5 N^4 2^(-k(n-2)/4), and the number of such permutations is at most n^k. With q=n 2^(-(n-2)/4), q<1/2 for n>=200, so
```
epsilon_n <= 5 N^4 q^2/(1-q) <= 10 N^4 n^2 2^(-(n-2)/2).
```
Thus (N+1)epsilon_n <= 10 n^12 2^(-(n-2)/2)<1: at n=200 the inequality is 10*200^12<2^99, and the ratio at each increment is at most (201/200)^12/sqrt(2)<1. Similarly q is decreasing there. The exact certificate checks these integer inequalities too.

For completeness, every subset S of a dimension-N cube of size at most 2^(N-1) has at least |S| boundary edges. An elementary stronger bound is |partial S|>=min(|S|,2^N-|S|). Prove by induction on dimension: split into two halves of size L=2^(N-1) containing a,b points, with a<=b. The boundary is at least min(a,L-a)+min(b,L-b)+(b-a) by induction and the vertical matching. If b<=L/2, this is 2b>=a+b; if a>=L/2 it is 2(L-a)>=2L-a-b; if a<=L/2<=b it is L>=min(a+b,2L-a-b). The base cube is immediate.

If every good component has size at most half the cube, summing boundary edges over all such components gives at least the number of good vertices, but every such boundary goes to a bad vertex, so at most N times the bad count. This contradicts (N+1)beta<1. Hence a unique giant C exists; applying the same argument to the other good components gives
```
|C| >= 2^N - (N+1)|bad| >= (1-(N+1)epsilon_n)2^N.
```
The component is canonical because goodness is intrinsic in the quotient and the component of > half the labeled cube is invariant under Gamma; the claim of canonicity here does not require the quotient to identify the giant by unweighted cardinality. Section 2 now proves the lower bound on fixed orbits since an orbit has at most n! representatives.

Finally Burnside's lemma gives
```
|P_n|=(2^N/n!)(1+sum_(g!=1) Pr[gX=X]) <= (2^N/n!)(1+epsilon_n).
```
Therefore the proportion fixed by every automorphism is at least
```
(1-(N+1)epsilon_n)/(1+epsilon_n),
```
which tends to 1 by the displayed exponential estimate. The proof uses no edge reconstruction hypothesis.

## 4. Remaining obstruction

The argument fixes the giant and its neighbors, not all singular vertices. Equality of rank and of all distances to the giant need not obviously distinguish very sparse or very dense graphs: many small graph patterns occur in all generic graphs. A proof of total rigidity needs either additional order-theoretic propagation or a separate treatment of the residual orbits. The known n=5,...,8 computation does not fill the gap. This result is an author-level partial theorem, not a complete solution or a verified original result.
