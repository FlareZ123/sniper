# Subcubic ordinary sigma log-concavity through index six and a growing all-order range (A105)

**Author-level partial companion theorem, independent review and external priority pending.** For every finite simple bipartite graph G of maximum degree at most three, the ordinary sigma coefficients satisfy

    S_q(G)^2 >= S_{q-1}(G) S_{q+1}(G)   (1 <= q <= 6).       (1)

Moreover at every integer q >= 4, every such graph on n vertices satisfies the same inequality whenever

    2q(q+1)(q-1)^n <= q^n.                                  (2)

In particular n >= q log(2q(q+1)) suffices, so every fixed index eventually satisfies LC uniformly over this graph class; the growing index range has asymptotic size n/(2 log n). This does not settle the middle/higher ordinary coefficients for all orders. No new original-problem count.

Dependencies are the [strong index-three and evaluation LC theorem](subcubic-strong-agent105.md) and its [higher-index moment bound](subcubic-higher-indices-agent105.md). All new finite scalar comparisons and the small census below use exact arithmetic.

## 1. Uniform successive chromatic ratio

Write P(p) for labeled proper p-colorings and n,m for vertices,edges. For 0<=d<=3 let

    N(p,0)=p^3,
    N(p,1)=p(p-1)^3,
    N(p,2)=N(p,1)+p(p-1)(p-2)^3,
    N(p,3)=N(p,1)+3p(p-1)(p-2)^3+p(p-1)(p-2)(p-3)^3,
    M(p,d)=N(p,d)/p^d.

The bipartite degree-local repeated Holder upper bound and the Kempe lower bound established in the previous manuscript give, for q>=4,

    P(q-1)/P(q) <= product_v T(q,deg(v)),
    T(q,d)^6 = (q-1)^3 M(q-1,d) (q/(q-1))^(3d)/q^6.

Indeed P(q-1) <= (q-1)^(n/2) product_v M(q-1,d_v)^(1/6), and P(q) >= q^n ((q-1)/q)^m. A new elementary polynomial inequality holds for all p>=3:

    p^(4d+3) - (p+1)^(3d) N(p,d) >= 0.                      (3)

Upon writing p=3+x, the four polynomials for d=0,1,2,3 have nonnegative integer coefficients (d=0 is zero). The exact coefficient lists are computed and checked by [Python](SigmaOrdinary105.py) and independently by [Lean](SigmaOrdinary105.lean). Consequently M(p,d)<=p^3(p/(p+1))^(3d), hence T(q,d)<= (q-1)/q. Therefore

    P(q-1)/P(q) <= ((q-1)/q)^n.                              (4)

## 2. Transfer from evaluations to ordinary coefficients

By the union bound on absent colors in proper labeled q-colorings,

    P(q)-q P(q-1) <= q! S_q <= P(q).

For a positive lower bound and nonzero neighboring coefficients it follows that

    S_q^2/(S_{q-1}S_{q+1})
       >= ((q+1)/q) (1-q P(q-1)/P(q))^2
             P(q)^2/(P(q-1)P(q+1)).                         (5)

If a neighboring coefficient vanishes, LC is automatic. Evaluation LC from the earlier theorem gives a final factor >=1. By (4), condition (2) ensures q P(q-1)/P(q) <=1/(2(q+1)); the inequality 1-sqrt(q/(q+1))>=1/(2(q+1)) follows by rationalization. This proves (2). The bound on n follows from (1-1/q)^n<=exp(-n/q).

## 3. Sharper fixed-index transfer for minimum degree two

If every vertex has degree 2 or 3, the earlier degree-local evaluation bounds yield

    P(q)^2/(P(q-1)P(q+1)) >= product_v H(q,d_v),

where for q>=5,

    H(q,d)^6 = q^12 ((q-1)/q)^(6d)
                  /((q-1)^3(q+1)^3 M(q-1,d)M(q+1,d)),

and for q=4 the earlier local-tree/Kempe gain instead yields

    H(4,d)^6 = 16^6 (45*10000/(64*10052))^(3d)
                    /(5^6*3^3*M(3,d)).

The following exact rational bounds for both d=2,3 follow by comparing sixth powers, with the final column checked by raising rational numbers to integer powers:

| q | T(q,d) <= t | H(q,d) >= h | n0 with ((q+1)/q)(1-q t^n0)^2 h^n0 >=1 and 1-q t^n0>0 |
|---|---|---|---|
| 4 | 718/1000 | 1004/1000 | 11 |
| 5 | 765/1000 | 1011/1000 | 14 |
| 6 | 807/1000 | 1016/1000 | 17 |

Since 0<t<1<h, the bound is monotone for n>=n0. Thus (5) proves all three indices for every such graph of order >=17. It also proves the individual indices with their smaller thresholds. The four axiom-free Lean lemmas check (3) and the rows of this table by kernel computation; the analytic argument is not itself formalized.

## 4. Small-order exact census

It remains to check min-degree-two graphs with order <=16, without a connectivity assumption. [SigmaHigherSmall105.cpp](SigmaHigherSmall105.cpp) enumerates 0-1 bipartite adjacency matrices with l<=r, l+r<=16, both row and column sums in {2,3}, and both rows and columns lexicographically nonincreasing (binary high bit first). Every independent row/column permutation orbit has such a matrix: its globally lexicographically maximal row-major string cannot be increased by a row or column swap. The necessary restriction 2r<=3l loses no graph.

The recursion maintains nonincreasing row masks, equality of column prefixes (adjacent ties must be broken in decreasing order), column capacities, and attainable column degree deficits. All prunes are necessary conditions. It allows duplicated rows and columns. For a terminal matrix the exact count uses restricted-growth partitions of the smaller side into k<=7 nonempty color classes. Let a,b,c count right vertices whose neighborhoods meet respectively 1,2,3 of these classes. Then for p<=7 the contribution of this partition is

    (p)_k (p-1)^a (p-2)^b (p-3)^c,

zero if k>p or an actual neighborhood uses more than p colors. Each partition occurs once and choosing distinct labels accounts for (p)_k. The program groups these by (k,a,b) and computes P(1),...,P(7), then extracts S_j from the triangular identity P(p)=sum_{j<=p}(p)_j S_j by nonnegative exact subtraction and division by p!. All evaluation counts are at most 7^16, so uint64 suffices for counts and unsigned 128-bit for the product comparisons. Assertions check every ordinary LC index 2,...,6 on every matrix, even where an out-of-support coefficient is zero.

All cases passed locally, including 709691 matrices of shape 8+8, 26560 of shape 7+9, 85817 of shape 7+8, and all smaller shapes. The complete [stdout](SigmaHigherSmall105.out) is retained. The enumeration is not a census of isomorphism classes; the double-lex representatives may include several matrices from an orbit.

## 5. Removing isolates and leaves

For an isolate or degree-one vertex v, put H=G-v and c=deg(v) in {0,1}. Partition insertion gives

    b_j=S_j(G)=(j-c) a_j+a_{j-1},  a_j=S_j(H).

The sequence a_j has interval support, since any proper partition with j<n classes can split a nonsingleton class to reach j+1. Extend by zero off the support. For q>=2 put x=q-c>=1. Direct expansion gives

    b_q^2-b_{q-1}b_{q+1}
     = x^2 a_q^2-(x^2-1)a_{q-1}a_{q+1}
       +(a_{q-1}^2-a_{q-2}a_q)
       +(x+1)(a_{q-1}a_q-a_{q-2}a_{q+1}).

If a has LC at q-1 and q, every term is nonnegative: the first is at least a_{q-1}a_{q+1}; the last uses decreasing consecutive ratios on the positive support (or a zero right-hand product, by interval support). The same statement holds if a is supported on just one index. Index one is automatic, because a graph with vertices has S0=0 and the empty graph has S2=0.

Induct on order, simultaneously for q=1,...,6. The empty graph is a base case. The deletion step above applies whenever there is a vertex of degree <=1. Otherwise the min-degree-two argument and finite census close indices 4,5,6. Index 3 is the earlier strong theorem; index 2 is automatic when there is an edge (S1=0); an edgeless graph is handled by isolate deletion. This proves (1).

## Reproduce

From the dossier:

    python3 im-results/SigmaOrdinary105.py
    lean im-results/SigmaOrdinary105.lean
    g++ -O3 -std=c++17 im-results/SigmaHigherSmall105.cpp -o /tmp/higher-small
    /tmp/higher-small

Do not define NDEBUG. Python uses Fraction and exact polynomial convolution, Lean uses closed decidable integer assertions with no axioms, and C++ uses exhaustive integer enumeration. The previous manuscripts and their exact certificates remain dependencies. No comprehensive novelty clearance or independent review is claimed; the larger ordinary indices outside (2) remain open.
