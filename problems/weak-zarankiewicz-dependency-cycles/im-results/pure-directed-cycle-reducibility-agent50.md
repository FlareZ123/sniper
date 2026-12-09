# Pure directed dependency cycles of every length can be reducible

Agent 50, 2026-12-01. Exact counterexample theorem complementary to the [safe permutation-cycle theorem](permutation-cycle-rank-agent50.md) and [path-pair obstruction](path-pair-reducibility-agent50.md). It rules out universal permission of longer cycles even when every noncomplementary 2-cycle is excluded. Independent mathematical reviews and priority pending.

## Theorem
For every k>=3 there exists a simple limited augmented bipartite graph on
```
n=k+1, N=binom(n,2), m=N+k+1,
|E1|=2N+k+1, |E2|=k,
```
satisfying the weak conditions W1, W2', W3, whose dependency digraph is a single oriented simple k-cycle (no 2-cycles). Its exact rank is
```
SOS(P_G)=2N+2k=|E1|+|E2|-1.
```
More generally a fixed-point-free permutation all of whose cycles have length at least three may replace the k-cycle. This gives exactly the directed permutation cycles, with the same rank.

## Construction and admissibility
Let C={0,...,k-1} with indices modulo k, plus anchor column p. Use a central row A, rows B_i for i in C, and one outside row r_{ab} for each unordered pair of distinct columns a,b. The base 1-edges are (A,p), (B_i,i) for i in C, and both pair cells in each outside row. The 2-edges are
```
e_i = ((A,i),(B_i,i+1)).
```
All cells are distinct as required by simplicity. The underlying 1-edge graph has each column pair together only in its designated outside row. All its rows have degree one or two and it uses every column pair once. The pair-count bound z(m,n)<=m+binom(n,2) (sum_r binom(d_r,2)<=binom(n,2), d_r<=1+binom(d_r,2)) is attained.

The opposite cells of e_i are (A,i+1), the half of e_{i+1}, and (B_i,i), a 1-edge. Thus W2' holds and the dependency digraph has precisely the arcs e_i->e_{i+1}. W3 holds: any two 2-edges share row A, and any vertex-disjoint 1-edge (r,c) has c outside {i,i+1}, so (B_i,c) is vacant. W1 holds by extremality and C4-freeness. For k>=3 the dependency graph has no directed 2-cycle, complementary or otherwise.

## Explicit rank upper bound
We construct coefficient vectors in a real Euclidean space of dimension 2N+2k. Use mutually orthonormal vectors w_{ab,a},w_{ab,b} for all outside rows, and mutually orthonormal vectors a_i,b_i (i in C), also perpendicular to all outside vectors. Assign the outside vectors to their cells, a_i to (B_i,i), and b_i to (B_i,i+1).

Choose antisymmetric real weights t_{ij}=-t_{ji} on pairs of columns. Set
```
t_{pi}^2=1/k                 for i in C,
t_{ij}^2=(k-2)/(2k(k-1))      for distinct i,j in C.
```
Choose either sign for each unordered pair and use the opposite sign in the reverse orientation. Then sum_{j!=p}t_{pj}^2=1, and sum_{j!=i}t_{ij}^2=1/2 for each i in C. Assign the central vectors
```
g_{A,p}=sum_{j in C} t_{pj} w_{pj,j},
g_{A,i}=(b_i+a_{i-1})/2 + sum_{j!=i} t_{ij} w_{ij,j}.
```
Here w_{ij,j} denotes the outside basis vector for column j in the row indexed by the unordered pair {i,j}. Every vacant cell is assigned the zero vector.

To verify the polynomial exactly, note first that each assigned occupied vector is unit: the two central summands have squared norms 1/2 and 1/2, and the anchor has squared norm one. The central-row vectors are mutually orthogonal, since their supports in both orthonormal bases are disjoint. Distinct occupied vectors in a common row or column are orthogonal; for example g_{A,i} uses only the other-column outside vector in each pair row, and its B-row components lie in columns i+1 and i-1, not i.

For any rectangle with neither row A, all coefficient cross products vanish. For A and an outside row indexed by {i,j}, the only possibly nonzero rectangle cross products are <g_{A,i},w_{ij,j}>=t_{ij} and <g_{A,j},w_{ij,i}>=t_{ji}, which cancel. For A and B_i, the only nonzero cross products are <g_{A,i},b_i>=1/2 and <g_{A,i+1},a_i>=1/2, which sum to one on the rectangle for e_i. All other rectangle coefficients are zero.

The Gram coefficient identities therefore agree exactly with P_G. Taking coordinates of the vectors as coefficients of bilinear forms gives a decomposition into 2N+2k squares, one fewer than displayed.

## Exact rank lower bound
In any real bilinear SOS decomposition, let W be the span of the outside coefficient vectors. As before they are orthonormal (no target 2-edge involves an outside row; the crossed products vanish by the C4-free outside base), so dim W=2N.

The two occupied coefficient vectors in each B_i row are unit and orthogonal, and all 2k B-row vectors are mutually orthogonal: distinct B_i and B_j row supports {i,i+1} and {j,j+1} share at most one column, and no target 2-edge uses both B rows. For each B_i vector, its only possibly nonzero inner product with an outside basis vector occurs in the outside row indexed by {i,i+1}, at the other column. Indeed same-column dots vanish; for any outside row with distinct columns, the crossed product can be nonzero only if both columns belong to the B_i row support. By the rectangle identity the two possible dots are s_i and -s_i. The projections of all 2k B-row vectors onto W thus have pairwise disjoint basis supports (the unordered pairs {i,i+1} are distinct for k>=3).

We must show |s_i|<1. If |s_i|=1, the B_i vectors equal, up to signs, the opposite-column outside vectors in row {i,i+1}. But then both terms in the target rectangle identity
```
<g_{A,i},g_{B_i,i+1}> + <g_{A,i+1},g_{B_i,i}> = 1
```
are zero by same-column orthogonality with the corresponding outside vectors. This contradiction proves strictness. The 2k B-row residuals after projection onto W-perp are therefore nonzero and mutually orthogonal. Together with the outside basis they give a rank lower bound 2N+2k, matching the upper bound. This proof works for a permutation with no cycles of length one or two, replacing i+1 and i-1 by pi(i),pi^{-1}(i).

## Arbitrarily many pure cycles and unbounded deficit
Use disjoint blocks of cycle columns C_b, each of size k_b>=3, and one distinct anchor column p_b per block. Let n=sum_b(k_b+1), N=binom(n,2), and use the same global N outside pair rows. Introduce A_b,B_{b,i} for each block with the above cell pattern, and no occupied cells in other block columns. The base is still limited, all W1/W2'/W3 checks hold, and dependencies are the disjoint pure directed cycles. The Gram upper construction has disjoint W supports for different blocks, and disjoint B bases. The lower proof holds because all B-row supports are distinct pairs. Thus with B blocks,
```
m=N+sum_b(k_b+1),
SOS(P_G)=2N+2 sum_b k_b = |E1|+|E2|-B.
```
The same argument permits cycle-column sets forming a linear hypergraph (pairwise intersection at most one) if their anchor columns are distinct and outside every cycle-column set. The W supports used by different blocks are still disjoint, and the B-row supports are distinct pairs. Arbitrarily large deficits occur with every dependency component a directed cycle of any fixed prescribed length >=3 and no 2-cycles.

## Consequence for Open Problems item 2
Together with the positive companion theorem, this answers both existence and the limitation of a length-only relaxation: long cycles can be safe, but permitting all cycles of a given length k>=3 is not safe, even if the remaining digraph is exactly a single directed k-cycle and all other weak conditions are met. The safe examples in the companion theorem have bidirected permutation cycles; these negative examples have pure directed permutation cycles. No claim is made that every pure directed cycle is unsafe, nor that an entire graph with some cycle is necessarily reducible. The result is exact and analytic, with no numerical SDP or unverified rank estimate. The published source's W3 empty-cell criterion is used; the preprint has a wording/indexing issue. Scoped novelty search found no matching theorem, but later papers need full comparison. No additional original-problem count: same source question.
