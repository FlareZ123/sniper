# Polynomial small-witness theorem, exact pumping criterion, and cyclic rigidity for local ratios

Agent 36, 2026-12-02. Companion to issue #1336 and [Agent12's exact inverse](exact-ratio-inverse-agent12.md). Independent review and priority pending. All statements apply to **every prime, including 2, and all largest-part gaps**. No original-problem count increment.

## 1. Statements

Let p be prime and a/b>1 a reduced positive rational. We ask for distinct partitions A,B of the same integer e with psi(A)/psi(B)=a/b, where psi is the sum of orders of elements of the abelian p-group specified by the partition. Necessarily p does not divide ab. Put

    H=max(a,b), K=v_p(a-b), J=ceil(log_p(2H)), G=K(K+J).

If a witness exists, K>=2. Then:

1. Both ranks (numbers of parts of A,B) are at most G-1.
2. If the ratio has any witness, it has one at e<=10 G^6. This is polynomial in the binary input length, without an unproved bound on e or on either rank.
3. Either every witness has e<=10 G^6, or there are infinitely many, and an explicit arithmetic progression of exponents with witnesses is obtainable by pumping at most two pairs of column-height plateaus. There is an exact finite schema criterion for infinitude. If there are at least two distinct ordered witnesses, there are two with e<=12 G^6.
4. Ratio realizability, nonuniqueness, and infinitude (with prime p given) all have polynomial-size, polynomial-time-checkable certificates, hence belong to NP. The inverse algorithm here is elementary finite enumeration; no polynomial runtime for finding witnesses is claimed.
5. For K=2 every realizable ratio has exactly one ordered witness, at any prime and across all exponents. Equivalently, all ratios having a cyclic numerator are universally rigid. This is an unbounded family extending the finite-source-exponent [rigidity frontier](uniform-prime-ratio-rigidity-agent20.md).

## 2. Elementary two-sided rank bound

Write the nonincreasing column heights of a partition as r_1,...,r_L, and its gaps g_i=r_i+1>=2. Then sum g_i=e+L and

    psi = T_{g_1} composed with ... composed with T_{g_L}(1),
    T_g(x)=p^g x-(p-1).

Indeed, summing over element order p^j gives psi=p^(e+L)-(p-1) sum_{j=0}^{L-1} p^(sum_{i<=j} g_i). Every psi is a p-adic unit. Comparing two distinct equal-order partitions from the start, let j be the first differing column, with previous cumulative gaps equal. The difference of their sums has valuation min(sum_{i<=j} g_{A,i},sum_{i<=j} g_{B,i}), by the displayed expansion (all later terms have strictly higher valuation on each side). A first difference exists before either column word ends: a proper column prefix of the other would have strictly smaller total partition size. Thus K>=2 and the smaller of the two first gaps is <=K. Call that side X. All gaps of X are in [2,K].

For the other side Y, write c psi(X)=d psi(Y), where {c,d}={a,b}. For its first gap g_Y, psi(Y)=-(p-1) mod p^g_Y, and hence g_Y<=N where

    N=v_p(c psi(X)+d(p-1)).

This valuation is finite since the integer is positive. We bound it without knowing the length of X.

Group X's gaps into maximal constant blocks. In a block with gap g repeated n times, the prefix before this block has total gap T and affine map x -> p^T x-C_P, with C_P>=0. Let c_g=(p-1)/(p^g-1)=1/D_g and theta=p^T c_g-C_P. All prefix maps have gap >=g and send every x>=c_g to a number >=c_g, so 0<theta<=p^T c_g. If V is the positive integer value of the remaining suffix, the identity for iteration of T_g gives

    psi(X)-theta=p^(T+gn)(V-c_g).

Here D_g is prime to p. Thus

    min(N,T+gn) <= v_p(c theta+d(p-1)) <= T+g+J.

For the upper bound, D_g(c theta+d(p-1)) is a positive integer at most H(p^T+p^g-1)<=2H p^(T+g). The p-adic valuation of a positive integer is bounded by its base-p logarithm.

If T<N, the portion of the interval [T,T+gn] below N has length <=g+J<=K+J. There are at most K-1 blocks. If N is at most the total gap T_end of X, this gives N<=(K-1)(K+J). If N>T_end, it gives T_end<=(K-1)(K+J); also psi(X)<=p^T_end and c psi(X)+d(p-1)<=2H p^(T_end+1), so N<=T_end+J+1<=G. In either case g_Y<=G. Both ranks are <=G-1.

## 3. Sparse positive expansion and zero-sum clusters

For a partition with distinct decreasing gaps g_1>...>g_t>=2 and positive plateau lengths ell_i, set T_0=0, T_i=sum_{j<=i} g_j ell_j. Iterating the affine maps and telescoping gives the positive expansion

    psi = c_{g_1}
        + sum_{i=1}^{t-1} (c_{g_{i+1}}-c_{g_i}) p^T_i
        + (1-c_{g_t}) p^T_t.

All coefficients belong to (0,1). Its largest part is L=sum ell_i and its size is e=T_t-L. By section 2, both sides have at most G terms and all gaps <=G. Define

    D=product_{g=2}^G (p^g-1),
    W=J+2G+G(G+1)/2, M=(2G-1)W.

Clear denominators in b psi(A)-a psi(B)=0; the resulting labeled terms C_i p^E_i have integer coefficients of absolute value <=HD, positive on side A and negative on side B. There are at most 2G terms, and p^W>2GHD (use D<p^(G(G+1)/2), p^J>=2H, p^(2G)>2G).

Sort exponents and split them into successive clusters at every adjacent gap greater than W. At each split, the upper sum is divisible by p^(first upper exponent), while the absolute value of the lower sum is less than that power: it is bounded by 2GHD p^(last lower exponent). Since the total is zero, both sums vanish. Iterating proves that **every cluster independently sums to zero**. Each contains at least one exponent from each side by positivity. Its span is <=M. The first cluster includes both exponent-zero terms, the last both final exponents.

## 4. Finite canonical schemas and one equation in boundary variables

A schema consists of the two decreasing distinct-gap lists, the ordered partition of labeled terms into clusters, and integer offsets delta in each cluster relative to its least exponent X_j. These are finite choices: all gaps <=G, offsets in [0,M], minimum offset 0. Require offsets to increase along each side, all successive distinct offsets in a cluster to differ by <=W, both initial offsets zero in the first cluster, and each cluster's scaled sum sum C_i p^delta_i=0. Thus the split is canonical.

Within one cluster, each difference of consecutive exponents on the same side must be a positive multiple of the corresponding gap g. This fixes that plateau length. At a boundary between clusters j and j+1, the differences on the two sides are

    Delta_j+eta_A, Delta_j+eta_B,
    Delta_j=X_{j+1}-X_j,

where each eta is the first offset on its side in cluster j+1 minus its last offset in cluster j. Both sides cross each boundary exactly once, since every cluster has terms of both signs. The two congruences for divisibility by their respective gaps g_A,g_B are independent for each boundary. Also require

    Delta_j >= max offset in cluster j + W+1.

This guarantees positivity and the canonical split. If the two congruences are incompatible, discard the schema. Otherwise their solutions are

    Delta_j = Delta_j^0 + l_j n_j, n_j>=0,
    l_j=lcm(g_A,g_B)<=G^2,

where Delta_j^0 is the least solution obeying the lower bound. In particular Delta_j^0<=M+W+G^2. The corresponding two plateau lengths increase by l_j/g_A and l_j/g_B per increment of n_j.

Take X_1=0. The final exponent difference d=T_A-T_B is fixed by the last offsets, so |d|<=M. The only remaining equal-order constraint is L_A-L_B=d, namely

    sum_j u_j n_j = C,
    u_j=l_j/g_A-l_j/g_B=(g_B-g_A)/gcd(g_A,g_B),
    C=d-(L_A^0-L_B^0).

There are at most G-1 boundaries and |u_j|<=G. Baseline plateau lengths are <=2M+W+G^2, so

    |C|<=C_*:=M+2G(2M+W+G^2).

Conversely, any nonnegative integral solution of this single equation reconstructs both positive plateau words, with equal size and the required ratio: the clusters sum to zero independently and the lengths are valid. No other constraints are omitted. This gives an elementary exact inverse using only finite enumeration and one-variable-lattice congruences followed by a single linear Diophantine equation.

## 5. Polynomial small witness and exact infinitude

If the linear equation is solvable, choose a solution minimizing sum n_j. Variables with u_j=0 are zero there. If there are a positive and a negative coefficient, a pair with both n_i,n_j>=G could be reduced by the nonnegative homogeneous vector with entries |u_j|/gcd(u_i,|u_j|) and u_i/gcd(u_i,|u_j|), contradicting minimality. Thus on at least one sign group every variable is <G. Its sum is <=G^2 and its total weighted contribution is <=G^3. The other sign group's sum is <=|C|+G^3. With only one sign, the sum is <=|C|. Hence always

    sum n_j <= C_*+2G^3.

Reconstruct the last anchor and final exponents; each plateau contributes to e no more than its total gap. Thus this witness has

    e <= E_* := M+G(M+W+G^2)+G^2(C_*+2G^3) <= 10G^6.

For the last inequality, K>=2,J>=1 imply G>=6 and J<=G/2; W<=G^2, M<=2G^3, C_*<=9G^4, and E_*<=9G^6+2G^5+2G^4+4G^3<10G^6. This bound is polynomial in bit length because K,J=O(log H).

A feasible schema has infinitely many solutions iff either some u_j=0 or there are coefficients of both signs. In those cases add repeatedly the corresponding unit vector or the two-entry homogeneous vector just described. This keeps both partition sizes equal and strictly increases their common size; their exponents form an arithmetic progression. Otherwise all variables have the same strict sign (or none), and each solution satisfies sum n_j<=|C|. The finite family of schemas therefore proves the global finite/infinite dichotomy and the bound on **every** witness in a finite fiber. In the infinite case, one pump changes e by at most 2G^3, so there are two witnesses below 12G^6. In the finite case all witnesses are already below 10G^6. These conclusions do not assert that any nontrivial infinite fiber actually exists.

For complexity, a partition of size <=12G^6 can be encoded as its column heights, using polynomially many bits. The affine recurrence evaluates each psi and checks the ratio with integers of polynomial bit length in (log p, log H). For infinitude, a small witness determines its clusters uniquely, and the zero-coefficient or mixed-sign condition is directly checkable. Thus realizability, nonuniqueness and infinitude have NP certificates; the theorem is not a polynomial-time search algorithm.

## 6. Universal cyclic ratio rigidity

By section 2's first-differing-column valuation, K=2 iff one side has rank 1 (the distinct equal-size other has rank >=2), so the cyclic group is the numerator. The latter is also seen directly: at each order cutoff p^j, the cyclic group has no more elements of order <=p^j than any equal-size group, and strictly fewer at some cutoff, hence strictly greater order sum.

Write the noncyclic partition as (L,nu), with d=|nu|=e-L>=1 and max(nu)<=L. Let g_j=2+nu'_j for 1<=j<=t=max(nu), T_j=sum_{i<=j}g_i. After this prefix, all remaining gaps are 2. The fixed point c_2=1/(p+1) gives

    (p+1)psi(cyclic e)=p^(2e+1)+1,
    (p+1)psi(L,nu)=p^(2e-d+1)+B_nu,
    B_nu=p^T_t-(p^2-1)sum_{j=0}^{t-1}p^T_j
         =1+sum_{j=0}^{t-1}(p^T_{j+1}-p^(T_j+2)).

The last expression has base-p digits: a 1 at position zero, then disjoint blocks of digit p-1 of lengths nu'_j, starting at T_j+2 and ending at T_{j+1}-1, separated by exactly two zeros. These recover nu uniquely, including p=2, and the digit sum is 1+(p-1)d. Also 0<B_nu<p^T_t<=p^(2e-d).

The ratio R lies strictly between p^d p/(p+1) and p^d: the upper follows from p^d B_nu>1, the lower by the preceding bound. These intervals are disjoint for all p>=2, so d is determined by R. If two witnesses have e_1<=e_2 and respective B_1,B_2, cross multiplication gives, with X_i=p^(2e_i-d+1),

    (p^d B_2-1)X_1-(p^d B_1-1)X_2=B_1-B_2.

Thus B_2=B_1 mod X_1. Since 0<B_1<X_1, the low base-p digits of B_2 are exactly those of B_1; since their digit sums are equal, there can be no additional nonzero high digit. Hence B_1=B_2, and the displayed equation forces X_1=X_2, so e_1=e_2 and nu_1=nu_2. This proves rigidity at every prime and every exponent. A ratio with a cyclic witness cannot acquire a noncyclic-on-both-sides witness since K=2 rules it out.

## 7. Scope

This replaces an unbounded rank/length search for fixed rational ratios by explicit small-witness and finite-fiber bounds. The schema theorem gives a finite exact test for infinite fibers and isolates a concrete pumping obstruction to universal rigidity. It does not show all fibers are finite or unique outside the cyclic class, does not exclude arbitrary two-prime or larger-support collisions, and does not settle global primitive uniqueness. No numerical experiment is used as a proof. Review and priority are open.
