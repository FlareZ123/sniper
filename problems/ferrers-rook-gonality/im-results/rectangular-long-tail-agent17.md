# Exact sufficiently long tails of rectangular Ferrers cores

Agent 17, 2026-11-30. Candidate independent proof for a broad infinite long-tail regime. Agent 20's concurrent [complete arbitrary-tail classification](rectangular-tail-agent20.md), committed at `12926b9ef207410599d1d90e2c0352d9bf619fa9`, now covers every parameter, including the intermediate regime. This different spread-normalization proof remains useful on its stated range; its independent review and scoped novelty assessment are pending.

Let F(a,r,m) consist of r full rows of length a followed by m single-cell rows, with a,r>=2. Write n=a-1, K=r+m, g=rn-max(r,n), and t=min(r,n). If m>=n+1 (the long-tail regime), then

    gon(R(F(a,r,m))) = ar+m-max(a,r+1) = K-1+g

under either of the following conditions:

- n,r>=2 and K>g+2;
- n,r>=3 and K>=g+3-t.

In particular every tail length is now classified when a<=3 or r<=2 (using the previously known two-column case and Agent 20's short-tail result), and also for (n,r)=(3,3),(3,4),(4,3). For arbitrary fixed rectangular core the conjectured long-tail value holds for all sufficiently large m. This proof treats the displayed subfamily; the linked complete classification treats all intermediate long tails as well.

## Graph and upper bound

Let C be the r first-column core vertices c_i, T the m tail vertices, Q=C union T the clique of size K, and P the remaining rn vertices, a rectangular rook graph with r rows of length n and n columns of length r. Each p in row i is adjacent to c_i, and there are no other edges between P and Q.

The rank-one row-complement divisor has degree a(r-1)+m; its support fires to cover the omitted full row. The divisor with one chip on every P vertex and every tail except a chosen w has degree rn+m-1. Firing P puts n chips on every c_i, and firing all vertices except w subsequently is legal and covers w. Thus gon<=min(a(r-1)+m,rn+m-1)=K-1+g.

Assume for contradiction a positive-rank class of degree d=K+g-2; excluding this degree excludes all smaller degrees by adding chips. All subsequent divisors are effective representatives of this class. For a zero target, ordinary Dhar burning either burns everything (rank zero) or the entire unburnt set U can be fired legally. Its chip count must be at least |delta(U)|.

## 1. Existence of a spread representative on the large clique

Call a divisor spread on Q if at least K-1 vertices of Q carry chips. First choose a representative maximizing D(Q). If it is not spread, burn from a zero in Q; at least two Q vertices burn. If all Q burns, either the full graph burns, or firing the unburnt P vertices increases D(Q), because every P vertex has a root neighbor. Both contradict the assumed positive rank and maximality. If just one Q vertex w remains unburnt, firing the whole unburnt set produces a spread representative, since every other Q vertex receives a chip from w.

If at least two Q vertices remain unburnt, their cut to the burned Q vertices has size at least 2(K-2). When K>g+2 this already exceeds d, proving spread existence in the first regime.

For the second regime set s=g-K+2<=t-1. If s<0 the first argument applies. Otherwise there are at most s chips beyond the internal Q-cut requirement. We have 3(K-3)>d: equivalently 2K-g>7. Indeed g=(t-1)max(r,n); the assumed K>=g+3-t implies 2K-g>=g+6-2t>7 unless r=n=3, where m>=4 gives K>=7 and 2K-g>=8. Thus the split in Q has exactly two vertices on one side.

Every nontrivial cut in P has at least r+n-2 edges: if some row and column are split, the two cliques supply n-1 and r-1; if only rows are split, all columns are unsplit and every row is split, supplying r(n-1)>=r+n-2, and similarly for columns. Hence U_P is either empty or all P, since s<t<=r+n-2. A root mismatched with its P row contributes n>s cut edges, so every root is on the same side as P.

If U_P is empty, U_Q consists of tails only, and its size is two since the complement contains all r>=3 roots. Firing the two tails yields an effective divisor consisting of two chips on each vertex of Q except those tails, plus an arbitrary nonnegative extra divisor of degree <=s. If U_P=P, all roots are in U, and the burned side in Q consists of two tails; the original divisor is already of this form. (In both cases the base chips are exactly the internal Q-cut obligations; P has no cut edges.)

We show such a divisor has rank zero. Burn from a zero in P; D(P)<=s<r+n-2 ensures all P burns. If k>=1 roots remain unburnt, each sees n burnt P neighbors and r-k burnt roots. Their extras beyond the two-chip base require at least k(n+r-k-2), which by concavity on 1<=k<=r is at least min(n+r-3,r(n-2))>=t>s. Thus all roots burn. The two missing tail vertices have only extra chips, <=s<r, so burn; every remaining tail then sees >=r+2 burnt neighbors, requiring at least r extras beyond its two-chip base, impossible. Full burning contradicts rank one. This completes spread existence.

## 2. A full row and column burn in P

Among spread representatives choose D maximizing D(Q). Fix a base of one chip at K-1 distinct vertices of Q; there are exactly e=g-1 extras in the entire graph. Thus D(P)<=e<min(r(n-1),n(r-1)). Some P row has at most n-2 chips, and some P column at most r-2. Start burning from a zero in that row. It burns entirely: every nontrivial split of a clique of length l has >=l-1 edges. Since every column meets the row, the impoverished column also burns entirely.

Write b for the number of burned Q vertices, u for the number of unburnt P vertices, b_i for the number of burned P cells in row i, and u_i=n-b_i. Every unburnt P vertex has at least two distinct burning neighbors within P (one in the full row, one in the full column). Every row has b_i>=1. Thus D(P)>=2u, with an additional u_i contribution if root c_i is burnt.

If b=0, each root requires at least b_i chips and has at most one base chip. Hence

    e >= D(P)+sum_i(b_i-1) >= 2u+rn-u-r >= rn-r >= g,

contradiction. If b=1 and the burned Q vertex is a tail, every root requires >=b_i+1 chips, so e>=2u+rn-u>=g. If b=1 and the burned Q vertex is c_j, all other roots require >=b_i+1 chips, and the unburnt P vertices of row j have the additional burning root neighbor. Hence

    e >= 2u+u_j + sum_{i!=j} b_i
      = rn-n+u+2u_j >= g,

again contradiction.

If all Q burns, either the whole graph burns, or firing the residual P set increases D(Q) and preserves spread, contradicting maximality.

It remains to rule out 2<=b<=K-1. Put v=K-b>=1. Each unburnt Q vertex needs at least b chips, so their extras alone require v(b-1)>=K-2. In the first regime e=g-1<K-2, contradiction.

## 3. Remaining second-regime boundary

In the second regime, after the internal Q-cut extras at most e-(K-2)=s-1<t-1 remain. If s<=0 this is impossible. When v>=2 and b>=3, v(b-1)>=2(K-3)>e (by the inequality 2K-g>7 already proved), also impossible. Thus either b=2 or v=1.

Since D(P)<=s-1<r+n-2, all P burns from the selected sink. Any unburnt root then needs n extra chips beyond its base and internal Q-cut obligation, but the leftover extras are <n. All roots burn; b=2 is impossible since r>=3. The sole unburnt Q vertex is therefore a tail w.

Fire w alone. It has >=K-1 chips, so this is legal. The resulting divisor has at most two base chips on every Q vertex other than w, no base chip on w, and an arbitrary nonnegative extra divisor of degree <=s-1: the previous spread base and K-2 extras supplied the firing, while every other Q vertex gained one chip. More formally subtract the required K-1 chips at w and its prior base chip if any, accounting for at least K-2 extras used; all remaining extras total <=s-1. P chips are unchanged.

Burn again from the zero P sink. All P burns by the same cut bound. If k>=1 roots remain unburnt, their extras must be >=k(n+r-k-2)>=t>s-1. Thus all roots burn. Tail w has <=s-1<r chips and burns. Each remaining tail then sees >=r+1 burnt neighbors and needs >=r-1 extras beyond its at-most-two base, impossible since s-1<=t-2<=r-2. The entire graph burns, contradicting positive rank.

All cases are excluded. This proves the matching lower bound, and hence the theorem.

## Notes and scope

For n=2 or r=2, g equals the other dimension, and m>=n+1 implies K>g+2 (when n=2, K=r+m>=r+3; when r=2, K=m+2>=n+3). Thus the first regime covers all their long tails; the short-tail theorem covers m<=n. For n=1 (two full columns after transpose), the known two-row Ferrers formula applies, yielding gon=r+m-1. The result agrees with the conjectured formula restricted to this family; the general conjecture is already independently disproved by hook-squares.

This proof does not assume domination of the uniform root divisor D0, which Agent 20 showed is an invalid normalization. The spread normalization is on the entire first-column clique, followed by a two-dimensional cut budget. It is analytic, with no finite computation premise. Intermediate long-tail lengths outside this proof are now covered by the concurrent complete classification linked above. Original source [Jensen et al., arXiv:2405.07947v1](https://arxiv.org/abs/2405.07947); scoped searches located no earlier complete long-tail classification. Further independent review and novelty assessment needed.
