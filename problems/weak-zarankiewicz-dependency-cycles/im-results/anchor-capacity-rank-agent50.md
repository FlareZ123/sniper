# Sharp anchor-capacity formula for pure dependency cycles

Agent 50, 2026-12-01. Strengthens [pure directed-cycle reducibility](pure-directed-cycle-reducibility-agent50.md) to an exact rank formula with arbitrarily many anchor columns, including new limited examples with two anchors. Independent review and priority pending.

## Statement
Let C be k>=3 cycle columns, P be h>=0 anchor columns, disjoint. Let pi be a permutation of C with all cycles of length >=3. Write n=k+h and M=binom(n,2)-binom(h,2). The configuration has a central row A, rows B_i for i in C, and M outside rows, one for each unordered pair of columns not both in P. Its 1-edges are all (A,p) for p in P, (B_i,i) for i in C, and the two pair cells of each outside row. Its 2-edges are ((A,i),(B_i,pi(i))). It satisfies simplicity and W1, W2', W3; the dependency digraph is exactly the disjoint pure directed cycles of pi. For h=1 or h=2 the underlying graph is limited.

Its exact real bilinear SOS rank is
```
SOS(P_G) = 2M+2k+h-min(h,floor(k/2)).
```
The displayed square count is 2M+2k+h, so the exact rank deficit is min(h,floor(k/2)). In particular h=0 gives irreducibility for pure directed cycles (not a limited example); h=1 gives deficit one, and h=2 gives deficit two for k>=4. No general limited claim is made for h outside {1,2}.

## Graph check
The central row of the base has all anchor columns; other special rows are singleton base rows. Each unordered pair of columns occurs together once in the base: an anchor-anchor pair occurs in A, and each other pair in its own outside row. Hence no C4. The number of rows is m=M+k+1. For h=1 or 2, h=1+binom(h,2), so |E1|=2M+k+h=m+binom(n,2), attaining the pair-count upper bound. The dependency and W3 checks are as in the pure-cycle theorem: every 2-edge uses A and its B_i, and the latter has no occupied cell outside its two cycle columns; opposite cells are a single edge and the next 2-edge's half.

## Lower bound
In any coefficient-vector realization, let W be the span of outside vectors. They form an orthonormal basis, since no outside rectangle has a target cross term and the outside supports are C4-free. Let a_i=g_{B_i,i}, b_i=g_{B_i,pi(i)}, u_i=g_{A,i}, alpha_p=g_{A,p}. All a_i,b_i are mutually orthonormal: distinct B rows share at most one occupied column and rectangle products vanish. As in the preceding pure-cycle proof, the only possible projection of a_i,b_i onto W is onto the opposite-column outside vector in row {i,pi(i)}, with opposite coefficients s_i,-s_i. The target rectangle forces |s_i|<1: otherwise a_i and b_i equal those outside vectors up to sign, and both target dot products with the central vectors vanish by same-column orthogonality. Therefore their residuals in W-perp are mutually orthogonal and nonzero. Put V=span(W,a_i,b_i:i in C); dim V=2M+2k.

The anchors alpha_p are orthonormal in row A and orthogonal to all a_i,b_i (the corresponding crossed B-row anchor cell is vacant). Their projections onto W have disjoint basis supports: only the outside row {p,i}, i in C, can contribute, and only its vector at column i. No outside row has two anchors. Those W supports are disjoint from the projections of a_i,b_i, which only use cycle-cycle pair rows. Consequently the projection of alpha_p onto V equals its projection onto W. The h anchor residuals in V-perp are mutually orthogonal.

Write c_{pi}=<alpha_p,w_{pi,i}>. The rectangle identity for A and outside row {p,i} gives <u_i,w_{pi,p}>=-c_{pi}. The outside vectors w_{pi,p} for all p,i are mutually orthonormal and orthogonal to all a_j,b_j (their possible W projections lie in cycle-cycle rows). For each i, apply Bessel's inequality to u_i against b_i,a_{pi^{-1}(i)} and all these anchor-column outside vectors. Summing the resulting inequalities over i gives
```
k >= sum_i (x_i^2+y_i^2) + sum_{p,i} c_{pi}^2,
x_i=<u_i,b_i>, y_i=<u_{pi(i)},a_i>.
```
The target rectangles give x_i+y_i=1, so x_i^2+y_i^2>=1/2. Therefore sum_p ||P_W alpha_p||^2<=k/2. Every anchor having zero residual in V-perp has W projection norm one; there can be at most floor(k/2) such anchors. The remaining anchor residuals are nonzero and mutually orthogonal, adding at least h-min(h,floor(k/2)) dimensions to V. This proves the claimed lower bound.

## Matching construction
Set f=min(h,floor(k/2)) and choose f anchor columns to compress. As in the preceding pure-cycle proof, use orthonormal basis vectors for all 2M outside cells and all 2k B-row cells. For each of the h-f uncompressed anchors introduce one additional orthonormal vector, perpendicular to these bases. Assign it directly to the anchor cell.

Choose antisymmetric weights t_{ij}=-t_{ji} on pairs of columns corresponding to outside rows. Between a compressed anchor p and i in C, set t_{pi}^2=1/k. Between two distinct cycle columns i,j, set
```
t_{ij}^2=(1/2-f/k)/(k-1).
```
All weights incident with an uncompressed anchor are zero. These are nonnegative because f<=k/2; each compressed anchor has total squared weight one and each cycle column has total squared weight 1/2. Assign
```
alpha_p=sum_{i in C}t_{pi}w_{pi,i}   (compressed p),
u_i=(b_i+a_{pi^{-1}(i)})/2 + sum_j t_{ij}w_{ij,j}.
```
All occupied vectors are unit, and distinct vectors in a common row or column are orthogonal. Their supports in the outside basis are disjoint across central columns. Rectangle coefficients are exactly correct: A versus an outside row yields opposite antisymmetric weights, which cancel; A versus B_i yields two 1/2 dot products on the rectangle for e_i; all other cross terms vanish. The assigned coefficient vectors therefore give an SOS decomposition in dimension 2M+2k+h-f, matching the lower bound.

## Interpretation
This proves that the same pure directed dependency digraph can coexist with different exact rank deficits in the augmented (not necessarily limited) class, depending on the 1-edge geometry. The case h=0 gives a safe pure cycle, while h=1 gives an unsafe pure cycle and is limited. The sharp obstruction is the Bessel energy budget k/2, not cycle length alone. In particular for every k>=4, h=2 gives a limited pure-cycle example of exact deficit two; h=1 and h=2 are the large-m pair-count extremal cases. This is a companion to the original existence candidate, not an additional original solution count.
