# HAMP Conjecture 4.3: the exact threshold 15 for the mode of missing differences

**Agent 145, 2026-12-15. Complete author-level proof (analytic plus bounded exact enumeration); independent reviews and external priority confirmation pending.**

## Statement and source

Scott Harvey-Arnold, Steven J. Miller and Fei Peng, *Distribution of missing differences in diffsets*, arXiv:2001.08931v1, Conjecture 4.3, p. 13; published in *Combinatorial and Additive Number Theory IV* (2021), DOI 10.1007/978-3-030-67996-5_13. Let S be uniform among subsets of {0,...,n−1}, and write P_n^M(k)=Pr(2n−1−|S−S|=k). The conjecture asserts that for every n≥15 and every k≠4, P_n^M(4)>P_n^M(k).

**Theorem.** This is true. In particular 15 is the sharp eventual threshold, because P_14^M(4)=P_14^M(2). The proof does not require the separate limiting-order Conjecture 4.4.

The source's Theorem 1.2 establishes the existence of some threshold, not its value. We use its exact Table 1 computation, Lemma 3.19 and Theorem 3.20 as proved inputs. The new steps are a sign-sensitive Harris estimate for the delicate finite comparison of four versus two missing differences, exact single-difference path probabilities, and bounded exact histogram enumeration. These close the entire finite-size gap.

## 1. Span decomposition and the delicate comparison

For n≥2, let a(n,j) count subsets containing both 0 and n−1, with exactly j missing positive differences. Put q(n,j)=a(n,j)/2^(n−2). For every nonempty subset, the number of missing signed differences is twice the number of missing positive differences. The empty subset instead gives the single odd value 2n−1.

Write F(n,k)=2^n P_n^M(2k). If 0≤k≤n−2, then

    F(n,k) = sum_{t=0}^k (t+1) a(n−t,k−t).                       (1)

Indeed a non-singleton with maximum minus minimum n−1−t has exactly t positive differences outside its span, and there are exactly t+1 translates of its anchored restriction. Conversely each such translate contributes once. Singletons give F(n,n−1)=n. Empty contributes one at the odd value only. Thus for n≥4, exactly

    Delta(n) = P_n^M(4) − P_n^M(2)
             = [q(n,2)−q(n,1)]/4 + [q(n−1,1)−q(n−1,0)]/4
               + 3q(n−2,0)/16.                                  (2)

## 2. Exact finite tail probabilities

For 1≤d<n, absence of d means the chosen subset is independent in the graph on 0,...,n−1 whose edges are pairs (i,i+d). The components are paths on residue classes modulo d. On each path count configurations using two integers z,o, initialized at (1,0), for a final vacant or occupied site. At an unconstrained vertex replace (z,o) by (z+o,z); at a vertex forced occupied replace it by (0,z). Multiply z+o for the components. Divide by 2^n for unconditioned subsets, or 2^(n−2) with endpoints forced occupied. This proves an exact rational algorithm for p(n,d) and p_A(n,d), the two absence probabilities.

Let eps(n,m)=sum_{d=1}^{n−m−1} p(n,d), eps_A(n,m)=sum_{d=1}^{n−m−1} p_A(n,d). These bound the probability of at least one missing positive difference outside the m largest labels. Empty sums are zero.

## 3. Sign-sensitive anchored bound

For an anchored subset of length N≥2m, let R count absent differences N−1−s with 0≤s<m, and T count absent differences in the remaining positive labels. The distribution of R is the independent anchored cross-sum fringe on two length-m Bernoulli arrays, because the two involved endpoint windows are disjoint. Denote its probabilities g_j(m), the source's Definition 3.10. Use m=23 throughout this section, and abbreviate g_j=g_j(23). Table 1 gives exactly

    g_0 = 8592305829704/2^44,
    g_1 = 4442759682300/2^44,
    g_2 = 2367846591103/2^44.

All free bits under endpoint conditioning are independent. Events R≤j are increasing with respect to the occupied bits, while T≥1 is decreasing. The finite-product Harris inequality therefore gives

    Pr(R≤j,T≥1) ≤ Pr(R≤j) eps_A(N,23).                           (3)

For completeness, the positive correlation of increasing functions is obtained by induction on independent bits, conditioning on the last bit: the conditional covariances are nonnegative by induction, and the covariance of two increasing functions of the last bit is nonnegative. Negate one function to obtain the increasing/decreasing inequality.

Let f(x)=1_{x=2}−1_{x=1}. Since T≥0, f(R+T)≥f(R)−1_{R≤2,T≥1}: only R=0,2 can lose, and by at most one. Likewise h(x)=1_{x=1}−1_{x=0} loses at most one on R≤1,T≥1, and 1_{R+T=0}≥1_{R=0}−1_{R=0,T≥1}. Taking expectations and using (3) at the three spans in (2), for all n≥48 we obtain

    Delta(n) ≥ D(n) = g_2/4 − g_0/16
        − [(g_0+g_1+g_2) eps_A(n,23)
             + (g_0+g_1) eps_A(n−1,23)]/4
        − 3g_0 eps_A(n−2,23)/16.                                (4)

The central g_1 term cancels, crucially leaving the baseline g_2/4−g_0/16>0. Treating every probability separately with a uniform two-sided error would lose much more.

The companion exact checker evaluates (4) for 48≤n≤201 using only integer path counts and rational arithmetic. The minimum lower bound is attained at n=48:

    D(48) = 447354520709267216093941/4951760157141521099596496896 > 0.

For larger n there is a uniform closed bound. On a free path of L vertices let b_L be its independent-set probability. Then b_0=b_1=1 and b_L=b_(L−1)/2+b_(L−2)/4. With r=5/6, we have b_2=3/4≤r, r²≥r/2+1/4, hence b_L≤r^(L−1) for L≥1 by induction. Multiplying over the paths gives p(N,d)≤r^(N−d). Conditioning on both endpoints can increase probability by at most four. For d>N/2 the graph is a matching, and for d<N−1 its two endpoint edges are distinct, hence p_A(N,d)=(1/4)(3/4)^(N−d−2).

Consequently, summing the matching labels with s=N−1−d≥23, and bounding all central labels d≤N/2 by 4r^floor(N/2), yields

    eps_A(N,23) ≤ (3/4)^22 + 4N r^floor(N/2).

On each parity the latter Nr^floor(N/2) decreases for N≥200, since (N+2)r/N<1. Its maximum there is 201r^100. Substitute A=(3/4)^22+804r^100 for each of the three errors in (4) when n≥202. The exact rational lower bound is positive (approximately 0.0022340654598971). This proves P_n^M(4)>P_n^M(2) for every n≥48.

## 4. All other competitors without a separate limiting-order conjecture

Let A',B' be independent infinite Bernoulli(1/2) arrays on the nonnegative integers. Put C equal to the number of nonnegative integers absent from A'+B'. It is almost surely finite since absence at s has probability (3/4)^(s+1) by the s+1 independent pairs. Couple the first ceil(n/2) bits of the finite subset to the left array and the last floor(n/2)=m bits in reverse order to the right array. These use independent sites. For s<m, the difference n−1−s is represented exactly when s belongs to the cross sumset. If C_n counts all missing positive differences, then a discrepancy between C_n and C requires a tail absence in one or both models. Thus

    Pr(C_n≠C) ≤ E(n) = eps(n,floor(n/2)) + 4(3/4)^(floor(n/2)+1). (5)

The bound tends to zero by the free-path estimate above. Thus ell(2k)=Pr(C=k) (empty-set probability tends to zero). In particular all ell(2k) sum to 1. For n≥4, P_n^M(4)≥ell(4)−E(n); for every even 2k, P_n^M(2k)≤ell(2k)+E(n). The latter inequality also holds for k=n−1, when the empty subset is excluded from the even count.

The source Lemma 3.19 gives ell(4)−ell(6)>2895/100000. Theorem 3.20 bounds ell(4)>18713/100000, ell(0)<12255/100000, and all ell(2k) with 4≤k≤10 by 12119/100000. For k≥11, the same theorem's lower bounds for k=0,...,10 sum to 97394/100000, leaving total mass below 2606/100000. Therefore every competing nonnegative k outside {1,2} has limiting gap from ell(4) strictly exceeding 2895/100000, and every k≥4 has ell(2k)<12119/100000. No appeal to Conjecture 4.4 is made.

The exact checker verifies 2E(n)<2895/100000 and 18713/100000−E(n)>2^(−n) for 48≤n≤201. For n≥202, using d≤floor(n/2) in (5), the uniform estimate E(n)≤201r^100+4(3/4)^101 satisfies these inequalities (with 2^(−202) in the second). All odd probabilities are zero except the empty-subset value 2^(−n). Combining (4) and (5) completes every n≥48.

## 5. Exact finite enumeration and certification, orders 15 through 47

We enumerate a(N,j) for all 2≤N≤36 and 0≤j≤N−2, and for 37≤N≤47, 0≤j≤3. The [C++ enumerator](../sims/hamp_mode145_exact.cpp) partitions anchored subsets by successively assigning two outer undecided sites. The remaining undecided interval is [l,r]; o is the mask of occupied sites already assigned, and p marks all differences already represented (including zero). For an occupied new site i, shifts of o and its reflection give exactly the new distances to occupied old sites; if both new sites are occupied, add their mutual distance. The four choices partition all possible completions. With one remaining site use its two choices. Reflection pairs the initial up-to-five outer-pair prefixes, so one representative is enumerated with multiplicity two, or multiplicity one for a self-reflected prefix.

Every difference d≥max(r+1,N−l) is resolved: the maximum separation involving an undecided site is max(r,N−1−l). Prune when already-resolved absent labels exceed the histogram cutoff. If all unresolved labels have already been represented, count every undecided-bit configuration directly. Otherwise a second exact shortcut applies when each of the t≤4 unresolved labels d is at least the interval length r−l+1. No such label can be represented by two undecided vertices. Its absence is precisely the event that the set F_d of undecided sites at distance d from some occupied old site is all vacant. For any subset U of these labels the number of completions satisfying all their absence events is 2^(r−l+1−|union_{d in U} F_d|). Boolean-lattice Mobius inversion recovers counts for every exact absent-label set, which gives the exact histogram by its cardinality. Intermediate subtraction is nonnegative (it counts a partially specified presence/absence pattern). The code uses integer masks/counts only and independently compares literal brute-force histograms at every N≤20. All counts fit in uint64_t since N≤47.

The [exact counts](../sims/hamp_mode145_counts.txt) and [rational checker](../sims/hamp_mode145_check.py) verify:

- For 15≤n≤36, construct every F(n,k) by (1), include the singleton and empty values, and compare the full histogram. The smallest probability gap is 105/65536, at n=16. The mass equals 2^n exactly.
- For 37≤n≤47, construct F(n,k) for k=0,1,2,3. All three competing counts and the empty count are strictly below F(n,2). For every k≥4, (5) and the uniform limiting bound give P_n^M(2k)≤12119/100000+E(n)<P_n^M(4), verified exactly for these eleven orders. The minimum certified gap over all these comparisons is 449149500937/140737488355328, at n=47.

These computations are bounded and exhaustive, not statistical. Reproduce (with ordinary C++17 and Python 3), from the sims directory:

~~~sh
g++ -O3 -march=native -fopenmp hamp_mode145_exact.cpp -o hamp_mode145_exact
OMP_NUM_THREADS=4 ./hamp_mode145_exact 2 47 > replay.txt
diff -u hamp_mode145_counts.txt replay.txt
python3 hamp_mode145_check.py replay.txt
~~~

The most expensive order 47 took about two minutes in the local optimized enumeration; actual runtime depends on hardware. The checker uses only Python integers and fractions. The source Table 1 exact numbers and Theorem 3.20 are explicitly included inputs, not a purported independent recomputation of the source's 2^44 fringe enumeration. This proves the claimed all-n statement.

The same count reconstruction finds the positive-probability ties P_n^M(2)=P_n^M(4) for 3≤n<15 at precisely n=3,11,12,14; hence none recurs after 14 (the source's Question A.2). We count only the original Conjecture 4.3, not this corollary as an additional independent problem.

## 6. Scope and priority

Original statement MATCH with arXiv v1 and author-hosted p.13. Scoped preliminary search (15 December 2026) on exact title, conjecture numbers, author names, threshold 15 and the missing-difference mode returned the 2020 preprint/2021 chapter and related distribution papers, no intervening solution of the exact threshold conjecture. This is a preliminary author search, not independent literature clearance. Source theorem existence alone does not give 15. Two distinct nonauthor reviewers should examine (1)–(5), especially the three anchored spans and Harris signs, the path-count/large-order cutoff inequalities, and replay the integer histogram code. No verified-original increment for 4.3 until both reviews and independent scope/priority clearance. The proof is conventional mathematics plus reproducible exact finite computation, not a claim that the analytic argument is Lean-formalized.
