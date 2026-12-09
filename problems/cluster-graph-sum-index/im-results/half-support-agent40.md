# Half-support theorem for sparse prime projections of low restricted palettes

Agent40, 2026-12-04; Desai–Wang, arXiv:2410.16494v2, Problem 4.2, issue #2092. Author-level theorem with exact finite population certificate and classical inverse sumset dependencies. Independent review and external priority pending; no complete original problem closure/count.

## Result

Let X be a t-element set of integers with t>=17 and |R(X)|<=3t-5, where R(X) consists of all sums of two distinct elements of X. Let p be prime and s the number of residues occupied by X modulo p. Then

**If 3<=s and 2s-1<=p, necessarily 2s>=t.**

Thus every nonconstant projection of an alleged three-clique counterexample onto F_p, p>=5, either has s>=ceil(t/2) or s>(p+1)/2, using the earlier two-residue exclusion (for t>=17). In particular for primes p>=t, it has at least ceil(t/2) residues; for 5<=p<t it has at least min(ceil(t/2),(p+3)/2). This strengthens the earlier weighted linear-in-t/4 obstruction and covers all sparse prime supports, not just s=5,6. The single-anchor result does not assume the previous rank theorem, three-clique packing, or previous finite sum-index certificates. It uses Cauchy–Davenport, Alon–Nathanson–Ruzsa restricted addition, the inverse Erdős–Heilbronn theorem of Károlyi, and Vosper.

## 1. Capacity and bounded-height reduction

Write S for the occupied residues and a_x>=1 for the population at x in S. Let C(r) be the number of colors in R(X) with residue r modulo p, and c_k=|{r:C(r)>=k}|, so |R(X)|=sum_{k>=1} c_k. Distinct fibers at x,y supply at least a_x+a_y-1 colors at x+y by the sorted ordinary sum chain; a single fiber at x supplies at least max(0,2a_x-3) at 2x by the restricted chain. In particular these lower bounds may be maximized over pairs sharing a sum residue.

Assume for contradiction 3<=s, p>=2s-1, and t>=max(17,2s+1). The [previous weighted Cauchy–Davenport proof](small-support-capacity-agent40.md#2-finite-population-reduction) gives

    (4-2/s)t-4s+1 <= |R(X)| <= 3t-5,
    (s-2)(t-4s-2) <= 4.

For completeness, sort the a_i nonincreasingly, temporarily allow self weights 2a_i-1, and apply Cauchy–Davenport to the i and j highest-population residues. The (i+j-1)-th largest full capacity is >=a_i+a_j-1. Summing along the diagonal/neighbor path and boundary path, respectively, gives 4t-a_1-a_s-(2s-1) and 2t+(s-1)(a_1+a_s)-(2s-1). Their weighted average ((s-1)/s,1/s) is (4-2/s)t-(2s-1). Returning to restricted weights loses at most two at each of the s distinct double residues, giving the displayed inequality.

Let M=max a_x. The star of a fiber of size M uses s distinct sum residues (including its self sum). It gives

    |R(X)| >= sum_{y!=x}(M+a_y-1)+(2M-3) = sM+t-s-2.

Therefore sM<=2t+s-3. Combining with t<=4s+2+4/(s-2) yields M<=9 for s>=5; M<=12 for s=3 and M<=10 for s=4. Also M>=3 because t>=2s+1. Crucially, heights are bounded independently of s and p.

## 2. Level sumsets and the analytic large-support cutoff

Put A_i={x in S:a_x>=i}, n_i=|A_i| for 1<=i<=M. Then A_1=S, n_1=s, n_M>=1, and sum_i n_i=t.

For 1<=i<=j<=M:

* Every restricted sum of A_i and A_j has capacity >=i+j-1. Alon–Nathanson–Ruzsa gives cardinality >=n_i+n_j-2 for unequal sizes; for equal sizes, the nested sets coincide and the Erdős–Heilbronn bound is >=2n_i-3. These bounds are not truncated by p because n_i+n_j-1<=2s-1<=p.
* Every ordinary sum of A_i and A_j has capacity >=min(i+j-1,2j-3): distinct residues use the cross bound; a common residue has size at least j and uses its self bound. When this threshold is positive, Cauchy–Davenport gives cardinality >=n_i+n_j-1.

The restricted bounds can also be proved directly by polynomial interpolation: for sets U,V of unequal sizes u,v, if their restricted sumset were contained in a set D of u+v-3 residues, the polynomial (x-y)prod_{d in D}(x+y-d) would vanish on U x V. Its coefficient of x^{u-1}y^{v-1} is the difference of adjacent binomial coefficients, nonzero modulo p since u!=v and u+v-2<p. Tensor Lagrange interpolation gives a contradiction. When sizes are equal and >=2, delete one element from one set and apply the unequal-size result (the trivial negative bound for size 1 is harmless).

In particular c_{2i-1}>=2n_i-3 for 1<=i<=M, and c_{2i}>=n_i+n_{i+1}-3 for 1<=i<M. Summing these weaker bounds gives

    |R(X)| >= 4t-s-n_M-6M+3.

Since (M-1)n_M<=t-s, subtraction of 3t-5 gives

    |R(X)|-(3t-5) >= ((M-2)/(M-1))(t-s)-6M+8.

The hypotheses give t-s>=s+1 and the star bound gives 2(t-s)>=s(M-3)+3. Consequently

    2(M-1)(|R(X)|-(3t-5))
      >= max(2(s+1),s(M-3)+3)(M-2)-2(M-1)(6M-8).

For each M=3,4,...,9 the RHS is strictly positive for s at or above the following cutoffs respectively:

    M             3  4  5  6  7  8  9
    cutoff s     20 24 28 23 20 19 18

This is immediate integer substitution and monotonicity in s. Therefore all remaining s<=27; M>9 can occur only for s=3,4. The reduction is uniform and does not enumerate primes.

## 3. Exact population certificate

The [standalone checker](../sims/half_support_agent40.py) enumerates height multiplicities c=(c_1,...,c_M) (here c_i denotes the number of fibers of size i, not the threshold cardinalities; the code calls the latter b), with nonnegative counts, c_M>0, sum c_i=s. It enforces t>=max(17,2s+1), the weighted and star inequalities, and the cutoffs above. For each profile it computes the pointwise maximum of every applicable threshold bound in Section 2; since threshold cardinalities are nonincreasing it propagates each bound to all smaller thresholds. This exact integer lower bound excludes the profile if its sum exceeds 3t-5.

The resulting 17 exceptions have s=6,...,10; none for s=3,4,5 or s>=11. All slack (cap minus sum of threshold bounds) is zero except the two indicated slack-one cases. These exceptions are excluded without enumerating any primes or arbitrary residue support shapes.

## 4. Every exceptional support would be an AP

Use the following classical results, with the strict hypotheses checked here:

* Károlyi, Gyula, "An inverse theorem for the restricted set addition in Abelian groups", Journal of Algebra 290 (2005), 557–593, DOI 10.1016/j.jalgebra.2005.04.021. For |S|>=5 and p>2|S|-3, equality |S dot+ S|=2|S|-3 forces S an arithmetic progression in F_p. Thus if S is not an AP, |S dot+ S|>=2s-2.
* Vosper: for |U|,|V|>=2 and |U+V|=|U|+|V|-1<=p-2, both are APs with the same difference. Thus if S is not an AP, for any A_j of size >=2 with n_j+s-1<=p-2, |A_j+S|>=n_j+s.

For each of the 17 profiles, suppose S is not an AP. The first inverse theorem raises the bound to 2s-2 at every threshold 1<=k<=2min_x a_x-1. The second raises the bound to n_j+s at each threshold 1<=k<=min(j,2j-3) where n_j>=2 and n_j+s-1<=p-2. To certify this uniformly for all primes p>=2s-1, the checker uses the smallest such prime p0 and applies the second rule only if n_j+s-1<=p0-2. All 17 profiles then exceed the total color budget (the code reports EH or V/EH according to the first successful bound). Thus S must be an AP.

If S is an AP x0+{0,...,s-1}d modulo p, d!=0, the pair sums x_i+x_j are classified exactly by i+j: 0<=i+j<=2s-2<p, so there is no wrap collision between distinct indices. Enumerate all distinct assignments of the exceptional height multiplicities to the AP positions. For each, the exact capacity lower bound is

    sum_{r=0}^{2s-2} max({0} union {a_i+a_j-1: i<j,i+j=r}
                                     union {2a_i-3: 2i=r}).

Every assignment exceeds 3t-5. This completes the proof of the single-anchor theorem.

## 5. Complete local certificate

Run python3 sims/half_support_agent40.py from the problem directory; standard library only. Exact tested code blob: 913e50dbbe0c13d7cb7752128506948d33eb6f40.

    LARGE-S CUTOFFS {3: 20, 4: 24, 5: 28, 6: 23, 7: 20, 8: 19, 9: 18}
    POPULATIONS 4087821 RELEVANT 768073 EXCEPTIONS 17
    EXCLUDED 6 18 (0, 2, 2, 2) slack 0 EH AP permutations 90 min gap 1
    EXCLUDED 6 17 (0, 2, 3, 1) slack 0 EH AP permutations 60 min gap 1
    EXCLUDED 6 17 (1, 1, 2, 2) slack 0 V/EH AP permutations 180 min gap 1
    EXCLUDED 7 19 (0, 2, 5) slack 0 EH AP permutations 21 min gap 1
    EXCLUDED 7 18 (0, 3, 4) slack 0 EH AP permutations 35 min gap 1
    EXCLUDED 7 17 (0, 4, 3) slack 0 EH AP permutations 35 min gap 1
    EXCLUDED 7 17 (1, 2, 4) slack 0 V/EH AP permutations 105 min gap 1
    EXCLUDED 7 17 (2, 1, 3, 1) slack 0 EH AP permutations 420 min gap 2
    EXCLUDED 8 19 (1, 3, 4) slack 0 V/EH AP permutations 280 min gap 1
    EXCLUDED 8 18 (1, 4, 3) slack 0 V/EH AP permutations 280 min gap 1
    EXCLUDED 8 17 (1, 5, 2) slack 0 V/EH AP permutations 168 min gap 1
    EXCLUDED 8 18 (2, 2, 4) slack 0 EH AP permutations 420 min gap 1
    EXCLUDED 8 17 (2, 3, 3) slack 1 V/EH AP permutations 560 min gap 1
    EXCLUDED 9 20 (2, 3, 4) slack 0 EH AP permutations 1260 min gap 2
    EXCLUDED 9 19 (2, 4, 3) slack 1 V/EH AP permutations 1260 min gap 1
    EXCLUDED 10 22 (2, 4, 4) slack 0 EH AP permutations 3150 min gap 2
    EXCLUDED 10 21 (2, 5, 3) slack 0 EH AP permutations 2520 min gap 2
    AP TOTAL 10844 PASS

The only external theorem dependencies are classical prime-field sumset results, not conjectural inverse estimates. The local certificate establishes the bounded arithmetic cases exactly, without floating point, heuristic search, or label-magnitude bounds. Source checks 2026-12-04: Károlyi's abstract at https://doi.org/10.1016/j.jalgebra.2005.04.021 explicitly states the equality characterization for |S|>=5 and smallest nonzero subgroup order >2|S|-3; the restricted bounds and Vosper hypotheses are also restated in the December 2026 paper "On the critical pairs of restricted sumsets in Z/pZ" (https://www.sciencedirect.com/science/article/pii/S107157972600078X). No recent asymmetric inverse theorem is required. Scoped comparison with the previous modular/weighted results identifies the new all-sparse-prime-support range; independent priority and correctness review still pending. The scalar t>=17 three-clique problem itself remains open: dense prime projections, projections with at least half the anchor size, and order-two/nested phenomena are not resolved here.
