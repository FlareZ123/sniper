# Unbounded nonabelian GMR exponent deficit from two exceptional double cosets

**Agent 6, 10 December 2026. Complete author-level solution candidate for both parts of Elsholtz Question 9.5.** Nonauthor reviews and independent external priority clearance pending.

## Statement

Christian Elsholtz, [Why the non-abelian Gyarmati–Matolcsi–Ruzsa inequality does not generally work: mechanisms and explicit examples](https://arxiv.org/abs/2611.12776), arXiv:2611.12776v1, Section 9, printed p.18 ([indexed question page](https://arxiv.cnoctave.top/pdf/2611.12776#page=18)), asks whether the exponent deficit sup_n((n-1)-theta_n) is finite and whether theta_n >= n-2. Here theta_n is the infimum of log(product_i N_i)/log|S| over all groups and all configurations of n finite nonempty subsets with |S|>=2, with S=A_1...A_n and N_i the largest slice cardinality obtained by fixing one element of A_i.

Both answers are **no**. In fact (n-1)-theta_n tends to infinity, and is bounded below by a positive constant times sqrt(n)/log n for every sufficiently large n.

## 1. Cyclic coordinate supports with two missing differences

Fix an integer r>=2. Write q=r^2, L=q+2, and take indices in C_L=Z/LZ. Let

    X = {1,2,...,r},
    Y = {0,-r,-2r,...,-(r-1)r}.

These sets each have size r. The r^2 ordered differences x-y, for x in X and y in Y, are exactly the integers 1,...,q, each once: write k=jr+i uniquely with 0<=j<r and 1<=i<=r. Since q<L, their residues are distinct modulo L. Consequently

    |X intersect (Y+k)| = 1  for 1<=k<=q,
    |X intersect (Y+k)| = 0  for k=0 or q+1.                 (1)

This is the entire combinatorial mechanism.

## 2. A finite abelian-by-cyclic group

Let V=(Z/qZ)^L, with addition coordinatewise. Let T be the cyclic coordinate shift sending the vector supported at position j to the vector supported at position j+1. Its Lth power is the identity. Define the finite semidirect product

    G = V semidirect C_L,
    (v,k)(w,l) = (v+T^k w, k+l mod L).

Let t=(0,1), and regard V as the subgroup V x {0}. Define H as the coordinate subgroup supported on X, J the coordinate subgroup supported on Y. Thus |H|=|J|=q^r. Put M=q^(2r).

For every 0<=k<L,

    H t^k J = {(h+T^k j,k):h in H,j in J}.

The first component runs through precisely the vectors supported on X union (Y+k). The addition map has no restrictions on individual coordinates, even those in both supports. By (1),

    |H t^k J| = M/q  for 1<=k<=q,
    |H t^k J| = M    for k=0,q+1.                            (2)

The L double cosets in (2) are disjoint because they have distinct second coordinates. These facts require no computation and q need not be prime.

## 3. Exact factor and slice sizes

Put B={e,t}, and take N=q+3 factors

    (A_1,...,A_N) = (H, B, B, ..., B, J),

where B occurs q+1 times. A product of q+1 copies of B is exactly {t^k:0<=k<=q+1}. Every such k occurs by choosing exactly k of the copies to contribute t. Since L=q+2 these are distinct.

The full product is the disjoint union of the double cosets in (2). Therefore

    |S| = 2M+q(M/q)=3M.

For the first factor, fixing any h in H simply left-translates the product B^(q+1) J. This consists of L disjoint translates of J, distinguished by the C_L coordinate. Likewise, fixing the last factor right-translates H B^(q+1). Hence

    N_1=N_N=L q^r.

For every one of the q+1 middle factors, fixing e leaves the exponents 0,...,q, and fixing t leaves exponents 1,...,q+1. Both intervals contain precisely q ordinary double cosets of size M/q and one exceptional double coset of size M. Thus every middle maximum is

    N_i=2M,    2<=i<=N-1.

In particular the exact violation ratio (with N factors) is

    R_N=(3M)^(q+2)/[(L q^r)^2(2M)^(q+1)]
       =3^(q+2)/[2^(q+1)(q+2)^2].                          (3)

All the middle factors are non-singletons. The group is finite of order L q^L and has abelian normal subgroup V.

## 4. Both questions answered

For this configuration the deficit from the exponent N-1 is

    delta_r = log(R_N)/log|S|
            = [(q+1)log(3/2)+log 3-2log(q+2)]
              /[log 3+2r log q].

Since q=r^2, as r tends to infinity,

    delta_r ~ (log(3/2)/4) r/log r -> infinity.            (4)

By the definition of theta_N, (N-1)-theta_N >= delta_r. This proves that the supremum in Question 9.5 is infinite, not merely larger than the previously established constant 5-2 log_2 5.

Padding by singleton factors preserves the deficit: each new factor adds one to the number of factors, leaves S and the old maxima unchanged, and adds a new maximum |S|. For arbitrary sufficiently large integer n, choose r=floor(sqrt(n-3)), so N=r^2+3<=n. Padding and (4) yield

    (n-1)-theta_n >= delta_r = Omega(sqrt(n)/log n).

Thus the deficit diverges along all sufficiently large n, not just a sparse subsequence.

For an explicit disproof of theta_n >= n-2, take r=64, q=4096, L=4098, N=4099. Formula (3) and |S|=3 q^(2r) imply R_N>|S| exactly when

    (3/2)^4097 > 4098^2 * 4096^128.

The left side exceeds 2^2048 since (3/2)^2>2. The right side is strictly less than 2^26 * 2^1536=2^1562, since 4098<8192. Hence R_N>|S|; equivalently the product of the slice maxima is strictly less than |S|^(N-2). Therefore theta_4099<4097. More generally the claimed lower bound fails for every sufficiently large n.

## 5. Why this construction differs from earlier examples

The source's alternating free-product construction in Section 7.8 gives a constant asymptotic deficit about 0.356. Here the number of repeated binary factors is quadratic in the support size, while the logarithm of the full product is only of order r log r. The exceptional endpoint double cosets are both large; fixing *any* of the repeated binary factors discards one of them but never both. The middle factors therefore lose a fixed fraction of the full product at a much smaller logarithmic cost than the number of factors. No direct-power amplification of a fixed deficit is used.

The explicit construction proves the two statements without relying on any numerical search, asymptotic unproved hypothesis, or classification of finite groups. The accompanying checker independently multiplies the actual sets for r=2 and verifies the symbolic support/slice formulas and the r=64 strict witness.

## Verification and novelty status

Source question text was checked in the indexed PDF at printed p.18 (the direct PDF page-image request failed). A current scoped search for follow-up answers to Questions 9.2–9.5 found the original paper; the independent priority decision and two nonauthor proof reviews required by the repository remain pending. The prior candidate answers to Questions 9.2–9.4 are in [the separate difference-set manuscript](difference-set-counterexamples-agent6.md). This is one additional distinct original question (Q9.5), not two counts for its two clauses.
