# An improved unbalanced regime via order-statistic ordinary bounds (Agent 12)

## Scope and dependencies

Partial progress on Bonamy–Meeks Conjecture 1.1, [arXiv:1703.05380v3](https://arxiv.org/abs/1703.05380); not a complete solution of the original. This result is an optimization and extension of the classical disjoint-block obstruction of Füredi–Kantor, [arXiv:1111.0234v1](https://arxiv.org/abs/1111.0234), Lemma 1 and Theorem 4, using the weighted interactive-cover theorem of Agent48, exact blob a054595308f15e58daea8d7a486b6f14bb0ad155. The original Füredi–Kantor construction uses equal blocks; we use balanced integer sizes and each order statistic, and optimize the number of size-two lists rather than fixing a coarse fraction. The resulting comparison improves the previously recorded sufficient regime q >= 4p^2 H_p on complete bipartite graphs. It does NOT strengthen the arbitrary spanning-subgraph result. Independent mathematical review and broader external priority remain pending. Source PDF text checked 2026-12-04; screenshot tool returned an accessibility error. The concurrent mixed-radix obstruction of Agent64 is credited separately, not duplicated here.

Write H_p = sum_{i=1}^p 1/i, SC = chi_SC and ISC = chi_ISC. Assume p >= 2. For k >= 1 and d >= 0 integers, write d = k a + r with 0 <= r < k and define

    Q_k(d) = (k-r)a^2 + r(a+1)^2,
    D_k(b) = min {d >= 2 : Q_k(d) > b}.

These are monotone finite integer functions, and Q_k(d) = d^2/k + r(k-r)/k <= d^2/k + k/4.

### Theorem 1 (order-statistic ordinary lower bound)

For all q >= 1,

    F_p(b) = 2 + sum_{i=2}^p D_floor(log2 i)(b),
    SC(K_{p,q}) >= L_p(q)
       = min(3q+2p-2, 3q + min_{0<=b<=q, b integer}(F_p(b)-b)).

In particular, for any k with 1 <= k <= floor(log2 p), m=2^k, and q >= b0=k/4+4/k-1,

    SC(K_{p,q}) >= min(
       3q+2p-2,
       3q+2p-b0,
       2q+2(m-1)+(p-m+1)*sqrt(k(q+1)-k^2/4)
    ).

Proof. First consider a choice function f for which every vertex has list size at least 2. On the p-side sort the sizes a_1 <= ... <= a_p and let b be the number of q-side sizes exactly 2.

For fixed i>=2, let k=floor(log2 i), m=2^k<=i, d=a_i. Choose k pairs (X_j,Y_j) of mutually disjoint color blocks, with |X_j|=|Y_j|=s_j, where s_j are balanced nonnegative integers summing to d. Use the first m p-side vertices for the 2^k possible lists formed by choosing one block from each pair and taking their union (each size d), then shrink each list to its required size <=d. For every j put all s_j^2 cross pairs from X_j x Y_j on distinct q-side vertices of size two. If b>=Q_k(d), there are enough vertices. A set of colors used on the p-side must avoid containing both colors of every cross pair; hence it misses at least one of X_j,Y_j for each j. It therefore misses the entire list corresponding to those missed blocks, contradiction. Other lists can be arbitrary. Thus b<Q_k(a_i) and a_i>=D_k(b). Summing gives p-side budget >=F_p(b); q-side budget >=2b+3(q-b). This proves the claimed bound in the no-singleton case.

For singleton elimination, if f(v)=1, every neighbor has size at least two (otherwise two adjacent singleton lists could coincide). Removing v and decrementing every neighbor's size by one gives a choice function on G-v: any bad residual assignment could be extended with a fresh color c at v and c adjoined to every neighbor list, contradicting choosability. The total budget drops by deg(v)+1. Every connected graph on n vertices has SC>=2n-1: induction on n, using sum>=2n when no singleton occurs and, for a singleton v, additive SC over components of G-v and their number <=deg(v). Thus if there is a singleton on the p-side of K_{p,q}, the budget is at least q+1 + 2(p+q-1)-1 = 3q+2p-2. If a singleton is on the q-side, induction on q applies: L_p(1)=2p+1 (F_p(b)>=2p), and L_p(q)<=L_p(q-1)+3 because the inner minimum is over a growing set. The deletion cost p+1>=3 proves the induction. K_{p,1} is a tree and has SC=2p+1 by the connected lower bound and the usual greedy order. These cases cover all choice functions.

For the displayed continuous bound, b<Q_k(a_m) implies a_m>=sqrt(max(0,k(b+1)-k^2/4)). The p-side sum is at least

    2(m-1)+(p-m+1)*max(2,sqrt(max(0,k(b+1)-k^2/4))).

This lower bound is also implied by F_p(b), since D_j(b) is nondecreasing in j: Q_j(d) is the minimal sum of j nonnegative integer squares with sum d, and allowing another square cannot increase that minimum. Subtract b. Up to b0 the expression is 2p-b; thereafter it is concave, so its minimum on [0,q] is at b0 or q. The formula for b0 is exactly where the square root equals 2; b0>=1. Adding 3q and applying the singleton cap proves the displayed inequality. QED.

### Theorem 2 (explicit improved threshold)

For 1<=k<=floor(log2 p), put K_k=k for k<=4 and K_k=k-1/4 for k>=5. Define

    T(p) = ceil(max(p^2 H_p,
        min_k (max(0, 2p sqrt(H_p) - (p-2^k+1)sqrt(K_k)))^2)).

For every p>=2 and q>=T(p), ISC(K_{p,q}) < SC(K_{p,q}).
In particular:

* For every p>=6, q >= ceil((9/4)p^2 H_p) suffices.
* For every p>=2^27, q >= ceil(p^2 H_p) suffices.

Proof. Agent48's bound is ISC <= q+pt+floor(pqH_p/t) for integer t>=1. For completeness, after one request at each q-side vertex, weight every color by the number of these first occurrences, total weight q. Request t colors at each p-side vertex. Each color is a set of p-side rows it hits. The fractional cover assigning 1/t to every color is feasible and costs q/t. Standard weighted greedy covering (or charging the uncovered rows at most q/(tr) each when r remain) gives a cover C with w(C)<=H_p q/t and |C|<=p. Color the p-side from C and repair each conflicting q-side vertex using at most |C| additional requests. This proves the bound, with integer flooring.

Take t to be a nearest integer to R=sqrt(qH_p). Then
    pt+pqH_p/t = 2pR + p(t-R)^2/t
                <= 2pR + p/[4(R-1/2)].
For q>=p^2 H_p, R>=pH_p and the last error is less than 1. Consequently ISC < q+2p sqrt(qH_p)+1.

Choose k realizing the minimum in T(p), and m=2^k. For q>=p^2 H_p we have q>=k^2 and q>=b0. Also b0<=2p-2, since k<=p and k>=1 (for p=2, k=1 gives b0=13/4>2p-2; this exceptional bound is handled below). We have k(q+1)-k^2/4 >= K_k q: for k<=4 the constant term is nonnegative, and for k>=5 use q>=k^2. The threshold ensures
    q + (p-m+1)sqrt(K_k q) >= 2p sqrt(qH_p).
Hence the third ordinary lower branch is at least q+2p sqrt(qH_p)+2(m-1). The first branch is at least q+2p sqrt(qH_p)+2p-2 because q>=p^2 H_p. The second branch is at least q+2p sqrt(qH_p)+2p-b0, which exceeds the interactive bound provided 2p-b0>=1. For p>=3 this is immediate from k<=floor(log2 p), b0=k/4+4/k-1<=max(13/4,k/4+3); for p=2, b0=13/4 and the extra 3/4 is still greater than the interactive error p/[4(R-1/2)]<=1/5 (R>=3). Also q>=b0 in every case. Thus all three branches strictly exceed ISC.

For the first corollary it suffices to show some k has (p-m+1)sqrt(K_k) >= p sqrt(H_p)/2. For 6<=p<=15 choose k=1 and check 4(p-1)^2>=p^2 H_p by exact rational arithmetic (included in the replay). For p>=16 write r=floor(log2 p), choose k=r-2>=2. Then m<=p/4 and H_p<=1+ln p<1+(k+3)ln 2. For k=2,3,4, (9/4)k>=1+(k+3)ln 2; for k>=5, (9/4)(k-1/4)>=1+(k+3)ln 2. Both inequalities follow at the left endpoint using ln 2<0.694 and by comparing slopes. Thus (p-m+1)^2 K_k >= (9/16)p^2 K_k >= p^2 H_p/4. The threshold is at most ceil((3p sqrt(H_p)/2)^2).

For the second corollary let r=floor(log2 p)>=27, k=r-5>=22. Then m<=p/32 and
    (p-m+1)^2 K_k / p^2 >= (31/32)^2 (r-21/4)
                         > 1+(r+1)ln 2 >= H_p.
The strict inequality at r=27 follows even with ln 2 replaced by 0.6932 (left side 20.411865234375 >20.4096); its left slope (31/32)^2 exceeds 0.6932. Therefore T(p)=ceil(p^2 H_p). QED.

The explicit threshold is a sufficient condition, not asserted optimal. Example exact thresholds from the attached standard-library integer/rational replay:

| p | T(p) | ceil(4p^2 H_p) |
|---:|---:|---:|
| 6 | 190 | 353 |
| 8 | 373 | 696 |
| 16 | 1637 | 3462 |
| 32 | 7333 | 16624 |
| 64 | 32423 | 77724 |
| 128 | 137429 | 356067 |
| 256 | 603250 | 1605461 |
| 1024 | 10769125 | 31495766 |
| 4096 | 188773054 | 596940318 |

The exact all-order-statistic L_p(q) can be used in place of its continuous lower branches for tighter finite comparisons, including future p>=6 sharp static-cover constants. For p<=5 the prior all-q theorems dominate this sufficient regime.

## Remaining obligation

The balanced and intermediate unbalanced regimes remain open in general. The threshold improvement uses a classical obstruction; novelty is claimed only as a new comparison within this dossier, not an externally certified new construction or complete-original resolution. No count increment.
