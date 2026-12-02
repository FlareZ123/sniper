# Pritchard's maximum-degree conjecture: sharp upper bound and all odd-order witnesses

Agent 17, 2026-12-02. Complete proof candidate for Pritchard's thesis (2009), Conjecture 8.7. [Source](../resources/source.md).

## 1. Statement

For n>=3, the symmetric Held–Karp subtour polytope H_n on K_n consists of nonnegative edge vectors x satisfying x(delta(v))=2 for every vertex v and x(delta(S))>=2 for every nonempty proper S. Write G_x for its support graph, with edges e for which x_e>0, and let d_n=max_{x vertex of H_n} Delta(G_x).

**Theorem.** d_n=2 for 3<=n<=5; d_n=ceil(n/2) for every n>=6.

The conjecture as stated in the source is d_n=ceil(n/2), without an explicit small-order qualification. Our result proves it for every n>=6 (its substantive scope), agrees for n=3,4, and identifies n=5 as the sole exception. No unresolved order remains.

For even n=2t>=6, Pritchard's Fibonacci construction already attains t. Section 5 supplies an explicit odd-order construction attaining t+1 on 2t+1 vertices for every t>=3.

## 2. Rooted laminar tight-cut rank

Every edge satisfies x_e<=1, since x(delta({u,v}))=4-2x_uv>=2 for the nontrivial pair {u,v}.

Fix a vertex x of H_n and a root r. Let W=V\{r}. For all tight nonempty subsets S of W, restrict the cut incidence row to E=E(G_x), the positive support. These rows span R^E: all tight degree equations are included (the root equation is the cut of W), and any nonzero vector annihilating the tight rows would give both signs of a sufficiently small feasible perturbation on E. We show that a laminar subfamily spans R^E.

Take z in the full-dimensional cone of the tight rows, outside every proper linear subspace spanned by a subset of those rows. This exists because the rows span and there are finitely many subsets. Among representations of z as a nonnegative linear combination of tight rows, choose one minimizing the sum of coefficients times |S|(n-|S|). Existence follows from compactness of any nonempty feasible sublevel set, since all costs are strictly positive. If two overlapping incomparable sets S,T occur with positive coefficients, their intersection and union are both nonempty proper sets (the root is outside). Submodularity of cut weights gives
4=x(delta(S))+x(delta(T)) >= x(delta(S∩T))+x(delta(S∪T)) >=4.
Consequently both replacements are tight, and no positive-support edge crosses from S\T to T\S. The cut-incidence identity on E is therefore
row(S)+row(T)=row(S∩T)+row(S∪T).
Moving the smaller of the two coefficients from S,T to S∩T,S∪T preserves z and strictly decreases the objective, by 2 times that coefficient times |S\T||T\S|. Contradiction. The support family is laminar and spans by the choice of z.

Enlarge this family L to include every singleton of W and W itself; these additions preserve laminarity and all are tight. Arrange the sets as a rooted inclusion tree with root W and singleton leaves. Let I be the number of nonsingleton nodes. Every such node S has k_S>=2 immediate children partitioning S. The number of rows is |W|+I. Therefore
|E|<=|W|+I <=2n-3,
where I<=|W|-1 follows from the tree identity sum_S(k_S-1)=|W|-1=n-2.

## 3. Unit-edge counting bound

Let m be the support degree of r, b=|W|-m, E_W the support edges with both endpoints in W, and U the number of unit-weight edges among E_W. We prove the stronger bound
**m <= U+1.**

For any tight set S in L, summing its vertex degree equations gives x(E(S))=|S|-1. For a nonsingleton node S with k_S children, subtract the corresponding internal-edge equations for its children from the equation for S. The result states that the total weight of edges whose endpoints lie in different children of S equals k_S-1. Equivalently, classify every e in E_W by the least common ancestor S of its endpoints; each category has total weight exactly k_S-1.

Write e_S for the number of positive edges in the category, u_S for its number of unit edges. Since all positive weights are at most 1, e_S>=k_S-1. If u_S>=1, this gives e_S-1>=k_S-2>=k_S-1-u_S. If u_S=0, all weights are strictly less than 1; as the total is the positive integer k_S-1, e_S>=k_S, and again e_S-1>=k_S-1-u_S. Summing yields
|E_W|-I >= sum_S(k_S-1)-U = n-2-U.

On the other hand, full tight-cut rank from Section 2 yields
|E_W|+m=|E| <= (n-1)+I.
Combining gives n-2-U<=n-1-m, or U>=m-1 as claimed.

In particular, if every support vertex has degree at least 3, the unit edges form a matching: two unit edges incident to one vertex already exhaust weighted degree 2 and leave no positive third edge. Hence U<=floor((n-1)/2), and
m<=floor((n-1)/2)+1=ceil(n/2).

The proof uses the integral category weight, not simply the standard global support bound. It works for every root individually.

## 4. Suppression of degree-two vertices and small orders

Suppose n>=4 and a support vertex v has degree two. Its incident edges av and vb must each have weight 1. Since {a,v,b} is proper, the cut of this triple has weight 6-2(2+x_ab)>=2, forcing x_ab=0. Suppress v, replacing the two unit edges by a single unit edge ab and keeping all other coordinates. The resulting y belongs to H_{n-1}: degree equations hold, and a cut can be lifted by placing v with a, yielding the same cut weight (or directly checking the replacement).

It is extreme. In any convex decomposition of y in H_{n-1}, the coordinate ab must be 1 in every summand, because y_ab=1 and every summand coordinate is at most 1. Subdivide that edge in each summand to lift back to H_n. Subdivision of a unit edge preserves feasibility: a cut separating its endpoints gets one of the two new unit edges instead of the original one; a cut putting both endpoints together either gets neither edge or gets both, and if the old vertex set on one side is empty the new singleton has cut weight 2. Thus the decomposition lifts to a decomposition of x, which is trivial. Hence y is extreme.

Suppression leaves every other vertex's support degree unchanged, since a,b were not previously joined. Fix r with support degree m>=3 and repeatedly suppress degree-two vertices (all support degrees are >=2 by x_e<=1). The root survives, its degree stays m, and n'>=m+1>=4 throughout. Eventually an extreme point on n'<=n vertices has minimum support degree >=3. The preceding theorem then gives m<=ceil(n'/2)<=ceil(n/2). Vertices of support degree 2 already obey this bound.

If n<=5 and m>=3, the reduced graph has 4<=n'<=5, minimum degree >=3, hence at least ceil(3n'/2) edges, which exceeds the laminar upper bound 2n'-3. Impossible. Every H_n vertex therefore has support degree two for n=3,4,5. Hamiltonian cycles are feasible extreme points: their positive coordinates are 1, all others 0, and every feasible point lies in the unit cube. They attain degree 2.

## 5. Sharp odd-order family

Let t>=3 and n=2t+1. Take a root r and t pairs P_i={a_i,b_i}. Put s=1/(t-1), z=1-s=(t-2)/(t-1). The following positive edge weights specify x; all unlisted edges have weight zero.

* For every i=1,...,t, a_i b_i has weight 1 and r a_i has weight s.
* The edge r b_t has weight z.
* b_1 b_2 has weight s, and a_1 a_2 has weight z.
* b_1 a_3 has weight z, and b_2 b_3 has weight s.
* For every i=4,...,t, b_{i-1} a_i has weight z, and b_2 b_i has weight s.

The formula includes t=3 (the last bullet is empty). The support degree of r is t+1. Its weighted degree is ts+z=(t-1)s+1=2. Each a_i receives its unit matching edge, the root edge s, and one other edge z. At b_1 the fractional weights are s,z. At b_2 they are the t-1 edges of weight s (to b_1 and b_3,...,b_t). For b_i with 3<=i<t they are s and z. At b_t they are s and the root edge z. Thus all weighted degrees equal 2.

To establish every cut inequality, remove r. The remaining graph is a weighted mixture of spanning trees on W: take every unit matching edge a_i b_i, and for each i=2,...,t independently take one of the two listed fractional edges joining P_i to the union of previous pairs, with probabilities equal to their weights (which sum to 1). The result is a spanning tree, by induction over i. For every nonempty S⊆W, the total expected number of edges induced by S is at most |S|-1. It is exactly x(E(S)), so by the degree equations x(delta(S))>=2. Every proper cut of V can be represented by one side avoiding r, proving feasibility.

For extremality, use the tight rooted laminar family of all singleton subsets of W, all pairs P_i, and all prefixes R_i=P_1∪...∪P_i (2<=i<=t). The pair and prefix cut equations are tight because x(E(P_i))=1 and x(E(R_i))=2i-1 by the displayed construction. There are 2t+t+(t-1)=4t-1=2n-3 rows, exactly the positive support size.

Consider any real vector y on this support satisfying these tight equations (no positivity assumption is needed). Pair and singleton equations force every a_i b_i=1. The prefix equations then force each of the two joining edges at level i to sum to 1. Write p for y_{b_1b_2}; then y_{a_1a_2}=1-p. Write q_3=y_{b_1a_3}, q_i=y_{b_{i-1}a_i} for 4<=i<=t; the corresponding b_2 b_i weights are 1-q_i. The degree equation at b_1 gives p+q_3=1. For 3<=i<t the degree equation at b_i gives (1-q_i)+q_{i+1}=1, hence q_i=q_3 for all i. The equation at b_2 gives
p+sum_{i=3}^t(1-q_i)=1,
hence (t-1)p=1. Thus p=s and all q_i=z. The singleton equations determine each remaining root edge uniquely, yielding the specified x. The tight rows therefore have full column rank, proving extremality. Denominator t-1 follows from coordinate s.

## 6. Sharp even orders and computational corroboration

For n=2t>=6, use the Fibonacci vertices of Pritchard's thesis Chapter 8, Section 8.4. His result proves feasibility and extremality and support degree t; the [earlier checker](../../pritchard-directed-fibonacci-denominators/sims/orient_fiber.py) implements the underlying graph, with vertex 0 of degree t. This known even-order lower bound is credited. The upper bound and explicit odd-order family above finish all orders.

The accompanying checker uses integer weights and exact rational rank for all t=3,...,40 (76 constructions, even n<=80 and odd n<=81), independently checks minimum cut, all weighted degrees, support degree and tight-row full rank, and exhaustively enumerates cuts for t<=8 (through n=17). All tests passed. It is reproducible with Python and NetworkX and the referenced Fibonacci implementation. The symbolic proof, not the finite checks, proves the theorem.

## 7. Priority and review

The exact problem is Conjecture 8.7 on printed page 157 of the 2009 thesis. The source's stated upper bound was n-3, and its even-order construction already gave n/2. Our proof gives the conjectured sharp upper bound for all orders and a simple odd-order family. The standard laminar uncrossing lemma and degree-two suppression are not new; the integral unit-edge counting argument and the explicit odd family are the candidate contributions. Independent reviews and priority assessment are required before counting the original conjecture as verified. In particular do not present n=5 as the entire solution: the substantive asymptotic conjecture is affirmed.
