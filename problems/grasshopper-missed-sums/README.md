# Infinitely many missed grasshopper partial sums

**Status: open (two related conjectures).** Author-level structural theorems now give a quadratic excess bound for every term of every row, an explicit onset for the narrower eventual band, eventual periodicity, and exact finite dependency horizons. Neither ordinary nor greedy missed-sum infinitude is proved. Independent mathematical review and external priority remain pending; no original solution is counted.

## Original questions

Dębski, Grytczuk, Naroski, Pawlik, Przybyło and Śleszyńska-Nowak, *Finite and infinite barrycades*, [arXiv:2609.18476](https://arxiv.org/abs/2609.18476). Ordinary grasshopper: after sum s let k be the smallest unused positive integer, choose the least unused q!=k with both s+q and s+q+k absent from all earlier infinite rows, and append q,k. Greedy grasshopper instead appends k directly if s+k is absent, otherwise uses the same jump rule. Every row is a permutation of the positive integers with no collisions between rows. The two conjectures say that the positive integers never occurring as any row partial sum form an infinite set in each respective construction. The precise variants first append the least positive value outside all earlier rows and are break-free by this mex rule.

Definitions and the two conjectures are corroborated by coauthor Pawlik's [A399897](https://oeis.org/A399897), [A399898](https://oeis.org/A399898), [A399902](https://oeis.org/A399902), [A399903](https://oeis.org/A399903), accessed 2026-12-14. Direct PDF/HTML access to paper v2 failed; exact paper wording and current priority require independent review.

## Uniform control of every row

The [uniform excess and dependency-horizon theorem](im-results/uniform-frontier-agent101.md) (A101) proves, for all four ordinary/greedy/precise variants, every row i and every term index n,

    0 <= s_i(n)-n(n+1)/2 <= 512 i^2.

The sharper bound 3(4i-2)^2 holds whenever n>=4096 i^2. The proof charges each skipped candidate to an older partial sum inside the same event interval; disjoint intervals prevent repeated global charges. This first gives sqrt(2s_i(n))<=n+4i-2, then bounds old extras, new extras, and holes in the used set. No periodicity or unknown tail threshold is assumed.

Consequently, for any R, every right triangular cell [T(n),T(n+1)-1] with n>512R^2 contains exactly one point from each of the first R rows. The [periodic-tail theorem](im-results/periodic-triangular-tails-agent101.md) additionally proves that each fixed row's excess is eventually periodic. The new quadratic band threshold does not bound the onset or period of that periodicity.

## Exact finite computation

To compute the first R rows through T(N), it suffices to simulate row j through T(N+R-j). Every membership test for a candidate first sum at most T(M) concerns an older sum at most T(M+1). For ordinary and greedy grasshopper, first entries satisfy m_i>=2i for i>=2, so classifying all global misses up to X requires at most floor(X/2) relevant rows and an O(X^2) maximum horizon. The naive exact procedure is polynomial in X.

The [finite-prefix implementation](sims/grasshopper_prefix_agent101.py) reproduces the 215 ordinary misses below 3050 and 186 greedy misses below 2912 using only 5,265 and 5,154 stored prefix points, respectively. These agree with the earlier [whole-row periodic certificates](sims/grasshopper_periodic_agent101.py), which certify the first 50 infinite rows of all four variants. They are implementation comparisons, not new finite-count records or infinitude proofs. The ordinary missed sequence already has an extensive OEIS table.

## Remaining mathematical target

The uniform theorem controls all first R rows once the triangular-cell index exceeds 512R^2. Rows relevant near a birth frontier can have much larger indices, so this does not force permanent gaps at arbitrarily large frontiers.

Two sufficient local configurations are now explicit. A greedy row starting at m>=4 leaves m+2 permanently missed whenever m+2 was also previously free. An ordinary row starting at m>=4 leaves m+5 permanently missed whenever the whole interval [m,m+6] was previously free. The proof and exact hypotheses are in the uniform-frontier manuscript. Establishing infinitely many such configurations would settle the respective conjecture; their recurrence is not yet proved. Related but distinct target: [ordinary greedy quasi-barrycade omissions](../greedy-infinite-barrycades/README.md).
