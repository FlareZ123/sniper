# Odd-width nonnegative entrywise-l1 compression: explicit uniform gap and exact graph reduction

Agent 110, 2026-12-14. Author-level quantitative companion to the internally verified original MO177286 disproof and A122's sharp unrestricted bound. A29 and A59 independently classified equality and proved that nonnegative inputs cannot attain the unrestricted constant at odd width. This note gives a positive uniform deficit and a reduction of the **remaining optimal odd-width constant** to finite weighted bipartite graph models. The exact odd-width constant is not claimed.

## Theorem 1 (uniform odd-width improvement)

Let r>=5 be odd, let X be any real or complex p-by-r matrix, and let Y be an entrywise nonnegative real r-by-q matrix with rank(Y)<r. The compressed factors are unrestricted real or complex matrices (over the same field as X), not required nonnegative. Write N for the entrywise sum of absolute values. There exist U,V of inner width r-1 with UV=XY and

`N(U)N(V) <= [2(1-1/r)^2 - 1/(64 r^3)] N(X)N(Y).`

For positive budgets, reciprocal global rescaling gives simultaneous relative inflation at most the square root of the bracket. Zero cases follow by deleting a zero term. This is stronger than strict nonattainment: the improvement is independent of the outer dimensions, rank, magnitudes, or choice of real row dependence. The proof only needs nonnegativity of Y, not of X.

### Reduction to a normalized signed scalar pivot

If some rank-one term x_i y_i vanishes, delete it (factor norms do not increase). Otherwise all column and row norms are positive. Positively rescale the pairs reciprocally so that each has common norm s_i>0. Set T=sum s_i, p_i=s_i/T; the product of the original budgets is >=T^2 by Cauchy. Since Y is real and rank deficient, there exists a nonzero **real** relation sum w_i y_i=0 among the rescaled rows. Put W=sum |w_i|>0, q_i=|w_i|/W, and sigma_i=sign(w_i), assigning either +1 or -1 at zeros. Entrywise nonnegativity of the rescaled Y implies, upon summing the column equations, sum w_i s_i=0. Thus

`sum p_i = sum q_i=1,   sum sigma_i p_i q_i=0,   sigma_i in {+1,-1}.`

For any j with q_j>0, eliminate its row using the relation. The product of compressed norms is at most T^2 B(p_j,q_j), with

`B(p,q)=(1-p)(1-2p+p/q)`.

Indeed the new columns are x_i-(w_i/w_j)x_j for i!=j and the rows are y_i. The triangle inequality gives column total <=T(1-p)+T p(1-q)/q and row total T(1-p). This derivation is valid with arbitrary complex X.

### Uniform strict pivot lemma

Let t=1/r (0<t<=1/5), C=2(1-t)^2, eps=t^3/64, L(p)=(1-4t)p+4t^2, D(p)=C-(1-p)(1-2p), and K(p)=(4t-1)p+4t^2-8t+2. The exact tangent identity is

`L(p)D(p)-p(1-p)=2(p-t)^2 K(p).`

On 0<=p<=1 one has D>=1/4, D<=17/8, and K>=(1-2t)^2>=9/25. In particular 6K>=D. For the D bounds, (1-p)(1-2p) lies between -1/8 and 1, and 32/25<=C<=2. For K, its slope 4t-1 is nonpositive, so evaluate at p=1.

Assume for contradiction every available pivot has B(p_i,q_i)>=C-eps. Clearing its positive denominator yields

`(D(p_i)-eps) q_i <= p_i(1-p_i).`

This inequality holds at q_i=0 as well. Write d=p-t. By the tangent identity, D>=1/4, D<=6K and eps*q>=0, we obtain the pointwise inequality

`3(q-L(p))+d^2 <= 12 eps q.`     (1)

For clarity, multiply the difference of the two sides by D. The hypothesis gives D(q-L)<=eps*q-2K*d^2, so the resulting difference is at most (D-6K)d^2+3eps*q(1-4D)<=0. D>0 permits cancellation.

Since sum L(p_i)=(1-4t)+4rt^2=1, summing (1) gives

`V := sum_i (p_i-t)^2 <= 12 eps.`     (2)

For either sign s=+1 or -1, (1) also implies q-L<=4eps*q. Because 0<=1+s*p<=2,

`s*p*(q-L) <= 8eps*q-(q-L).`     (3)

Next the exact expansion p L(p)-t^2=(2-4t)t*d+(1-4t)d^2, with a square, gives

`2t*s*(p L(p)-t^2) <= t^4+(4+2t)d^2.`     (4)

The difference RHS-LHS of (4) equals
`(2d-s(1-2t)t^2)^2 + [1-(1-2t)^2]t^4 + 2t[1-s(1-4t)]d^2`,
all terms nonnegative. Multiply (3) by 2t and add (4) to obtain

`2t*s*(pq-t^2) <= t^4+(4+2t)d^2+16t eps q-2t(q-L).`     (5)

As r is odd, the sum of the r signs is a nonzero odd integer. Globally negate all signs if necessary, preserving signed balance, so that sum sigma_i<=-1. Sum (5) with s=sigma_i and use (2), sum p=sum q=sum L=1 and signed balance. Its LHS is -2t^3 sum sigma_i>=2t^3, while its RHS is at most

`r t^4+(4+2t)*12eps+16t eps = t^3+(48+40t)eps <= t^3+56eps <2t^3.`

Here eps=t^3/64 and t>0. Contradiction. Therefore some positive q_j has B(p_j,q_j)<C-eps. The zero-term case is covered since C-eps>1 for r>=5. This proves the theorem; no limiting argument or sampling is used.

### Formal certificate and exact statement fidelity

[OddNonnegative110.lean.gz](../sims/OddNonnegative110.lean.gz), compressed Git blob `f07e4dd5568548615dee39a39bb2138b85f25cb9`, uncompressed Git blob `609e09103b7694a94c0fc5abeca400fce84ceaa3`. Reproduce with `gzip -dc OddNonnegative110.lean.gz > OddNonnegative110.lean; lean --trust=0 OddNonnegative110.lean`, Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Local exit 0. Seven named axiom reports, each standard `propext, Classical.choice, Quot.sound` only. Main theorem `OddNonnegative110.odd_improved_pivot` quantifies over arbitrary lists of normalized pairs p,q and Boolean signs, with actual list-length oddness, actual signed sum zero, t*length=1, 5t<=1, 64eps=t^3, and 0<=p<=1, q>=0. It proves existence of a member with q>0 and the strict denominator-cleared pivot inequality p(1-p)<(D-eps)q. This is the exact universal scalar lemma used above, including the arbitrary-length sums and parity, with no division, square roots, or unproved axioms. The reduction from concrete matrices to that lemma and reciprocal balancing are mathematical, not fully Lean formalized.

## Theorem 2 (exact weighted bipartite reduction of the remaining constant)

Define m_k(Z)=inf N(U)N(V) over unrestricted factors UV=Z of inner width k. For nonnegative real Y of rank<r, the worst ratio m_(r-1)(XY)/(N(X)N(Y)) (positive budgets; X arbitrary real/complex) equals the supremum of the following model ratios:

Choose a nonempty support S of a real dependence, partition it into positive and negative vertices, and choose a weighted bipartite multigraph on S. Let B have one column w(e_i-e_j), w>0, for every edge from positive i to negative j, and permit private singleton columns w e_i on vertices outside S. Require every row norm b_i=N(B_i)>0; choose a_i>0 and A=diag(a_i). Then the model ratio is

`m_(r-1)(AB) / (sum_i sqrt(a_i b_i))^2.`     (6)

It suffices to use a simple weighted bipartite graph (parallel edge weights can be added), one singleton column for each outside vertex, and zero padding to p,q>r. All model ratios are realized by **nonnegative original inputs** X,Y, although the compressed factors remain unrestricted. Widths with a zero rank-one term contribute ratio <=1; the model supremum is at least 1: take a two-vertex unit edge on S and unit singletons outside, so every b_i=1, and set a_1=1, a_i=eta>0 for all other i. Since N(AB)<=m_(r-1)(AB), its model ratio is at least [1+(r-1)eta]/[1+(r-1)sqrt(eta)]^2, which tends to 1 as eta tends to 0. Thus zero-term inputs do not increase the supremum.

### Proof of domination by graph models

Assume positive norm of every term; otherwise deleting a zero term gives ratio <=1. Take a nonzero real row relation w. On its support S, rescale y_i to z_i=w_i y_i and x_i to v_i=x_i/w_i. Outside S keep the original pair. Define a_i=N(v_i), b_i=N(z_i). Each column of Z=(z_i)_i has zero signed sum on S, with entries there positive on positive vertices and negative on negative vertices, because Y>=0. Decompose that column into a sum of vectors c(e_i-e_j) between opposite signs with c>=0 by successively matching remaining positive and negative mass. This terminates (at least one row mass exhausted at each positive match), and preserves every absolute row sum because signs never cancel within a row. Outside S split off the singleton vectors. Collect all the separate columns into B and let M be the column-grouping matrix whose row for a separate column has a single 1 at its original column index. Thus Z=B M, and b_i are exactly the row norms of B.

Let Vmat=(v_1,...,v_r), A=diag(a_i). The map Vmat A^{-1} is an entrywise-l1 contraction on coefficient vectors, since its columns each have norm one; grouping columns by M is also an entrywise-l1 contraction on matrices. For any width-(r-1) factorization A B=U_0 W_0,

`XY = Vmat B M = (Vmat A^{-1} U_0)(W_0 M)`

with compressed norm product no larger than N(U_0)N(W_0). Thus m_(r-1)(XY)<=m_(r-1)(AB). The original product N(X)N(Y)>= (sum sqrt(a_i b_i))^2 because reciprocal pair rescaling preserves each a_i b_i. This proves domination by (6).

### Realization and bounded outer dimensions

Let J be the diagonal sign matrix that is -1 on the negative part of S and +1 elsewhere, so JB is nonnegative. Put d_i=sqrt(b_i/a_i), D0=diag(d_i), and take X0=A D0, Y0=D0^{-1} J B. Both inputs are nonnegative, their product is J AB, their norms equal sum sqrt(a_i b_i), and Y0 has a row relation because B does. Multiplying the product by J preserves all factorization costs: send the first factor to J times it. Pad X0 by a zero row and Y0 by zero columns if necessary to meet the strict source dimensions. Adding/removing all-zero rows or columns cannot change m_k, since one can pad or restrict factors without increasing norm. Therefore (6) is the realized ratio, over real or complex unrestricted factors separately.

Parallel columns are positive multiples of the same oriented edge, or of the same singleton. Summing them into one column does not increase factorization costs, and splitting the merged column into its original positive weight proportions preserves the entrywise norm of the second factor exactly. Thus aggregation preserves m_k in both directions and also preserves b_i. The exact search can use at most |S_+||S_-|+(r-|S|) nonzero columns and p=r+1, q=max(r+1, that count). The remaining exact odd-width optimization over (6), especially K_{m,m+1}, is open in this note. No lower bound is inferred from a star-factor upper-bound experiment.

## Status

New author-level rigorous quantitative theorem plus exact model reduction. The original verified result count is unchanged. Independent mathematical reviews, broader novelty, and end-to-end concrete matrix formalization remain pending.
