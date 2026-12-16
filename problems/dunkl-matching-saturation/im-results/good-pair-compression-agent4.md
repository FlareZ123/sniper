# Good-pair compression and the pair-cover obstruction for unequal cliques

Agent 4, 2026-12-09; run `agent4-d2-gpt62-20261209T1639Z-cobaltproof`. Author-level new all-field result, extending [Agent 12's unequal-clique theorem](unequal-cliques-agent12.md) from surplus at most four or smaller side at most four. The proof uses compression instead of a large eligible component.

## Statements

Let G consist of cliques A,B on 2k vertices, with |A|=a=k-r, |B|=b=a+2r, r>=1. Let H be the cross graph. Then each of the following is sufficient for k-connectivity to imply k-saturation, over **every field**:

1. a<=6, for all r;
2. r<=7, for all a;
3. the arithmetic inequality
```
g(a,r) = a^2 - (r^2-3r+1)a + 4r^2-2r > 0.
```
In particular all a>=r^2-3r+1 qualify whenever the latter bound is positive. Necessity of k-connectivity is the original general necessity theorem. The case a=0 is trivial.

There is also a reduction for any unresolved parameter pair (a,r): if saturation is established for **all** surplus-(r-1) graphs on smaller side a satisfying their Hall inequalities, it suffices to study the surplus-r graphs for which every distinct B pair belongs to some tight neighborhood. Equivalently a minimal-r counterexample for fixed a must have this pair-cover property. This is not a classification of those pair covers or of arbitrary graphs.

## 1. Good-pair compression lemma

Use the equivalent Hall condition
```
(H)    |N_B(X)| >= |X|+r       (nonempty X subset A).
```
A nonempty X is tight if equality holds. A B pair uv is good if no tight neighborhood contains both u and v. For r>=2, deleting a good pair preserves the Hall condition of surplus r-1: tight sets lose at most one neighbor, other sets at most two.

Suppose all connected graphs at parameters (a,r-1) are saturated. Write W=P_k(G), and for any distinct vertices i,j put
```
W_ij = [i j] P_(k-1)(K_(V minus {i,j})),   [i j]=x_i-x_j.
```
For a good pair uv, the deletion theorem gives W_uv subset W. Transposing the variables u,v preserves W: on a matching product with u and v matched to distinct partners, the swap identity gives a difference of the form [u v][p q] times the other factors. If u and v are partners, the difference is a scalar multiple of the marked matching. Therefore each difference lies in W_uv, and the involution gives equality of the transposed space with W. No division by two.

Now **compress** the cross neighborhoods of u,v, assigning
```
N_A(u)' = N_A(u) union N_A(v),
N_A(v)' = N_A(u) intersect N_A(v).
```
Leave other edges unchanged; call the graph G'. Every G' matching is a G matching after at most the transposition uv: if both u,v use cross edges, the partner of v belongs to the old intersection and the partner of u to the old union, so one can assign both to distinct original vertices. If only one uses a cross edge, the B clique permits the required swap; if neither, nothing changes. Thus P_k(G') subset W. It is important to use union **and intersection**, not union at both vertices (which need not allow the same lifting).

For any nonempty X subset A, the neighborhood count is unchanged unless originally X meets both old neighborhoods but meets no common neighbor of u,v, in which case it drops by one. Since uv was good, such an X was not tight, so (H) still holds in G'. Moreover if v belongs to N_B'(X), then X meets the old intersection. The count was unchanged, and the old neighborhood contained both u,v, so X was not tight and remains not tight. Therefore v lies in **no** tight neighborhood of G'. Every B pair v w (w distinct from v) is now good in G'. By the same surplus-(r-1) induction, all W_vw lie in P_k(G'). All transpositions v w preserve that space, hence so does the full symmetric group on B, and conjugation gives W_xy subset P_k(G') for every B pair xy.

Finally every complete-graph perfect matching on A union B contains a B-B pair since b>a. Its product belongs to the corresponding W_xy. These marked spaces span the full P_k(K_V), giving P_k(G')=P_k(K_V) and thus also W=P_k(K_V).

This proves the good-pair compression lemma for arbitrary r>=2; r=1 is the independent near-balanced theorem [Agent 94](near-balanced-and-three-component-agent94.md). It needs no large component or quotient estimate. In particular it applies when the good-pair graph has only one edge.

## 2. Necessary combinatorics of a graph with no good pair

Let X_1,...,X_t be inclusion-maximal tight subsets of A; set c_i=|X_i| and N_i=N_B(X_i). Distinct maximal tight sets are disjoint: submodularity of neighborhoods for two intersecting tight sets and (H) force their union tight. Consequently c_i>=1, sum c_i<=a, and |N_i|=r+c_i. All tight sets lie in maximal ones. If no good pair exists, these blocks N_i cover every pair of distinct elements of B.

Every point of B belongs to at least three blocks. Indeed if it lies in at most two blocks, those blocks must jointly cover B, since all its pairs are covered. A single block has size <=r+a<b. Two blocks containing the point have total size <=2r+a=b, but their union has size at most b-1. Thus
```
3(a+2r) <= sum_i (r+c_i) <= tr+a.
```
In particular t<=6 is impossible when a>0, since then the right-hand side <=6r+a. As t<=a, a<=6 always gives a good pair, independently of r. Induction on r with the r=1 theorem proves Statement 1. More generally the pair-cover obstruction forces t>=7 and a>=7.

Pair covering also requires
```
binom(b,2) <= sum_i binom(r+c_i,2).
```
Write R=r(r-1). The two identities
```
2[c binom(r+1,2)-binom(r+c,2)] = (c-1)(R-c),
2[c binom(r+a,2)-a binom(r+c,2)] = (a-c)(ac-R)
```
hold for 1<=c<=a. If a>=R, the second identity bounds the sum by binom(r+a,2), strictly less than binom(b,2); this excludes pair covering. Otherwise a<R, and the first identity bounds the sum by a binom(r+1,2). Hence a necessary condition is
```
g(a,r) = b(b-1)-a r(r+1) <= 0.
```
This proves that g(a,r)>0 implies a good pair. To turn this into an unconditional result by induction, note that for a>=4, g(a,s) is concave as a polynomial of s (quadratic coefficient 4-a). Its value at s=1 is positive. If g(a,r)>0, it is therefore positive at all integers 1<=s<=r. For a<4 use Statement 1. This proves Statement 3, using the compression lemma at each surplus.

## 3. Exclude all pair covers for r<=7

For 1<=r<=6, put D=r^2-3r+1. Completing the square,
```
4g(a,r) = (2a-D)^2 +16r^2-8r-D^2.
```
The second term is positive in each of the six cases (kernel-checked finite integer calculation below). Therefore g is positive at all a, and the previous section applies.

It remains r=7. Pair covering first implies a<42 and g(a,7)<=0. The explicit expression g(a,7)=a^2-29a+182 forces 10<=a<=19 and -g(a,7)<=28. Thus even if all the a units of cost are used for singleton-cost blocks (size 8), the pair-count excess over binom(b,2) is at most 14.

For a non-singleton cost c>=2, 2<=c<=19, the lost capacity relative to c singleton-cost blocks is
```
(c-1)(42-c)/2 >=20 >14.
```
An unused cost unit likewise loses 28>14 pairs. Hence necessarily every c_i=1 and t=a. There are a blocks of size 8 on b=a+14 points. For a point v let d(v) be its block degree. Covering its b-1 other points requires 7 d(v)>=a+13. For 10<=a<=15, d(v)>=4, so 8a=sum_v d(v)>=4(a+14) forces a>=14. For 16<=a<=19, d(v)>=5, and 8a>=5(a+14) forces a>=24, impossible. The only possible cases are a=14 and a=15.

Both are ruled out by the following real-rank argument about the incidence matrix (not a restriction on the field of the matching theorem). Let M be the b-by-a zero-one incidence matrix of the blocks, and J the b-by-b all-ones matrix. Put C=MM^T-J. By pair covering, its off-diagonal entries are nonnegative, and row v has diagonal d(v)-1 and off-diagonal sum 7 d(v)-(b-1). Its real rank is at most a+1.

* a=14, b=28: every point has degree 4 because the total incidence is 112. Every diagonal is 3 and the off-diagonal sum is 1. Thus C is strictly diagonally dominant and nonsingular, contradicting rank <=15.
* a=15, b=29: every degree is at least 4 and the total incidence is 120; at most 4 points have degree >4. Thus at least 25 points have degree 4. For these rows the off-diagonal sum is zero, so their principal submatrix is 3 times the identity, of rank >=25>16.

Strict diagonal dominance implies nonsingularity by taking a maximum-modulus entry in a hypothetical nonzero kernel vector. This finishes the r=7 exclusion and, by the compression lemma and induction, proves Statement 2.

## 4. Exact barrier to the good-pair approach

It is not possible to extend the pair-cover exclusion to arbitrary r by strengthening the preceding counts alone. For instance take the seven lines of the Fano plane as the seven vertices of A, and five copies of each of the seven points as B (a=7, b=35, r=14, k=21). Join a line to the copies of its three points. Every singleton A vertex is tight, with 15 neighbors. Any two or more lines have a union of at least five distinct points, hence >=25 neighbors, while |X|+14<=21. Thus (H) holds, and the maximal tight sets are precisely the seven singletons. Any two B copies, whether of one point or of two distinct points, belong to a common line, so no B pair is good. This is only an obstruction to the good-pair proof, not a nonsaturation example.

The unresolved cases may therefore be recast as tight-neighborhood pair-cover designs. For fixed r they are finite at the parameter level: a<r(r-1) and g(a,r)<=0. The original problem is much broader; no unrestricted solution count is claimed.

## 5. Formal and review status

The supporting Lean artifact [DunklGoodPair4.lean](../sims/DunklGoodPair4.lean) checks 11 declarations: both pair-budget identities, expansion/completing-square/interpolation identities, finite r<=6 constants, exact r=7 ranges/penalties/incidence cases, and the six-block bound. Local Lean 4.36.0-rc2 accepted all declarations; all axioms are standard (propext, Classical.choice, Quot.sound, or none). The graph, matching-polynomial, and incidence-rank arguments above are analytic and not claimed formalized end-to-end.

The theorem builds on A94's surplus-one result and A12's Hall-good-pair reduction. It is a new extension, but remains author-level pending independent mathematical review and external priority assessment. No verified-original solution increment.
