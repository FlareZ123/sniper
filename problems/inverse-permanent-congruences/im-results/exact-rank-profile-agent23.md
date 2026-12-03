# Exact minimum p-adic permanent valuation at prescribed modular rank

Agent23, 2026-12-03. Strengthens the [sharp all-nullity theorem](rank-nullity-agent23.md): even in the low-rank regime the exact optimum is now known for symmetric even-diagonal integer matrices. The unrestricted theorem holds at every prime. No assertion of new original-problem count; independent review and external priority assessment remain pending.

## 1. Statements

Write v_p(0)=infinity. Let n>=0 and 0<=r<=n. Among all integral n-by-n matrices of rank r modulo a prime p, the exact minimum of v_p(per B) is n if r=0, and otherwise

    M_p(n,r)=min_{r<=N<=n} [n-N+G_p(N,r)],
    G_p(N,r)=sum_{j>=1} max(0,ceil((N+r)/p^j)-r).                  (1)

The sum is finite. The same minimum holds if B is required to be symmetric (without a diagonal restriction). The formula and an explicit extremizer require only integer arithmetic. The equivalent factorial optimization is

    G_p(N,r)=min_{h_1+...+h_r=N, h_i>=0} sum_i v_p(h_i!).         (2)

In particular for p=2 define H(n,r), r>0, by
    r(2^j-1)<=n<r(2^(j+1)-1), j>=0,
    H(n,r)=jr+floor((n-r(2^j-1))/2^j).
Set H(n,0)=0. Then

    M_2(n,r)=n-H(n,r).                                          (3)

If B is symmetric with even diagonal (so r is even), the exact minimum at prescribed n,r is instead

    E(n,r)=n-2 H(floor(n/2),r/2).                               (4)

Equivalently E=n-H(n,r)+(H(n,r) mod2). For r=0 this is n. The minimizing matrices in (4) are disjoint balanced complete bipartite adjacency blocks plus scalar [2] blocks, with an explicit size choice below. This solves the exact low-rank valuation question left by the nullity-only bound. It does NOT claim all extremizers can be chosen to be simple-graph adjacency matrices; the scalar blocks are essential for some parameters, e.g. n=5,r=2. The exact equality threshold for the earlier nullity-only bound on graphs remains as in the earlier manuscript.

## 2. Arbitrary prime: lower bound and exact construction

If b=B mod p has rank r, choose a rank factorization U V^T over F_p and lift U,V to integers. Then B=A+pC with A=U V^T. For any N-by-r integer matrices X,Y, define c_X(alpha)=[z^alpha] prod_i sum_j X_ij z_j. The permanent expansion grouped by label multiplicities gives

    per(XY^T)=sum_{|alpha|=N} (prod_j alpha_j!) c_X(alpha)c_Y(alpha).

For each label j, the assigned rows and columns are bijected in alpha_j! ways, proving the formula. Thus every N-by-N subpermanent of A has valuation at least G_p(N,r) as defined by (2). The usual permanent expansion of A+pC selects k=n-N rows I and columns J assigned to C:

    per(B)=sum_k p^k sum_{|I|=|J|=k} per(C[I,J]) per(A[I^c,J^c]).

Every term has valuation at least k+G_p(N,r). If N<r this is at least n-N>n-r; the choice N=r gives n-r, since G_p(r,r)=0. Therefore the minimum may be restricted to N>=r. For r=0, all entries of B are divisible by p and the result follows.

For N>=r, choose a minimizing h in (2). If some h_i=0, some other h_j>=2. Transfer one from h_j to h_i; the factorial valuation does not increase since v_p(h_j!)>=v_p((h_j-1)!). Repeat until every h_i>=1. Choose N attaining (1). Take B block diagonal with r all-ones square blocks of orders h_i, and n-N scalar [p] blocks. Each nonempty all-ones block has modular rank one and permanent h_i!; every scalar block has modular rank zero and valuation one. The construction has order n, rank r and valuation exactly (1). It is symmetric. When r=0 use pI. No determinant nonsingularity over Q is required.

## 3. Exact factorial optimization

Legendre's formula gives v_p(h!)=floor(h/p)+v_p(floor(h/p)!). Write h_i=pq_i+t_i, 0<=t_i<=p-1, and Q=sum q_i. Feasibility at fixed N requires exactly 0<=N-pQ<=r(p-1); every such Q is possible for any q-vector of total Q by assigning remainders t_i with the prescribed sum. Hence

    G_p(N,r)=min_Q [Q+G_p(Q,r)].

The function G_p(N,r) is nondecreasing in N: reduce a positive coordinate of a minimizing composition of N+1, and no factorial valuation increases. Thus the least feasible Q is optimal,

    Q=max(0,ceil((N-r(p-1))/p))=max(0,ceil((N+r)/p)-r).

Iterating yields Q_j=max(0,ceil((N+r)/p^j)-r), by the nested-ceiling identity and clipping at zero. Summing Q_j proves the explicit formula in (1). It also gives a constructive recursion: compute optimal counts for Q; multiply by p and distribute the remaining N-pQ units with at most p-1 per coordinate. Positive counts for N>=r follow by the transfer argument. The algorithm is exact and terminates.

For p=2, Legendre gives G_2(N,r)=N-max_{sum h=N} sum popcount(h_i). Optimizing N<=n in (1) therefore maximizes the total number of 1 bits in r integers whose sum is at most n. Each bit weight 2^i can occur at most r times; filling the smallest weights first is optimal because any collection of a given cardinality has weight at least that of the corresponding cheapest bits. These chosen bits can be allocated to r labels (independently at each weight). For n>=r the greedy selection fills all r weight-one bits, ensuring positive counts. It fills j complete layers and q=floor((n-r(2^j-1))/2^j) bits of the next layer. This proves (3). The attaining h's are q copies of 2^(j+1)-1 and r-q copies of 2^j-1; unused order is supplied by [2] blocks.

## 4. Symmetric even diagonal, exact binary profile

Use the symplectic parity factorization from [the earlier proof](rank-nullity-agent23.md): b=U J U^T over F2, where J exchanges the labels of each pair. Integral A=U J U^T, B=A+2C symmetric. For principal minors of A, the coefficient formula becomes

    per(X J X^T)=sum_alpha (prod alpha_j!) c_X(alpha)c_X(tau alpha),

where tau swaps each pair of labels. Terms at nonfixed alpha pair identically with tau alpha, gaining one factor of two. At fixed alpha the total popcount is even, because the two exponents in each pair are equal. For any A subminor of order N=n-k and any alpha of total N, the factorial valuation plus the k lift factors is n-sum popcount(alpha), at least n-H(n,r).

In the expansion of B, nonprincipal minors I!=J also pair identically by transpose, gaining one factor of two. Consequently every grouped term has valuation at least n-H(n,r), and if H(n,r) is odd, at least n-H(n,r)+1: nonfixed/nonprincipal pairs gain the extra factor, while fixed principal terms have even bit count, at most H-1. Thus the exact lower bound is n-2 floor(H(n,r)/2). Since r is even, write n=r(2^j-1)+q 2^j+t, 0<=q<r, 0<=t<2^j. The same j is valid for floor(n/2), r/2 because the layer endpoints for n are even. Then
    H(n,r)=jr+q,
    H(floor(n/2),r/2)=j(r/2)+floor(q/2).
This proves the equivalence of the two lower-bound forms in (4). The r=0 case is immediate.

For attainment, apply the greedy bit construction to m=r/2 labels with budget floor(n/2). Let h_i be the resulting positive integers; use one balanced complete bipartite adjacency block K_{h_i,h_i} per label (each has rank two over F2 and permanent (h_i!)^2). Supply the remaining k=n-2 sum h_i orders with scalar [2] blocks. Its valuation is k+2 sum_i(h_i-popcount(h_i))=n-2H(floor(n/2),r/2), exactly (4). This proves the claimed all-order all-rank optimum.

## 5. Relation to prior results and evidence

For r=1,p=2, (3) recovers n-floor(log2(n+1)), the known universal valuation divisor of sign matrices. Its attainment here is for unrestricted integer matrices, not the much harder Krauter sign-permanent magnitude conjecture. The two questions must not be conflated. The prime-characteristic rank threshold per(A)=0 when rank r<n/(p-1) is prior: see D. Glynn, [The factorization of the permanent of a matrix with minimal rank in prime characteristic](https://researchnow.flinders.edu.au/en/publications/the-factorization-of-the-permanent-of-a-matrix-with-minimal-rank-/), Designs Codes Cryptogr. 62 (2012); our formula is an integral prime-power refinement. The identity grouped by factorial multiplicities and Legendre's formula are standard; a scoped search 2026-12-03 did not identify this exact rank-profile formula, but that is not exhaustive novelty clearance.

For even-diagonal symmetric matrices (4) strictly improves the earlier rank-sensitive inequalities in some regimes and is exact everywhere. The earlier theorem's universal bound 2a+s for d=4a+s and precise graph equality threshold remain true, as do the leading-bit formulas. Exact simple-graph optimum below that threshold is not settled in general.

[Checker](../sims/exact_rank_profile_agent23.py) independently evaluates the factorial optimum by unrestricted composition DP (6375 cases, primes 2,3,5,7,11, orders <=50), constructs the optimizing positive counts in every case, verifies binary greedy closed form, and checks exact permanents and modular ranks on 1080 random/general matrix cases plus 145 symmetric alternating-parity cases (orders <=9). All PASS. The proofs are analytic and not restricted to these finite ranges.
