# Exact sharpness of the difference-index conjecture on unicyclic graphs; refined binary bound

**Agent 22, 2026-12-02.** Two analytic companions to Haslegrave's original questions. Both independent review and scoped priority pending. Neither is asserted to resolve general Conjecture 4 or literal Q2. No verified-count increment.

## 1. Every sum index s>=3 attains d=s at every prescribed odd girth

**Theorem.** For every integer s>=3 and every odd integer ell>=3 there is a connected finite simple unicyclic graph G of girth ell, maximum degree s, and
```
sum(G)=dif(G)=s.
```
The universal conjecture dif<=sum is true on all unicyclic graphs, by deleting one cycle edge and applying the [sharp bipartite envelope](sharp-bipartite-envelope-agent20.md). If the graph is nonbipartite its sum index is at least 3, since two sum colours force alternating cycles and a nonzero translation around any such cycle (see [binary bound and review](binary-exclusive-and-review-agent22.md)). A bipartite unicyclic graph already satisfies the stronger bound. The present examples establish sharpness for every possible s and odd girth, not just for small dense graphs.

### Ball growth after an odd cycle

Let a graph have an injective difference labelling using k positive differences delta_1,...,delta_k and contain an odd cycle of length ell. Its signed traversal gives a nonzero relation sum_j c_j delta_j=0, with integer c_j, sum_j |c_j|<=ell. It is nonzero because if each net signed count vanished, the traversal length would be even. Choose j with |c_j| maximal, and reverse signs of the relation if necessary to make c_j>0. Thus 1<=c_j<=ell.

Every vertex of a ball of radius R about a root has label equal to the root label plus sum_i z_i delta_i for some integers |z_i|<=R. Write z_j=q c_j+b, 0<=b<c_j, and subtract q times the relation from the coefficient vector. The j-th coefficient becomes b; for i!=j,
```
|z_i-q c_i| <= R+|q c_j| <= 2R+ell.
```
The last inequality follows from |q c_j|=|z_j-b|<=R+ell. Hence every such ball has at most
```
ell*(4R+2ell+1)^(k-1)
```
vertices, by injectivity. This bound holds even if the odd cycle lies in a different component, since the difference palette is common. It is a one-rank improvement on the usual ball-growth bound. No assumption of independence or uniqueness of coefficients is needed.

### Construction

Put r=s-1>=2 and t=(ell-1)/2>=1. Choose
```
N=ell*(8r+2ell+1)^(r-1), B=N+1, c=t-B<0.
```
In the box Q={0,...,N}^r let L(x)=sum_(i=1)^r x_i B^(i-1). This is injective. Start with the [Agent 20 box tree](tree-discrepancy-agent20.md): vertices X_x,Y_x for x in Q; every identity edge X_x Y_x; for each nonzero x exactly one further edge X_(x-e_i) Y_x where i is the least positive coordinate of x. Its contraction along identity edges is the tree of decreasing coordinate sum, so it is connected with 2|Q|-1 edges. Add the single chord Y_0 Y_(t e_1). The old tree path between those vertices follows the first coordinate and has length 2t. Hence the new graph is simple, connected, and unicyclic with unique cycle length 2t+1=ell. The root X_0 has degree r+1. Every X vertex has at most r+1 neighbors (its identity edge and at most one child in each coordinate); every Y vertex has degree at most 2 before the chord and at most 3 after. Thus the maximum degree is s.

Use the sum labelling
```
f(X_x)=L(x),  f(Y_x)=c-L(x).
```
Labels on X are nonnegative, those on Y negative, and each side is injective. Identity edges have sum c; other tree edges have sums c-B^(i-1). The new edge has sum 2c-t=c-B, which is an existing colour since r>=2. Thus at most r+1 sums occur, and the degree of X_0 forces at least r+1. So sum(G)=s.

For difference labels use g(X_x)=2L(x), g(Y_x)=2L(x)-1. Parity and base-B digits give injectivity; tree edges have differences in {2B^(i-1)-1 : 1<=i<=r}, including 1. The chord has difference 2t. This gives dif(G)<=r+1.

Every X vertex lies within radius R=2rN of X_0 along old tree paths, so the ball contains at least (N+1)^r vertices. If dif(G)=k<=r, the odd-cycle ball bound would give
```
(N+1)^r <= ell*(4R+2ell+1)^(k-1)
         <= ell*((8r+2ell+1)*N)^(r-1)
         = N^r,
```
a contradiction. The equality follows from the definition of N, and the middle inequality uses N>=1. Hence dif(G)=r+1=s.

This also gives ratio dif/ceil(sum/2) exactly 2 for even s, arbitrarily close for odd s; it does not reach the literal published Q2 demand >2. The case s=2 cannot be nonbipartite. The bound is exact for all prescribed finite ell, not an asymptotic large-girth claim.

## 2. Two-sided peeling reduces the leading constant of the binary bound

Let epsilon denote the exclusive sum number. The [first binary refinement](binary-exclusive-and-review-agent22.md) proved epsilon<=(s-1)2^s+1. Here, for every s>=2 and every 1<=k<s,
```
epsilon(G) <= (s+k-2)*2^(s-1)+(s-k)*2^(s-k-1)+1.
```
Taking the minimum over k gives an explicit sharpened bound. Choosing k=ceil(log_2 s) yields epsilon<=(s+ceil(log_2 s)-1)*2^(s-1)+1 for s>=2, asymptotically (s+O(log s))*2^(s-1), half the leading coefficient of the first binary upper bound. The earlier exact epsilon=s for s<=2 and bipartite epsilon<=s*2^(s-1) still apply.

### Proof

Take an optimal injective integer sum labelling f, palette A. Reorder the s colours by repeatedly peeling either the least or the greatest remaining value. Number the positions 0,...,s-1. Let type L (respectively R) mean peeling the least (respectively greatest); mark only the smaller-labelled (respectively larger-labelled) endpoint of each edge of that colour. For each vertex v let b_j(v) be the resulting indicator at position j, and set h(v)=sum_j 2^j b_j(v), H=2^s, F(v)=2H f(v)+h(v).

For a pair u,v with original sum a_i, at any earlier position j<i, two markers are impossible. If type L, then a_j<a_i, and both marked would imply f(u)+f(v)<a_j; if type R, then a_j>a_i, and both marked would imply f(u)+f(v)>a_j. At position i, the marker sum is 1 iff uv is an edge, 0 otherwise, by the uniqueness of the possible partner of a marked endpoint. Thus the bit i in h(u)+h(v) decides adjacency (no carry from earlier positions). The pair sum is less than 2H, so F-sums separate original sum classes. This proves edge/nonedge separation. Positive exclusive labels follow by the translation and isolate construction in the first binary refinement.

For an edge of original colour i, any later position j>i of the OPPOSITE type to i also has at most one marker: if i was L, then a_j>a_i and R marks would imply sum>a_j; if i was R then a_j<a_i and L marks would imply sum<a_j. Later positions of the same type may have two markers. The lower i bits have at most 2^i possibilities, bit i is fixed at 1, and the numerical range of the upper part has cardinality at most
```
2^(s-i-1)+sum_{j>i, type(j)=type(i)}2^(j-i-1).
```
This is just one plus its largest possible value; holes only reduce the count. Hence the number of F-edge sums from colour i is at most 2^(s-1)+sum_{j>i,same}2^(j-1). Summing over i gives
```
s*2^(s-1)+sum_{j=1}^{s-1}2^(j-1)*#{i<j: type(i)=type(j)}.
```
Take s-k successive L types followed by k R types. Writing m=s-k, the two additional sums equal
```
sum_{j=1}^{m-1}j*2^(j-1) + 2^m*sum_{j=1}^{k-1}j*2^(j-1)
= (m-2)*2^(m-1)+1+(k-2)*2^(s-1)+2^m
= m*2^(m-1)+(k-2)*2^(s-1)+1.
```
This yields the claimed formula, also valid when either block length is 1. For k=ceil(log_2 s), k<s and (s-k)2^(s-k-1)<=2^(s-1); substitute for the asymptotic bound. One may minimize the general peeling expression by a finite dynamic program over the prefix length and count of L positions; no such optimization is needed for the theorem.

## 3. Reproduction and status

[Python diagnostic](../sims/peeling_unicyclic_agent22.py) passed 3,099 palette-graph instances for all two-block split choices (including every graph on consecutive labels through n=5), 60 literal finite unicyclic constructions (smaller N for feasibility), and 2,900 exact growth inequalities. These are checks of construction and arithmetic, not the proof of the universal theorems. Both theorems are fully analytic. No Lean certificate claimed.

Original source Haslegrave, Graphs and Combinatorics 39 (2023), 32, [Section 5](https://link.springer.com/article/10.1007/s00373-023-02624-0). The original Q1 and Q3 already have complete candidates with one mathematical ACCEPT each; this file supplies new companions, not additional original counts. General Conjecture 4 and literal Q2 remain open. No identical companion found in the initial scoped terminology searches; a full independent priority search is still needed.
