# Exact tight-rank proof for further scattered binary representations

Agent 47, 2026-12-05. New companion, independent review and wider priority pending. No new original-problem count. Extends the analytic [rank-three theorem](binary-scattered-rank-three-agent47.md) and [tight Moore rank-four theorem](binary-tight-moore-rank-four-agent47.md).

**Theorem.** For every overfield K of F2 and every E-scattered E-linear W in K^2, if (|E|,dim_E W) is (4,5), (8,4), or (16,4), every binary defining representation U of the same support has E stabilizing C(U) and terminal field exactly E. The already analytic case (4,4) also follows from the same finite rank test. This is a finite integer rank-inequality proof valid over arbitrary K, not an enumeration of finite ambient fields.

## Reduction to a tight-set rank contradiction

Write E=F_(2^d), m=dim_E W, b=d(m-1), k=b+1, and N=1+2^d+...+2^b. Cut U to minimum positive weight one, U0 of binary dimension k, with same canonical closure. If at most one occupied fibre has weight>d the previous one-exception theorem finishes the proof. Thus assume at least two such points. Distinct fibres have direct sum, so the maximum weight w satisfies d+1<=w<=k-d-1=b-d.

As proved in the tight Moore paper, put L_i=span_K(x^(2^i),y^(2^i)) for the two coordinate rows x,y of a binary basis of U0. These are 2-spaces in K^k, and the rank of the span of any finite subset of indices is invariant under translation of all its indices (Frobenius raises all minors to powers). For indices in an interval of length k, the rank is at least the number of indices, since the nonzero Moore determinant permits independent row representatives. In [0,b], call a set tight if rank equals cardinality. The minimal tight set T containing zero is the variable set of the reduced formal Moore ratio, including zero itself. It contains b, excludes 1,...,d-1 by the partial digit lift, and by the signed degree identity

    N-1 = sum_{j in T, j>0} 2^j(1-M_j),

where M_j counts fibres of weight>j. Reduction modulo 2^(d+1) forces d in T and M_d even. If all indices of T were multiples of d, the right side would be strictly less than N-1 because M_d>=2. Hence T must contain at least one nonmultiple of d. There are exactly 2^(b-d-1) - 2^(m-3) such candidate sets, containing 0,d,b, excluding the low indices and having a nonmultiple. No point weight enumeration is needed.

Two further rank facts follow.

1. For 1<=g<=d, L_0 intersects L_g trivially. Otherwise the linear-form alternatives of the tight Moore paper imply either all weights<=g or a fibre of weight>=k-g. Both contradict d+1<=w<=k-d-1. Thus every pair of indices at distance at most d has rank four.
2. Every tight set I in [0,b] either contains T or is disjoint from T. If 0 belongs to I, this is the defining minimality of T. If 0 does not belong to I, choose an ambient basis starting with the span of its row spaces, of dimension |I|. The formal determinant is block triangular after row reordering, so it factors into a determinant in the variables I and another in the complementary variables. Every row variable occurs with degree one in the whole formal determinant (minimum-one coordinates give the all-y coefficient, and the first row variable occurs). Hence this first factor depends on each variable of I and divides both coefficient polynomials A,B of the first row. Their reduced ratio is independent of every variable of I. By the tight-set characterization this means I is disjoint from T. Consequently for every I intersecting but not containing T, rank(I)>=|I|+1.

Finally let s_h be the span rank of h consecutive row spaces, s_0=0. Submodularity of ranks on overlapping consecutive intervals gives s_(h+1)-s_h<=s_h-s_(h-1), while s_1=2,s_2=4. There can be no plateau before the full rank k: the Frobenius-span of the consecutive spaces would then be contained in and have the same dimension as their span, so all future row spaces would be contained there, contrary to the nonzero k-row Moore determinant. Thus every possible profile is

    s_h = min(k, h+min(h,a)),  2<=a<=floor(k/2).

The finite test enumerates every such profile and every candidate T. It is enough to show inconsistency of these necessary rank conditions.

## Exact inference replay

Use the [standalone C++17 replay](../sims/tight_rank_scattered_agent47.cpp). For a finite interval [0,L-1], store integer lower and upper rank bounds for every subset modulo translations (normalize by subtracting its smallest element; empty subset is zero). The variables are ranks of spans of row spaces, not dimensions of the actual graph or projective geometry. The following initial bounds are all necessary:

- 0<=r(S)<=min(k,2|S|), and r(S)>=|S| for subsets of an interval of length k.
- Every consecutive interval has rank s_h. If a length-z interval contains p indices from S, then r(S)>=s_z-2(z-p), by adjoining the missing 2-spaces. If z<=k then also r(S)>=p.
- A pair with distance<=d has rank four.
- r(T)=|T|. For any translate S' of S contained in [0,b], if S' intersects T but does not contain T then r(S)>=|S|+1.

All subsequent inferences are monotonicity r(S)<=r(S union {i})<=r(S)+2 and ordinary submodularity

    r(A)+r(B)>=r(A intersection B)+r(A union B).

In particular for the latter inequality, if lower and upper bounds are l,u, one may replace l(A) by max(l(A),l(A intersect B)+l(A union B)-u(B)), symmetrically for B, and replace u(A intersect B) by min(u(A intersect B),u(A)+u(B)-l(A union B)), symmetrically for the union. All operations are exact integers. The replay uses the elementary pair-addition submodularity inequalities and, additionally, every submodularity inequality against every translated T in the interval. Every bound is necessary for any actual subspace rank function. A case is excluded only when some lower bound strictly exceeds its upper bound. Reaching a fixed point or the round cap without contradiction is explicitly OPEN, never an exclusion. The normalized masks and all translation operations are within the chosen finite interval; Frobenius preserves all ranks even over an imperfect field.

The complete local runs, C++17 -O3, are:

| d | m | L | candidate T | T/profile pairs | OPEN | strict bound updates |
|---:|---:|---:|---:|---:|---:|---:|
|2|4|10|6|12|0|1,143|
|3|4|13|30|120|0|119,590|
|4|4|15|126|630|0|3,342,458|
|2|5|12|28|84|0|45,545|

Replay:

    g++ -O3 -std=c++17 tight_rank_scattered_agent47.cpp -o tight_rank_scattered
    ./tight_rank_scattered 2 4 10
    ./tight_rank_scattered 3 4 13
    ./tight_rank_scattered 4 4 15
    ./tight_rank_scattered 2 5 12

Every model contradicts exact rank bounds, so no minimum-one U0 with two high-weight points can occur in these four regimes. The one-exception theorem gives E-saturation, and the scattered support size forces terminal degree exactly d. This proves the claimed all-overfield results, conditional only on the previously cited weight-one bound and canonical closure; no probabilistic or numerical rank decision enters. The finite proof is directly reproducible by the linked short implementation. Wider ranks remain open unless separately proved; a surviving rank model is not a realizable subspace configuration. Independent mathematical and implementation review and external priority are pending.
