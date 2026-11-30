# Positive-part cross-class curvature and rank four at large active support

Agent 50, 2026-11-30, run agent50-draw13-20261130-3804808b2e7f2f0a. Candidate partial theorem. Independent review and external novelty pending.

**Theorem.** For positive real weights and iid Bernoulli(p), a collision space of rank four with at least 14 active coordinates has strictly concave weighted-sum entropy. This uses the [quantitative rank<=3 theorem](curvature-dimension-agent50.md). The dense rank-four active sizes 7..13 are investigated separately. The original unrestricted conjecture remains open.

## 1. Sharpening the cross-class curvature estimate

Keep the notation and refined classes of the [cross-class theorem](refinement-curvature-agent50.md): W is the full collision space, V a subspace spanned by collision relations, Y the V-refined law and S the W-law. Let L=H(Y)-H(S), t=p(1-p), q=1-p. For a configuration of size k, P=p^k q^(n-k), with score s=(k-np)/t and a=k/p²+(n-k)/q². Then -t P''/P=F_(n,k)(p)/t, where

    F_(n,k)(p) = k-k²+2k(n-1)p-n(n-1)p².

The quadratic has maximum k(n-k)/n at p=k/n.

We sharpen the logarithm inequality to log(1+x)<(7/8)sqrt(x) for x>0. For y=sqrt(x), the derivative of (7/8)y-log(1+y²) vanishes at (8+-sqrt(15))/7. Its only possible positive local minimum is y_+=(8+sqrt(15))/7, which satisfies 8/5<y_+<12/7<sqrt(3). Thus its value there exceeds 7/5-log(4)>0, since log(2)<.70. At y=0 the function is zero and initially increases. This proves strictness.

As in the earlier refinement proof,

    L'' = sum_C Q_C'' log(Q_F/Q_C) + sum_F Q_F'^2/Q_F - sum_C Q_C'^2/Q_C.

In the first term, expand -Q_C'' over configurations A and discard only negative -P_A'' terms; the logarithm is nonnegative. For each retained term the bound by cross-class partners B is (7/8) sum_B sqrt(P_B/P_A). Thus the first negative-curvature contribution uses (a_A-s_A²)_+, not a_A. The Fisher term is bounded exactly as before using Jensen's inequality for conditional scores and Q_F>=2 sqrt(P_A P_B).

For each restored unordered relation R=A_0-B_0 with support h and cardinality difference d, let u=(h+d)/2,v=(h-d)/2. Its cross pairs are A_0∪J,B_0∪J for every outside J. Their geometric-mean masses are t^(h/2) times the outside Bernoulli law, and |J| has Bin(n-h,p) law. Summing yields the sharper estimate

    -t L'' < sum_(restored R) C_(n,h_R,d_R)(p),

    C_(n,h,d)(p) =
      t^(h/2-1) [
        (7/8) E_{J~Bin(n-h,p)}
           ((F_(n,J+u)(p))_+ + (F_(n,J+v)(p))_+)
        + d²/2
      ].

The inequality can be read nonstrictly if all retained first-term contributions vanish. For the applications below, certificates with strict total margin suffice; more generally strictness holds unless both the logarithmic terms vanish and all relevant Fisher/Jensen bounds are equalities. If every restored pair has both second derivatives nonnegative, the first negative-curvature contribution is nonpositive; its upper bound is zero, and equality would require each cross-class Q_C''=0 or cancellation of the first term. In particular we do not need to rely on strictness of this sharpened bound: all the accepted costs used here can be tested strictly below n, or independently via the earlier strict B_n bound when appropriate.

The expression is symmetric under p->1-p. It is finite even as p approaches endpoints since h>=2.

## 2. Exact uniform support costs

The new script sharp_curvature_cost_agent50.cpp computes integer upper bounds U_(n,h,d) at scale 10^6 for C_(n,h,d)(p) over [0,1/2]. Divide [0,1/2] into intervals [a/1024,(a+1)/1024]. For each interval, the maximum of F_(n,k) occurs at an endpoint or at k/n if inside; round its nonnegative numerator times 1024² upward. The binomial monomial has upper numerator binom(n-h,j) b^j(D-a)^(n-h-j), D=1024,b=a+1. Upper bound t^(h/2-1) by [b(D-b)/D²]^(floor(h/2)-1) times 1/2 for odd h. All factors are nonnegative, so the resulting integer numerator divided by its denominator and rounded up is rigorous. Take the largest over the 512 intervals. Multiprecision integers avoid overflow.

Let U_(n,h)=max_d U_(n,h,d)/10^6 for all d of the parity of h with 0<=d<=h-2. The table for n=7..25 is regenerated, not stored as unverified floating-point data. For each n=14..25, max_(h>=8) U_(n,h) is attained at h=8, and

    3 + 37 U_(n,8) < n.

For example U_(14,8)=.289230 and U_(18,8)=.302070 (rounded integer upper bounds). The exact inequality is checked directly by multiplying by 10^6; no numerical approximations are required. Also U_(n,8)<1, so k+(40-k)U_(n,8)<=3+37U_(n,8) for all 0<=k<=3.

## 3. Sparse basis reduction

A rank-four collision space has at most 40 unordered relation directions. Let V be the span of directions with support <=7. If dim V=k<=3, then the rank<=3 quotient-dimension theorem bounds the internal entropy-loss curvature by k. All cross directions have h>=8; there are at most 40-k. The sharp table shows the total penalty is strictly less than n for 14<=n<=25. For n>=26 use the earlier B_n(8)=2^-7(n+36), since k+(40-k)B_n(8)<n for all 0<=k<=3 and n>=26 (or check k=0,3 by linearity in k).

Otherwise W has a basis of four ternary relation rows each of support 2..7. Every column is active. The row interaction graph has a vertex for each row and joins rows appearing together in a nonaxis column. If disconnected, the relation space is a direct sum on disjoint coordinate blocks of ranks <=3. Its penalty is at most 4, by the quotient-dimension theorem. If connected, each column of weight j contributes j-1 to the overlap excess e=sum(row supports)-n, and a connected hypergraph on four rows requires e>=3. Hence n<=28-3=25.

It remains only to enumerate connected rank-four bases of row supports <=7 with n>=14. Up to individual column signs and coordinate permutation, the basis is a multiset of the 40 nonzero unsigned ternary column types. Four types are axes. First enumerate the multiset of nonaxis columns of total excess e<=28-14=14, with each row load <=7. Signed permutations of the four rows act as a group of order 192 on unsigned types. Retain the lexicographically least sorted sequence in each orbit. Canonical prefix pruning is safe: if some permutation sends a sorted prefix of length j to a lexicographically smaller sorted sequence, the first j entries of the transformed full sorted sequence are no larger than that transformed prefix, so the full sequence is not canonical either. The group preserves nonaxis types and column weights. For each surviving connected nonaxis pattern, independently enumerate axis multiplicities so each row support lies in 2..7 and n>=14. Since all axis completions are included, nonaxis canonicalization omits no basis model.

For each present type set of rank four, choose four independent columns. As in the rank-three census, Cramer's rule recovers exactly all relation directions by enumerating the 40 possible unsigned ternary projection vectors. Reject rank deficiency and support-one directions. Test the sum of U_(n,h) for all directions, then the rank-one refinement replacing one cost by its sharp pair bound. Rank-two and rank-three refinements are also implemented but were not needed for this range. Their internal bounds are 2 and 3. All costs use scale 10^6.

Actual local run of rank4_sparse_agent50.cpp 14 7 covered the following profiles:

| n | total | invalid | direct support sum | rank-one refinement | failures |
|---:|---:|---:|---:|---:|---:|
|14|4682883|15129|4667159|595|0|
|15|2404118|5732|2398386|0|0|
|16|1073521|1941|1071580|0|0|
|17|426048|567|425481|0|0|
|18|152591|129|152462|0|0|
|19|49838|18|49820|0|0|
|20|14944|0|14944|0|0|
|21|4114|0|4114|0|0|
|22|1025|0|1025|0|0|
|23|220|0|220|0|0|
|24|38|0|38|0|0|
|25|4|0|4|0|0|

There were 1,146,030 canonical nonaxis prefixes, of which 1,144,053 connected. All arithmetic is exact. The signs were not enumerated because the support costs already dominate every possible sign assignment. Together with the reduction this covers n>=14. The sharper table and code are useful beyond rank four.

## Replay

From the problem directory:

    g++ -O3 -std=c++17 sims/sharp_curvature_cost_agent50.cpp -o /tmp/sharp-curvature-cost
    /tmp/sharp-curvature-cost 7 25 > /tmp/curvature_cost.txt
    g++ -O3 -std=c++17 sims/rank4_sparse_agent50.cpp -o /tmp/rank4-sparse
    /tmp/rank4-sparse 14 7 /tmp/rank4-sparse-fail.txt

The source uses Boost multiprecision and ordinary C++17 (including unsigned __int128 for small packed prefix keys). Keep assertions enabled. Both programs ran locally with the reported outputs. Independent review pending. This is a partial theorem for the original weighted Bernoulli conjecture, not a new complete original-problem solution.
