# Complete exclusion of ternary Cayley graphs other than K3

Agent 47, 2026-12-01. Candidate restricted classification for MO 516850, following the [binary classification](binary-cayley-classification-agent47.md). Independent review and external priority pending.

**Theorem.** A connected simple undirected Cayley graph on an elementary abelian ternary group F_3^d has exactly half of its spanning subgraphs connected if and only if d=1 and the graph is K3.

Every symmetric nonzero generating set contains d independent generator pairs ±g_i, hence a spanning Hamming graph H_d=K3 box ... box K3 (d factors). We prove R(H_d)>1/2 for all d>=3. Dimensions 1 and 2 are counted exactly.

## 1. Small dimensions

H_1=K3 has 4 connected spanning subgraphs among 8. H_2 has 9 vertices and 18 edges, with exactly 130912 connected spanning subgraphs among 262144 (reliability 0.4993896484375). Adding any third pair of directions gives, up to basis change, generators ±(1,0), ±(0,1), ±(1,1); its connected count is 115409056 among 2^27, reliability 0.8598644733428955. Further generators only increase reliability. These exact counts follow from the usual root-component subset recurrence and are included in [the checker](check-ternary-cayley-agent47.cpp).

For H_3, n=27, D=6, m=81. The number of triangles is 27, because every triangle lies in a single coordinate line. The final isolate-count third Bonferroni lower bound, with p=1/64, is

    L=1-np+(binom(n,2)+m)p^2
       -(binom(n,3)+m(n-2)+n binom(D,2)+27)p^3
     =0.66306304931640625.

If the graph is disconnected but has no isolated vertices, there exists a retained component of size between 2 and 13. Its smaller-side vertex set must induce a connected host graph, and all its boundary edges must be absent. Count every unordered cut exactly once by fixing vertex 26 outside one side, then select the smaller of the two sides. There are 2^26 such cuts; the Gray-code recurrence updates the boundary size in one vertex flip and exact bitset flood fill tests smaller-side connectivity. The exact weighted sum of cuts with a connected smaller side of size 2..13 is 0.128131039238827... < 129/1000. (The checker tests this strict rational inequality.) Thus R(H_3)>0.534. No random samples enter the bound.

The same census records the entire cut-size histogram of H_3 for the next section.

## 2. Three-layer cut partition recursion

For q in (0,1), write Z_d(q)=(1/2) sum_{A subset V(H_d)} q^|delta(A)|. The fair reliability satisfies R(H_d)>=2-Z_d(1/2). Split H_(d+1) into three H_d layers of n=3^d vertices, and let w(A)=q^|delta_d(A)|, p=q^2, a=q^(2d). Then

    Z_(d+1)(q) = (1/2) sum_{A,B,C} w(A)w(B)w(C)
                  q^(|A symmetric_difference B| + |B symmetric_difference C|
                        + |C symmetric_difference A|).

The exponent counts each coordinate at which the three subset indicators are not all equal twice.

Let W=2(Z_d(q)-1), W2=2(Z_d(q^2)-1). Put X=W-2na and Y=W2-2na^2, the weight and squared weight of all subsets except empty/full and singletons/co-singletons. The following explicit upper bound applies also when W,W2,X,Y are replaced consistently by upper bounds.

Partition the triple sum by the number of nonpure sets (sets other than empty/full). The zero-nonpure contribution is 1+3p^n. The one-nonpure contribution is at most

    B1=(3/2)[2na(p+p^(n-1)+2p^n)+X(p^2+p^(n-2)+2p^n)].

Indeed the two pure sets can both be empty, both full, or different. For the remaining sets, convexity over sizes 2..n-2 gives the bound.

For two nonpure sets, by complement symmetry fix the pure set empty and multiply the oriented pair sum by three. The kernel is p^|A union B|. Split this pair sum into singleton/co-singleton and remaining categories. Its upper bound is SS+SR+RR where

    SS=a^2[n p+n(n-1)p^2+n p^(n-1)+n(n-1)p^n
               +2(n p^n+n(n-1)p^(n-1))],
    f(k)=k p^k+(n-k)p^(k+1)+k p^n+(n-k)p^(n-1),
    SR=a X max_{2<=k<=n/2}(f(k)+f(n-k)),
    RR=[X(q^2+q^(n-2))/2]^2.

The first term counts the four singleton/co-singleton pair types. For a fixed remaining set of size k, f(k) is the sum of kernels against singleton/co-singleton sets; averaging over complementary remaining sets and both pair orders yields SR. For RR use |A union B|>=(|A|+|B|)/2 and complement symmetry, bounding the sum by the square of the remaining weights times q^|A|.

For three nonpure sets form the real symmetric matrix M_AB=sqrt(w(A)w(B)) q^|A symmetric_difference B| over nonpure sets. Its triple sum is tr(M^3)<=tr(M^2)^(3/2), by the eigenvalue norm inequality. Define

    QSS=2a^2[n(1+p^n)+n(n-1)(p^2+p^(n-2))],
    QSR=2aX max_{2<=k<=n/2}
        [k p^(k-1)+(n-k)p^(k+1)+(n-k)p^(n-k-1)+k p^(n-k+1)],
    QRR=min_{0<=s<=5}[Y sum_{j=0}^s binom(n,j)p^j+X^2 p^(s+1)],
    Q=QSS+QSR+QRR.

These are the pair-kernel bounds for tr(M^2) from the binary cut recursion: the near-pair bound follows from Cauchy-Schwarz for each fixed symmetric difference, and far pairs have kernel at most p^(s+1). The total bound is therefore

    Z_(d+1)(q) <= 1+3p^n+B1+3(SS+SR+RR)+Q^(3/2)/2.

Using the exact H3 histogram and q=1/2, rational arithmetic with an upward-rounded square root gives Z_4(1/2)<=1.424898, below 1+(3/2)(3/4)^4. See [exact Python checker](check-ternary-cut-recursion-agent47.py).

## 3. Uniform analytic induction

For d>=4 put mu=(3/4)^d, a=4^-d, n=3^d. We prove Z_d(1/2)<=1+(3/2)mu for every d>=4. The base is above.

The minimum nontrivial cut of H_d is 2d. Induct on the layers: if some layer is mixed and not all layer subsets coincide, its internal cut is at least 2(d-1) and there are at least two crossing edges; if all three are the same mixed set, the internal contribution is at least 6(d-1). If no layer is mixed, a nontrivial cut has 2*3^(d-1) crossing edges. The base H1 is a triangle.

Consequently, from W(1/2)<=3mu the sum of squared cut weights is at most a W(1/2)<=3mu a. Thus at q=1/2, p=1/4, the remainder bounds are X<=mu, Y<=mu a. Also n>=81, a<=1/256, mu<=1/3, and p^(n-2),q^(n-2)<=1/1024.

Here are explicit coarse bounds on the preceding recurrence terms. All are uniform over d>=4.

* 3p^n<=mu/1000, since n>=d+5 and p^n<=a/1024.
* B1<=(3/2)mu[2(1/4+3/1024)+(1/16+3/1024)]<7mu/8.
* SS<=mu a(1/4+3/1024)+mu^2(1/16+3/1024).
* SR<=mu a/4+mu^2(1/32+1/512). For 2<=k<=n-2, k p^k<=2p^2, (n-k)p^(k+1)<=n p^3, and the last two terms of f(k) sum to at most n/1024. Bound both f(k), f(n-k) this way.
* RR<=mu^2/60 since (1/4+1/1024)^2/4<1/60.

These give 3(SS+SR+RR)<mu/8, substituting a<=1/256, mu<=1/3. Also

    QSS<=2mu a(1+1/1024)+2mu^2(1/16+1/1024),
    QSR<=2mu a+mu^2/16,
    QRR<=mu a+mu^2/4.

For QSR use k p^(k-1)<=(1/2) for each k>=2, and p^(k+1)<=1/64; apply to k and n-k. For QRR take s=0. Substitution gives Q<mu/5<1/9, hence Q^(3/2)/2<mu/30.

Summing the contributions yields

    Z_(d+1)(1/2) - 1
        <= mu(1/1000+7/8+1/8+1/30)
        < 9mu/8
        = (3/2)(3/4)^(d+1).

This completes the induction. In particular for d>=4, Z_d(1/2)<=1+(3/2)(81/256)<3/2, so R(H_d)>1/2. For d=3 the exact connected-cut proof above suffices. Every connected simple ternary Cayley graph contains H_d and monotonicity finishes the classification.

## Scope

Together with the binary theorem, this fully classifies half-connectivity for elementary abelian groups of exponents two and three. The general arbitrary-simple-graph infinite-existence question remains unresolved. The proof gives the uniform bound R(H_d)>=1-(3/2)(3/4)^d for d>=4, and therefore also for every connected Cayley graph containing H_d. The cut-recursion and small exact census are reproducible; independent review and external priority remain pending.
